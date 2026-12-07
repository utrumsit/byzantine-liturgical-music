\version "2.24.0"
%% E-25  Thy Resurrection, O Christ our Saviour (Tone 6), N. Bakhmetev.  SATB on two staves.
%% Single source: score PDF, full MIDI and S/A/T/B practice MIDIs all come from this file
%% via include/satb-books.ily (`make practice`).  The old hand-made practice copies
%% (E-25-alto, E-25-bass) were retired Nov 2026 after their notes were checked
%% against the MIDIs generated here.

\include "house.ily"
\include "practice-midi.ily"

\header {
  title = "E-25 Thy Resurrection"
  subtitle = "Tone 6"
  composer = "N. Bakhmetev"
}

pieceName = "E-25_thy-resurrection"
midiTempo = { \tempo 4 = 72 }

global = {
  \key g \major
  \time 4/4
}

soprano = \relative c'' {
  \cadenzaOn g4 g g g g g g g fis2 g2 \bar "|" \cadenzaOff
  \cadenzaOn a4 a a a a2 g2 a2 \bar "|" \cadenzaOff
  \cadenzaOn b4 b b a2 g2 fis2 \bar "|" \cadenzaOff
  \cadenzaOn g4 g g g g g g2 g4 fis fis g1 \bar "||" \cadenzaOff
}

alto = \relative c' {
  e4 e e e e e e e dis2 e2 \bar "|"
  fis4 fis fis fis fis2 e2 fis \bar "|"
  g4 g g fis2 e2 dis!2 \bar "|"
  e4 e e e e e e2 e4 dis! dis e1 \bar "||"
}

tenor = \relative c' {
  b4 b b b b b b b b2 b2
  b4 b b b d2 d d
  d4 d d d2 b2 a2
  b4 b b b b b c2 c4 b b b1
}

bass = \relative c {
  e4 e e e e e e e b2 e2
  d4 d d d d2 d2 d2
  g4 g g d2 e a,
  e'4 e e e e e a,2 a4 b b e1
}

words = \lyricmode {
  Thy re -- su -- rre -- ction O Christ our sav -- ior
  The an -- gels in hea -- ven sing
  En -- a -- ble us on earth
  to glo -- ri -- fy thee in pu -- ri -- ty of heart.
}

\include "satb-books.ily"
