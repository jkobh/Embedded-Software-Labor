// Aufgabe 2: GPS/CDMA-Decoder – optimiert und nach C portiert
//
// Liest ein Summensignal (1023 Chips) aus einer Textdatei, korreliert es
// zyklisch mit den Gold-Codes aller 24 GPS-Satelliten und gibt aus, welche
// Satelliten senden, welches Bit sie senden und wo die Chipsequenz beginnt.
//
// Aufruf:  ./satellite_decoder <summensignal.txt>
//
// Optimierungen gegenueber Versuch 1 (Schritt 1):
//   - Kein Modulo mit Nicht-Zweierpotenz mehr in der Korrelationsschleife:
//     Das Signal wird EINMALIG verdoppelt im Speicher abgelegt (signal[i+n]
//     = signal[i]). Der zyklische Zugriff signal[(delta+k) % n] wird damit
//     zum einfachen signal[delta+k] – die teure Integer-Division entfaellt
//     in der heissesten Schleife (24 * 1023 * 1023 Durchlaeufe).
//   - Keine Rotation von Datenstrukturen: weder Code noch Signal werden
//     pro Verschiebung umkopiert; nur der Startindex wandert.
//   - Mittelwert, Streuung und Peak werden in einem Durchlauf ueber das
//     Korrelationsprofil bestimmt (kein std::accumulate/max_element noetig).
//
// Portierung (Schritt 2): reines C11 – feste Arrays statt std::array,
// malloc/realloc statt std::vector, fscanf/printf statt Streams,
// Fehlerbehandlung per Rueckgabewert statt Exceptions.

// clock_gettime/CLOCK_MONOTONIC sind POSIX und werden bei striktem
// -std=c11 nur mit diesem Feature-Makro deklariert.
#define _POSIX_C_SOURCE 199309L

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define CHIP_COUNT 1023    /* Chips pro Gold-Code (2^10 - 1) */
#define SATELLITE_MAX 24   /* Anzahl GPS-Satelliten */
#define PEAK_Z_SCORE 5.0   /* Treffer: Z-Wert des Peaks >= 5.0 */

/* Tap-Paare (Register a, b) pro Satellit – aus der Tabelle in Abb. 9 des Skripts. */
static const int SAT_TAPS[SATELLITE_MAX][2] = {
    {2, 6}, {3, 7}, {4, 8}, {5, 9}, {1, 9}, {2, 10},
    {1, 8}, {2, 9}, {3, 10}, {2, 3}, {3, 4}, {5, 6},
    {6, 7}, {7, 8}, {8, 9}, {9, 10}, {1, 4}, {2, 5},
    {3, 6}, {4, 7}, {5, 8}, {6, 9}, {1, 3}, {4, 6},
};

/* 10-stufiges Schieberegister (LFSR). Registerposition k (1-basiert)
 * steht an Bit k-1, das Feedbackbit landet in Bit 0.
 * Startbelegung: "1111111111". */
typedef unsigned Lfsr;

/* Wert an Registerposition pos (1..10) auslesen. */
static unsigned lfsr_bit(Lfsr state, int pos)
{
    return (state >> (pos - 1)) & 1u;
}

/* Register eine Stelle weiterschieben und Feedbackbit vorne eintragen. */
static Lfsr lfsr_advance(Lfsr state, unsigned feedback)
{
    return ((state << 1) & 0x3FFu) | (feedback & 1u);
}

/* Gold-Code eines Satelliten als +1/-1-Chipfolge.
 * G1 hat das Feedback-Polynom 1 + X^3 + X^10,
 * G2 hat das Polynom 1 + X^2 + X^3 + X^6 + X^8 + X^9 + X^10. */
static void generate_gold_code(int satellite_id, int code[CHIP_COUNT])
{
    const int tap_a = SAT_TAPS[satellite_id - 1][0];
    const int tap_b = SAT_TAPS[satellite_id - 1][1];
    Lfsr g1 = 0x3FFu;
    Lfsr g2 = 0x3FFu;

    for (int k = 0; k < CHIP_COUNT; ++k)
    {
        /* Chip = XOR aus G1-Ausgang (Position 10) und den beiden G2-Abgriffen. */
        const unsigned xor_result = lfsr_bit(g1, 10) ^
                                    lfsr_bit(g2, tap_a) ^
                                    lfsr_bit(g2, tap_b);
        code[k] = xor_result ? +1 : -1;

        /* Naechsten Chip berechnen: Feedback der Register einschieben. */
        g1 = lfsr_advance(g1, lfsr_bit(g1, 3) ^ lfsr_bit(g1, 10));
        g2 = lfsr_advance(g2, lfsr_bit(g2, 2) ^ lfsr_bit(g2, 3) ^
                              lfsr_bit(g2, 6) ^ lfsr_bit(g2, 8) ^
                              lfsr_bit(g2, 9) ^ lfsr_bit(g2, 10));
    }
}

/* Summensignal aus einer Textdatei lesen (durch Leerzeichen getrennte Zahlen).
 * Legt das Signal doppelt ab: signal[i + n] == signal[i], damit die
 * Korrelation ohne Modulo zyklisch zugreifen kann. *doubled_out muss mit
 * free() freigegeben werden. Rueckgabe: Anzahl Chips n, oder -1 bei Fehler. */
static long load_signal(const char *filename, int **doubled_out)
{
    FILE *input = fopen(filename, "r");
    if (!input)
    {
        fprintf(stderr, "Fehler: Datei kann nicht geoeffnet werden: %s\n", filename);
        return -1;
    }

    long count = 0;
    long capacity = 2 * CHIP_COUNT;
    int *values = malloc((size_t)capacity * sizeof *values);
    if (!values)
    {
        fclose(input);
        fprintf(stderr, "Fehler: Kein Speicher fuer das Summensignal.\n");
        return -1;
    }

    int value;
    while (fscanf(input, "%d", &value) == 1)
    {
        if (count == capacity)
        {
            capacity *= 2;
            int *grown = realloc(values, (size_t)capacity * sizeof *values);
            if (!grown)
            {
                free(values);
                fclose(input);
                fprintf(stderr, "Fehler: Kein Speicher fuer das Summensignal.\n");
                return -1;
            }
            values = grown;
        }
        values[count++] = value;
    }
    fclose(input);

    if (count < CHIP_COUNT)
    {
        free(values);
        fprintf(stderr, "Fehler: Summensignal muss mindestens %d Chips enthalten "
                        "(Datei hat %ld).\n", CHIP_COUNT, count);
        return -1;
    }

    /* Zweite Haelfte anhaengen: signal[n + i] = signal[i]. Einmalige Kosten
     * O(n) statt Modulo/Rotation in der O(24 * n^2)-Korrelationsschleife. */
    int *doubled = realloc(values, (size_t)(2 * count) * sizeof *values);
    if (!doubled)
    {
        free(values);
        fprintf(stderr, "Fehler: Kein Speicher fuer das Summensignal.\n");
        return -1;
    }
    for (long i = 0; i < count; ++i)
        doubled[count + i] = doubled[i];

    *doubled_out = doubled;
    return count;
}

/* Ein erkanntes Satellitensignal. */
typedef struct
{
    int satellite_id; /* 1..24 */
    int bit;          /* gesendetes Bit (0 oder 1) */
    int delta;        /* Startposition der Chipsequenz im Summensignal */
} Detection;

/* Alle Satelliten erkennen: zyklische Kreuzkorrelation mit jedem Gold-Code,
 * dann pruefen, ob sich der staerkste Korrelationswert deutlich vom Rauschen
 * abhebt. Vorzeichen des Peaks = gesendetes Bit (Bit 1: Sequenz unveraendert,
 * Bit 0: invertiert), Position des Maximums = delta.
 * Rueckgabe: Anzahl Treffer. */
static int decode(const int *signal, Detection detections[SATELLITE_MAX])
{
    int detection_count = 0;
    int code[CHIP_COUNT];
    int profile[CHIP_COUNT];

    for (int satellite_id = 1; satellite_id <= SATELLITE_MAX; ++satellite_id)
    {
        generate_gold_code(satellite_id, code);

        /* Kreuzkorrelation: Code gegen jede moegliche Startposition (delta)
         * verschieben. Dank des verdoppelten Signals ist der zyklische
         * Zugriff ein einfacher Index – kein Modulo, keine Rotation. */
        for (int delta = 0; delta < CHIP_COUNT; ++delta)
        {
            const int *window = signal + delta;
            int total = 0;
            for (int k = 0; k < CHIP_COUNT; ++k)
                total += code[k] * window[k];
            profile[delta] = total;
        }

        /* Mittelwert, quadratische Abweichung und Peak in einem Durchlauf. */
        double sum = 0.0;
        double sum_squares = 0.0;
        int best_delta = 0;
        int best_abs = 0;
        for (int delta = 0; delta < CHIP_COUNT; ++delta)
        {
            const int v = profile[delta];
            sum += v;
            sum_squares += (double)v * v;
            const int magnitude = abs(v);
            if (magnitude > best_abs)
            {
                best_abs = magnitude;
                best_delta = delta;
            }
        }
        const double mean = sum / CHIP_COUNT;
        /* Var(X) = E[X^2] - E[X]^2 */
        double variance = sum_squares / CHIP_COUNT - mean * mean;
        if (variance < 0.0) /* numerische Rundung abfangen */
            variance = 0.0;
        const double std_dev = sqrt(variance);

        /* Echter Treffer: Peak liegt mindestens 5 Sigma ueber dem Rauschen.
         * Vorzeichen des Peaks: positiv = Bit 1 (Sequenz unveraendert),
         *                       negativ = Bit 0 (Sequenz invertiert). */
        const double z_score =
            std_dev > 0.0 ? (best_abs - mean) / std_dev : 0.0;

        if (z_score >= PEAK_Z_SCORE)
        {
            detections[detection_count].satellite_id = satellite_id;
            detections[detection_count].bit = profile[best_delta] > 0 ? 1 : 0;
            detections[detection_count].delta = best_delta;
            ++detection_count;
        }
    }
    return detection_count;
}

/* Laufzeitmessung (Versuch 3): monotone Uhr in Millisekunden. */
static double now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000.0 + ts.tv_nsec / 1e6;
}

int main(int argc, char *argv[])
{
    if (argc != 2)
    {
        fprintf(stderr, "Aufruf: %s <summensignal.txt>\n", argv[0]);
        return EXIT_FAILURE;
    }

    /* Timing auf stderr, damit die Ergebnis-Ausgabe auf stdout
     * unveraendert bleibt. */
    int *signal = NULL;
    const double load_start = now_ms();
    const long n = load_signal(argv[1], &signal);
    const double load_end = now_ms();
    if (n < 0)
        return EXIT_FAILURE;

    Detection detections[SATELLITE_MAX];
    const double decode_start = now_ms();
    const int count = decode(signal, detections);
    const double decode_end = now_ms();

    fprintf(stderr, "[Timing] load_signal: %.3f ms\n", load_end - load_start);
    fprintf(stderr, "[Timing] decode: %.3f ms\n", decode_end - decode_start);

    for (int i = 0; i < count; ++i)
        printf("Satellite %d has sent bit %d (delta = %d)\n",
               detections[i].satellite_id, detections[i].bit,
               detections[i].delta);

    if (count == 0)
        fprintf(stderr, "Kein Satellitensignal erkannt.\n");

    free(signal);
    return EXIT_SUCCESS;
}