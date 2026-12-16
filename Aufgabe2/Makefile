# Aufgabe 2: GPS/CDMA-Decoder – optimiert und nach C portiert
#
#   make        -> baut satellite_decoder (Release)
#   make run    -> Decoder auf gps_sequence_7.txt laufen lassen
#   make bench  -> Laufzeit C-Version vs. C++-Version aus Aufgabe 1
#   make clean  -> Build-Artefakte entfernen

CC         := gcc
CFLAGS     := -std=c11 -O2 -Wall -Wextra -Wpedantic
BIN        := satellite_decoder

.PHONY: all run bench clean

all: $(BIN)

$(BIN): main.c
	$(CC) $(CFLAGS) -o $@ $< -lm

run: $(BIN)
	./$(BIN) gps_sequence_7.txt

bench: $(BIN)
	@$(MAKE) -C ../Aufgabe1 satellite_decoder >/dev/null
	@echo "== C++ (Aufgabe 1, unoptimiert) =="
	@time -f "%e s" ../Aufgabe1/satellite_decoder gps_sequence_7.txt
	@echo "== C (Aufgabe 2, optimiert) =="
	@time -f "%e s" ./$(BIN) gps_sequence_7.txt

clean:
	rm -f $(BIN)