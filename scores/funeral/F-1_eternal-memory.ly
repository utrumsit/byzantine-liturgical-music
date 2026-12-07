\version "2.24.0"
%% F-1  Eternal Memory (English and Slavonic), SATB on two staves, unmetered.
%% arr. Schudt, 9/24/2008.
%% Single source: score PDF, full MIDI and S/A/T/B practice MIDIs all come from this file
%% via include/satb-books.ily (`make practice`).  The old hand-made practice copies
%% (F-1alto, F-1bass, F-1tenor) were retired Nov 2026 after their notes were checked
%% against the MIDIs generated here.

\include "house.ily"
\include "chant.ily"
\include "practice-midi.ily"

\header {
  title = "Eternal Memory F-1"
  arranger = "arr. Schudt"
  tagline = "9/24/2008"
}

pieceName = "F-1_eternal-memory"
midiTempo = { \tempo 4 = 80 }

global = {
  \key aes \major
  \chant
}

soprano = \relative d' {
  f2 f4 g aes4. aes8 g2 \bar "|" aes2 aes4 bes c4. c8 bes2 \bar "|"
  aes4 aes bes c2 c4 c bes c bes( aes g) aes f2
  \bar "|."
  \break
  f2 f4 g aes2 g2 \bar "|" aes2 aes4 bes c2 bes2 \bar "|"
  aes4 aes bes c4 c4 c4 c bes c bes( aes g) aes f2
  \bar "|."
}

alto = \relative d' {
  f2 f4 e f4. f8 e2
  f2 f4 g aes4. aes8 g2
  f4 f g aes2 aes4 aes g4 aes g4( f e) f4 c2
  f2 f4 e f2 e2
  f2 f4 g aes2 g2
  f4 f g aes4 aes4 aes4 aes g4 aes g4( f e) f4 c2
}

tenor = \relative c' {
  f,2 f4 c'4 c4. c8 c2
  c2 c4 bes aes4. aes8 bes2
  c4 c bes c2 c4 c4 c4 c4 c4( c c) c f,2
  f2 f4 c'4 c2 c2
  c2 c4 bes aes2 bes2
  c4 c bes c4 c4 c4 c4 c4 c4 c4( c c) c f,2
}

bass = \relative d {
  f2 f4 c4 f,( aes) c( bes)
  aes2 aes4 ees' aes,4( c) ees4( des4)
  c4 c c aes2 f4 f bes4 aes4 c4( c4 c4) c << c2 f,2 >>
  f'2 f4 c4 f,( aes) c( bes)
  aes2 aes4 ees' aes,4( c) ees4( des4)
  c4 c c aes4 aes4 f4 f bes4 aes4 c4( c4 c4) c << c2 f,2 >>
}

words = \lyricmode {
  E -- ter -- nal me -- mo -- ry, E -- ter -- nal me -- mo -- ry,
  ble -- ssed re -- pose and E -- ter -- nal me -- mo -- ry.
  Vič -- na -- ja pam -- jat, Vič -- na -- ja pam -- jat,
  Bla -- zen -- nyj po -- koj vič -- na -- ja -- ja pam -- jat.
}

\include "satb-books.ily"
