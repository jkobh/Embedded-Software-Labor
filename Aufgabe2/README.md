# Versuch 2: Portierung – optimierter GPS/CDMA-Decoder in C

Der Decoder aus Versuch 1 wurde hinsichtlich seiner Laufzeit optimiert
(Schritt 1) und anschliessend von C++ nach C portiert (Schritt 2).
Die Ergebnisse sind bitgenau identisch zu Aufgabe 1.

## Aufbau

```
Aufgabe2/
├── main.c                # optimierter Decoder in C (eine Datei)
├── gps_sequence_7.txt    # Summensignal (Kopie aus Aufgabe 1)
├── LAB_UB_2.pdf          # Aufgabenstellung
└── Makefile
```

## Bauen und Ausfuehren

```bash
make            # baut ./satellite_decoder (gcc, -std=c11 -O2)
make run        # Decoder auf gps_sequence_7.txt laufen lassen
make bench      # Laufzeitvergleich: C++ (Aufgabe 1) vs. C (Aufgabe 2)
make clean      # Binaries entfernen
```

Aufruf mit beliebiger Signaldatei:

```bash
./satellite_decoder <summensignal.txt>
```

## Schritt 1: Elimination zeitaufwendiger Konstrukte

Die heisseste Schleife ist die Kreuzkorrelation mit
24 × 1023 × 1023 ≈ 25 Mio. Durchlaeufen. Dort sass der Flaschenhals:

1. **Modulo mit Nicht-Zweierpotenz entfernt.** Versuch 1 griff pro Chip mit
   `sumSignal[(delta + k) % sumSignal.size()]` zu – bei `size() == 1023`
   (keine Zweierpotenz) erzeugt das eine Integer-Division pro Zugriff.
   Jetzt wird das Signal beim Einlesen **einmalig verdoppelt** abgelegt
   (`signal[n + i] = signal[i]`, Kosten O(n)). Der zyklische Zugriff wird
   damit zum einfachen `signal[delta + k]` – die Division entfaellt komplett.
2. **Keine Rotation von Datenstrukturen.** Weder Gold-Code noch Signal
   werden pro Verschiebung umkopiert oder rotiert; es wandert nur der
   Startindex (`window = signal + delta`).
3. **Ein Durchlauf fuer die Statistik.** Mittelwert, Streuung und Peak des
   Korrelationsprofils werden in einer Schleife bestimmt
   (Var(X) = E[X²] − E[X]²) statt mit `accumulate` + separater
   Abweichungsschleife + `max_element`.

## Schritt 2: Portierung nach C

| C++ (Aufgabe 1)                  | C (Aufgabe 2)                        |
| -------------------------------- | ------------------------------------ |
| `std::array<int, 1023>`          | feste Arrays `int code[CHIP_COUNT]`  |
| `std::vector<int>` / `push_back` | `malloc` / `realloc` / `free`        |
| `std::ifstream >> value`         | `fopen` / `fscanf`                   |
| `std::cout` / `std::cerr`        | `printf` / `fprintf(stderr, ...)`    |
| Exceptions (`throw` / `catch`)   | Fehlermeldung + Rueckgabewert `-1`   |
| `namespace`, Struct-Methoden     | `static`-Funktionen, freie Funktionen|
| `std::sqrt` (`<cmath>`)          | `sqrt` (`<math.h>`, Linker: `-lm`)   |

## Ergebnis auf `gps_sequence_7.txt` (identisch zu Versuch 1)

```
Satellite 6 has sent bit 1 (delta = 21)
Satellite 10 has sent bit 1 (delta = 91)
Satellite 12 has sent bit 0 (delta = 864)
Satellite 21 has sent bit 1 (delta = 189)
```

## Laufzeitvergleich (`make bench`, gleiche Maschine, beide -O2)

| Version                       | Laufzeit |
| ----------------------------- | -------- |
| C++ aus Aufgabe 1 (Modulo)    | ~0.33 s  |
| C aus Aufgabe 2 (optimiert)   | ~0.02 s  |

Faktor ≈ 16 – der Hauptgewinn stammt aus dem eliminierten Modulo in der
innersten Schleife.