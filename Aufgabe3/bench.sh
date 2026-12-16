#!/usr/bin/env bash
# Versuch 3: Laufzeitvergleich C++ (Aufgabe 1) vs. C (Aufgabe 2)
# bei den Optimierungsstufen -O0, -O1, -O2, -O3.
#
# Misst die decode-Routine (die relevante Routine, ~99% der Laufzeit)
# ueber die eingebaute Zeitmessung ([Timing]-Zeilen auf stderr).
# Pro Stufe 5 Laeufe; reported wird das Minimum (robust gegen Scheduler-Rauschen).
#
# Aufruf:  ./bench.sh          (aus Aufgabe3/)

set -euo pipefail
cd "$(dirname "$0")"

# Dezimalpunkt statt -komma, damit printf/bc locale-unabhaengig rechnen.
export LC_ALL=C

CPP_SRC=../Aufgabe1/main.cpp
C_SRC=../Aufgabe2/main.c
SIGNAL=../Aufgabe1/gps_sequence_7.txt
RUNS=5
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# Kleinste decode-Zeit aus RUNS Laeufen (in ms).
best_time() {
    local bin=$1 best=""
    for _ in $(seq "$RUNS"); do
        local t
        t=$("$bin" "$SIGNAL" 2>&1 >/dev/null | sed -n 's/.*decode: \([0-9.]*\) ms.*/\1/p')
        if [[ -z $best ]] || (( $(echo "$t < $best" | bc -l) )); then
            best=$t
        fi
    done
    echo "$best"
}

# Feste Spaltenbreiten, Zahlen rechtsbuendig unter den Spaltennamen.
printf "Optimierung  C++ decode (ms)  C decode (ms)  Speedup\n"
printf "%-11s  %15s  %13s  %7s\n" "-----------" "---------------" "-------------" "-------"

for OPT in O0 O1 O2 O3; do
    g++ -std=c++17 "-$OPT" -Wall -Wextra -o "$TMP/cpp_$OPT" "$CPP_SRC"
    gcc -std=c11  "-$OPT" -Wall -Wextra -o "$TMP/c_$OPT"   "$C_SRC" -lm
    cpp_ms=$(best_time "$TMP/cpp_$OPT")
    c_ms=$(best_time "$TMP/c_$OPT")
    speedup=$(echo "scale=1; $cpp_ms / $c_ms" | bc -l)
    printf "%-11s  %15.3f  %13.3f  %6.1fx\n" "-$OPT" "$cpp_ms" "$c_ms" "$speedup"
done