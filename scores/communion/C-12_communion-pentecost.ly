\version "2.24.0"
%% C-12  Communion Hymn for Pentecost ("Your Good Spirit shall lead me")
%% SATB on two staves, unmetered.  Traditional, arranged Woods (5/8/08).
%% Single source: the score PDF, the full MIDI and the S/A/T/B practice MIDIs all come
%% from this file via include/satb-books.ily (`make practice`).  The old hand-made
%% practice copies (C-12alto, C-12bass, c-12tenor) were retired Nov 2026 after their
%% notes were checked against the MIDIs generated here.

\include "house.ily"
\include "chant.ily"
\include "practice-midi.ily"

\header {
  title = "Communion Pentecost, C-12"
  arranger = "Traditional, arranged Woods"
  tagline = "5/8/08"
}

pieceName = "C-12_communion-pentecost"
midiTempo = { \tempo 4 = 110 }

global = {
  \key f \major
  \chant
}

soprano = \relative c' {
  c2 f4( a) c2( bes a) g1 g4( a) f4 f e( f) g a f1 \bar "|"
  c'4 c2 g4 g( f e) d c1 \bar "|"
  bes'4 c d2( c bes4 c) a1 \bar "|"
  c,4 c4 f2 a2 c4 bes4 a2 g2 \bar "|"
  g4( a4) f2 e4( f g a) f1 \bar "|."
}

alto = \relative c' {
  c2 f4( f4) a2( g2 f2) e1 e4 f d d c( d) e f f1
  a4 a2 e4 e( d c) bes c1
  g'4 a bes2( a2 g4 a) f1
  c4 c f2 f2 a4 g4 f2 e2
  e4( f) d2 c4( d e f) f1
}

tenor = \relative c {
  c2 f4( a) c2( c2 c2) c1 c2 a4 a bes2 bes4 bes4 a1
  c4 c2 c4 c4( a a) f8( g8) a1
  c4 c c2( c2 c2) c1
  c,4 c f2 a2 c4 c4 c2 c2
  c2 a2 bes2( bes2) a1
}

bass = \relative c {
  c2 f4( f4) f2( e2 f2) c1 c4( a4) d4 d4 g4( f4) e4 c f1
  f4 f2 c4 c( d a) bes f'1
  c4 c c2( d e) f1
  c4 c f2 f f4 e f2 c2
  c4( a) d2 g4( f e c) f1
}

words = \lyricmode {
  Your Good Spi -- rit shall lead me in -- to the land,
  the land of righ -- teous -- ness.
  A -- lle -- lu -- ia!  A -- lle -- lu -- ia!
  A -- lle -- lu -- ia!  A -- lle -- lu -- ia!
}

\include "satb-books.ily"
