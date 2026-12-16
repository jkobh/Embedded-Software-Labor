# Schritt 1: Analyse der optimierten Konstrukte auf Assembler-Ebene

Erzeugt mit `g++/gcc -std=c++17/-std=c11 -O2 -S` (GCC 16.2.1, x86-64).
Gleiche Analyse online reproduzierbar auf <https://godbolt.org/>:
Quellcode einfuegen, Compiler „x86-64 gcc 16.2“ (oder aelter), Flags `-O2`
bzw. `-O0`/`-O1`/`-O3`, und die innere Korrelationsschleife suchen.

Die relevante Stelle ist in beiden Versionen die innerste Schleife der
Kreuzkorrelation (24 Satelliten × 1023 deltas × 1023 Chips ≈ 25 Mio.
Durchlaeufe).

## C++ (Aufgabe 1): Modulo erzeugt `divq` in der innersten Schleife

Quellzeile:

```cpp
correlationTotal += satelliteCode[chipIndex] *
                    sumSignal[(delta + chipIndex) % sumSignal.size()];
```

Erzeugter Assembler bei **-O2** (identische Struktur bei -O1 und -O3):

```asm
.L8:
        movl    (%r15,%rcx,4), %esi   ; satelliteCode[chipIndex]
.L10:
        movq    %rcx, %rax
        xorl    %edx, %edx
        addq    $1, %rcx
        divq    %r8                   ; (delta+chipIndex) % size()  <-- Hardware-Division!
        imull   (%r10,%rdx,4), %esi   ; * sumSignal[Rest]
        addl    %esi, %edi            ; correlationTotal += ...
        cmpq    %r9, %rcx
        jne     .L8
```

Befunde:

- **`divq %r8` pro Chip.** `sumSignal.size()` ist ein Laufzeitwert (der
  Compiler kann nicht beweisen, dass er konstant 1023 ist), und 1023 ist
  keine Zweierpotenz – also bleibt eine echte 64-bit-Integer-Division
  stehen. `divq` hat ~20–40 Zyklen Latenz und ist nicht pipelined.
- **Nachtrag – kleine C++-Optimierung:** Rechnet das Modulo in 32 bit
  (`static_cast<unsigned>` statt `size_t`), wird daraus `divl %ebx` –
  die 32-bit-Division ist auf modernen x86-CPUs deutlich billiger
  (~10–20 % schneller, ~113 ms → ~100 ms bei -O2). Entfernt wird die
  Division dadurch aber **nicht** – der Kernbefund bleibt bestehen.
  Auch die Statistik laeuft jetzt in einem Durchlauf (Var = E[X²] − E[X]²)
  und wird vom Compiler vektorisiert (`movapd`/`mulpd` in .L9).
- **Keine Vektorisierung moeglich**: Die Division und der davon abhaengige,
  nicht-lineare Speicherzugriff (`(%r10,%rdx,4)` mit `rdx` = Divisionsrest)
  verhindern SIMD. Die Schleife bleibt skalar: 1 Chip pro Iteration.
- **Auch -O3 entfernt die Division nicht** (geprueft: `divq` weiterhin
  genau einmal, in genau dieser Schleife). Compiler-Optimierung kann die
  algorithmische Schwaeche nicht reparieren.
- Bei **-O0** kommen zusaetzlich pro Zugriff zwei echte Funktionsaufrufe
  dazu: `call std::array<int,1023>::operator[]` und
  `call std::vector<int>::size()` / `operator[]` – deshalb ist -O0 noch
  einmal deutlich langsamer (~238 ms statt ~113 ms).

## C (Aufgabe 2): verdoppeltes Signal → keine Division, SIMD-Schleife

Quellzeilen (Signal wird beim Laden einmal verdoppelt, `signal[n+i]=signal[i]`:

```c
const int *window = signal + delta;
for (int k = 0; k < CHIP_COUNT; ++k)
    total += code[k] * window[k];
```

Erzeugter Assembler bei **-O2** (innere Schleife, SSE2-vektorisiert):

```asm
.L4:
        movdqu  (%rcx,%rdx), %xmm0    ; 4 Signal-Chips laden
        movd    (%rax,%rdx), %xmm6    ; code[k]
        addq    $4, %rdx              ; k += 4  (4 Chips pro Iteration!)
        movdqa  %xmm0, %xmm1
        pshufd  $0, %xmm6, %xmm2      ; code[k] broadcasten
        psrlq   $32, %xmm0
        pmuludq %xmm2, %xmm1          ; 2 Produkte parallel
        psrlq   $32, %xmm2
        pmuludq %xmm2, %xmm0          ; 2 weitere Produkte
        pshufd  $8, %xmm1, %xmm1
        pshufd  $8, %xmm0, %xmm0
        punpckldq %xmm0, %xmm1
        paddd   %xmm1, %xmm3          ; Akkumulator += 4 Produkte
        cmpq    $4092, %rdx
        jne     .L4
```

Befunde:

- **Keine einzige Integer-Division im gesamten Decoder** (`grep div`
  findet nur `divsd` fuer die Fliesskomma-Statistik am Ende, 1× pro
  Satellit statt 1023× pro delta).
- Der zyklische Zugriff ist zu einem **linearen Pointer-Walk** geworden:
  `window = signal + delta` einmal pro delta, dann fortlaufende Adressen –
  ideal fuer den Prefetcher und SIMD.
- **-O2/-O3 vektorisieren** mit SSE2 (`pmuludq`/`paddd`): 4 Chips pro
  Iteration statt 1. (SSE2 hat kein 32-bit-`pmulld`, daher die
  `pmuludq`/`pshufd`-Sequenz; mit `-march=native` wuerde AVX2 noch breiter.)
- Die Statistik-Schleife (Mittelwert/Varianz in einem Durchlauf) wird
  ebenfalls vektorisiert (`cvtdq2pd`/`addsd` bzw. packed Varianten).
- Bei **-O0** ist C trotzdem schon ~3× schneller als C++ -O0: native
  Arrays und Pointer statt STL-Wrapper-Aufrufen, und keine Division.

## Fazit

| Konstrukt                    | C++ (Versuch 1)              | C (Versuch 2)                |
|------------------------------|------------------------------|------------------------------|
| Zyklischer Zugriff           | `divq` pro Chip (~25 Mio.×)  | Pointer-Arithmetik, 0 Divs   |
| Innerste Schleife bei -O2    | skalar, 1 Chip/Iteration     | SSE2, 4 Chips/Iteration      |
| Wirkung von -O3              | keine (Division bleibt)      | wie -O2, minimal schneller   |
| STL-Zugriffe bei -O0         | `call operator[]` pro Chip   | entfaellt (native Arrays)    |

Die messbare Beschleunigung (~10× bei -O2) stammt primaer aus der
**algorithmischen** Aenderung (Modulo → verdoppeltes Signal), die erst
dem Compiler die Vektorisierung ermoeglicht – nicht aus der Sprache C
an sich.