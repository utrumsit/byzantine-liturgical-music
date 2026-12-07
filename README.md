# Byzantine liturgical music

This repository holds Byzantine Catholic liturgical music in the Ruthenian
tradition — prostopinije chant and choral settings — engraved in LilyPond.
The arrangements are by Karl Schudt. Much of the engraving, conversion, and
cleanup was done with Grok's help.

The scores are used at Divine Liturgy, Vespers, feasts, funerals, and weddings
(the Crowning service). Most pieces are unmetered chant, harmonized SATB on
two staves; the wedding settings are for men's choir (TTB). Texts appear in
English, Church Slavonic (`_csl`), Greek (`_gr`), or Slovak (`_sk`).

## Browsing the PDFs

Ready-to-read PDFs live in `pdf/`, in the same folder layout as the sources:

- `pdf/liturgy/` — Divine Liturgy (litanies, antiphons, Cherubic Hymn, Creed, …)
- `pdf/communion/`, `pdf/feasts/` (christmas, pascha, holy-week, palm-sunday)
- `pdf/funeral/`, `pdf/marian/`, `pdf/vespers/`, `pdf/hierarchical/`
- `pdf/mysteries/` — baptism, crowning (wedding), and ordination

Open any PDF in that tree; you do not need LilyPond just to read the music.

## Building from source

LilyPond 2.24 is required (`lilypond` on your PATH, or set `LILYPOND=`).

```
make                 # engrave every score into build/ and refresh pdf/
make pdf             # refresh pdf/ from a previous build
make practice        # also collect part-learning MIDIs in build/practice/
make check           # compile everything; print PASS / WARN / FAIL per file
make one F=scores/funeral/F-1_eternal-memory.ly
make clean           # delete build/
```

Shared layout and chant settings are in `include/`. The Makefile passes
`-I include`. MIDI and logs stay in `build/` and are not committed; after
you change a score, run `make` and commit the updated PDF in `pdf/` with it.

## What's in `scores/`

Files are named `CODE_slug[_lang].ly`, for example `L-40_it-is-truly-proper.ly`.
The codes follow the parish music books (L = Liturgy, C = Communion, CH =
Christmas, E = Easter/Pascha, F = Funeral, M = Marian, and so on). Pieces
without a book code use a short prefix: `LIT_`, `VESP_`, `HIER_`, `WED_`,
`BAPT-`.

The collection is the canonical version of each piece. One historical variant
is kept on purpose: `scores/marian/variants/M-1_o-godbearer-virgin_v-older-tkach.ly`
is an earlier O Godbearer Virgin (possibly typeset or arranged by Tim Tkach;
unconfirmed) that ends on D major. The canonical `M-1_o-godbearer-virgin.ly`
is Karl Schudt's revision, with a B minor chord shortly before the end.

## Texts and melodies

English liturgical texts generally follow the Metropolitan Cantor Institute
(MCI). Melodies are traditional Ruthenian prostopinije and related chant, or
works of public-domain composers. Arrangements are by Karl Schudt unless a
file header names someone else. See `LICENSE` for how the engravings may be
used.
