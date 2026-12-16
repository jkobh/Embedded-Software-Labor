# Versuch 3: Laufzeitmessung – C++ vs. C bei -O0 bis -O3

Vergleich der Decoder aus Versuch 1 (C++, `../Aufgabe1/main.cpp`) und
Versuch 2 (C, optimiert, `../Aufgabe2/main.c`).

## Aufbau

```
Aufgabe3/
├── bench.sh              # Benchmark: beide Decoder mit -O0/-O1/-O2/-O3
├── assembler-analyse.md  # Schritt 1: Analyse auf Assembler-Ebene
├── LAB_UB_3.pdf          # Aufgabenstellung
└── README.md
```

## Schritt 2: Eingebaute Laufzeitmessung

Beide Decoder messen jetzt die relevanten Routinen selbst und geben die
Zeiten auf `stderr` aus (die Ergebnisausgabe auf `stdout` bleibt unveraendert):

- **C++** (`Aufgabe1/main.cpp`): `std::chrono::steady_clock` aus `<chrono>`
  um `loadSignal` und `decode`.
- **C** (`Aufgabe2/main.c`): `clock_gettime(CLOCK_MONOTONIC, ...)` aus
  `<time.h>` um `load_signal` und `decode`.
  (Braucht `#define _POSIX_C_SOURCE 199309L` vor den Includes, da striktes
  `-std=c11` POSIX-Deklarationen sonst ausblendet.)

Beispielausgabe:

```
[Timing] loadSignal: 0.14 ms
[Timing] decode: 114.55 ms      <- C++, -O2
[Timing] load_signal: 0.25 ms
[Timing] decode: 12.58 ms       <- C, -O2
```

`decode` ist die relevante Routine (~99 % der Laufzeit, 24 × 1023 × 1023
≈ 25 Mio. Korrelationsschritte); `loadSignal`/`load_signal` ist I/O-gebunden
und wird nur zur Vollstaendigkeit mitgemessen.

## Benchmark ausfuehren

```bash
./bench.sh
```

Das Skript kompiliert beide Decoder nacheinander mit `-O0`, `-O1`, `-O2`,
`-O3`, laeuft pro Stufe 5-mal und nimmt das Minimum der `decode`-Zeit
(robust gegen Scheduler-Rauschen).

## Messergebnisse

Gemessen auf: Intel Core i5-12500H (12th Gen), GCC/G++ 16.2.1, Linux.
`decode`-Routine, Minimum aus 5 Laeufen, Signal `gps_sequence_7.txt`:

| Optimierung | C++ decode (ms) | C decode (ms) | Speedup |
|-------------|-----------------|---------------|---------|
| -O0 | 272.3 | 160.6 | 1.6x |
| -O1 | 102.7 | 26.6 | 3.8x |
| -O2 | 103.9 | 14.0 | 7.4x |
| -O3 | 100.3 | 14.7 | 6.8x |

(Hybrid-CPU: absolute Werte schwanken je nach P-/E-Core-Zuordnung stark,
besonders bei C -O0/-O1; die Groessenverhaeltnisse bei -O2/-O3 sind
reproduzierbar. Fuer stabile Messungen: `taskset -c 0 ./bench.sh`.)

Hinweis: Die C++-Version wurde nachtraeglich leicht optimiert (32-bit-
Modulo `divl` statt 64-bit `divq`, Statistik in einem Durchlauf). Vorher
lag C++ bei ~113 ms (-O1 bis -O3); jetzt bei ~100–104 ms. Der Kernbefund
bleibt: Die Division pro Chip limitiert, keine Compiler-Stufe entfernt sie.

### Beobachtungen

1. **C++ profitiert nur von -O0 → -O1** (Faktor ~2.6): Der Compiler inlined
   die STL-Zugriffe (`std::array::operator[]`, `std::vector::size()` etc.).
   Danach bleibt die Laufzeit bei ~100–104 ms haengen – **auch -O3 hilft
   nicht**, weil die Modulo-Division (`divl`, urspruenglich `divq`) in der
   innersten Schleife stehen bleibt (siehe `assembler-analyse.md`).
2. **C profitiert von jeder Stufe**: -O1 entfernt Speicher-Indirektionen,
   -O2/-O3 vektorisieren die Korrelationsschleife mit SSE2 (4 Chips pro
  Iteration). Ohne Modulo ist die Schleife ein reiner, vektorisierbarer
   Multiply-Accumulate.
3. **Schon bei -O0 ist C ~3x schneller**: keine STL-Wrapper-Funktionsaufrufe
   pro Chip-Zugriff und keine Division.
4. Die algorithmische Optimierung (Signal verdoppeln statt Modulo) ist der
   groessere Hebel als jede Compiler-Stufe: C++ bleibt bei allen Stufen bei
   ~113 ms, C erreicht ~11 ms.

## Schritt 1: Assembler-Analyse

Die detaillierte Gegenueberstellung der erzeugten Assembler-Schleifen
(inkl. Compiler-Explorer-Hinweisen) steht in
[`assembler-analyse.md`](assembler-analyse.md). Kernbefund:

- C++ (alle Stufen ab -O1): `divq` **pro Chip** in der innersten Schleife
  → skalar, nicht vektorisierbar, ~20–40 Zyklen Latenz pro Zugriff.
- C (-O2/-O3): **keine einzige Integer-Division** im Decoder; die
  Korrelation wird zu `movdqu`/`pmuludq`/`paddd` (SSE2, 4 Chips parallel).