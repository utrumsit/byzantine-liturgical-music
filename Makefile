# Build K. Schudt's liturgical music.  Requires LilyPond 2.24 (lilypond on PATH, or LILYPOND=...).
#
#   make            engrave every score into build/ and refresh the committed PDFs in pdf/
#   make pdf        refresh pdf/ from build/ only
#   make practice   also gather part-learning MIDIs (*_S.mid, *_T1.mid, ...) into build/practice/
#   make check      compile everything, print PASS / WARN / FAIL per file; exit 1 if anything fails
#   make one F=scores/funeral/F-1_eternal-memory.ly    build one file
#   make clean      remove build/
#
# build/ is never committed; the engraved PDFs in pdf/ ARE committed (MIDI is not).

LILYPOND ?= lilypond
LYFLAGS  := -I $(CURDIR)/include -dno-point-and-click
SOURCES  := $(shell find scores -name '*.ly' 2>/dev/null | sort)
STAMPS   := $(patsubst %.ly,build/%.stamp,$(SOURCES))
INCLUDES := $(wildcard include/*.ily)

.PHONY: all pdf practice check clean one

all: pdf

pdf: $(STAMPS)
	@python3 tools/sync_pdf.py

build/%.stamp: %.ly $(INCLUDES)
	@mkdir -p $(dir $@)
	@if $(LILYPOND) $(LYFLAGS) -o $(dir $@) $< > build/$*.log 2>&1; then touch $@; \
	 else echo "FAIL $<"; grep -m1 -i 'error' build/$*.log; exit 1; fi

one:
	@test -n "$(F)" || (echo "usage: make one F=path/to/file.ly"; exit 2)
	@mkdir -p build/$(dir $(F))
	$(LILYPOND) $(LYFLAGS) -o build/$(dir $(F)) $(F)
	@echo "(run 'make pdf' to copy the new PDF into pdf/)"

practice: all
	@mkdir -p build/practice
	@find build -path build/practice -prune -o -type f \
	   \( -name '*_[SATB].mid' -o -name '*_[SATB]_solo.mid' -o -name '*_T[12].mid' -o -name '*_T[12]_solo.mid' \) \
	   -exec cp {} build/practice/ \;
	@echo "practice MIDIs: $$(ls build/practice | wc -l) files in build/practice/"

check:
	@LILYPOND="$(LILYPOND)" tools/check.sh $(SOURCES)

clean:
	rm -rf build
