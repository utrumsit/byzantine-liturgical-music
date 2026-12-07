\version "2.24.0"

\header {
  title = "L-17 Alleluia"
}

global = {
  \key d \major
  \time 4/4
  \partial 4
}

sopranoVoice = \relative c' {
  \global
  \dynamicUp
  d8\mf e fis4. fis8 e4. e8 fis4 fis r4 d8 fis a1 a2.\fermata \breathe 
  d,8 d b'2( a2 g2) fis g2( fis4) e fis4.( g8) a4 \breathe d,8 d8 b'2( a g) fis g2 fis4 e4 fis1\fermata
  % Music follows here.
  
}

verseSopranoVoice = \lyricmode {
  % Lyrics follow here.
  Al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia
  al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia
  
}

altoVoice = \relative c' {
  \global
  \dynamicUp
  r4 r1 r1 r4 d8\mf e fis2(
  e8 fis g e) fis4\fermata \breathe d8 d
  g2( fis e2) d2 e2( d4) cis
  d4.( e8) fis4 \breathe d8 d g2( fis e) d e2 d4 cis d1\fermata
  % Music follows here.
  
}

verseAltoVoice = \lyricmode {
  % Lyrics follow here.
  Al -- le -- lu -- ia al -- le -- lu -- ia Al -- le -- lu -- ia Al -- le -- lu -- ia Al -- le -- lu -- ia 
}

tenorVoice = \relative c' {
  \global
  \dynamicUp
  r4 r4 a8\mf d d( cis b cis d4) a4 r2 r4 d8 cis d2(
  cis8 d e cis) d4\fermata \breathe  d8 d d1( d2) d2 b2( a4) a 
  a2 d4 \breathe d8 d8 d1( d2) d2 b2 a4 a a1\fermata
  % Music follows here.
  
}

verseTenorVoice = \lyricmode {
  % Lyrics follow here.
Al -- le -- lu -- ia Al -- le -- lu -- ia  al -- le -- lu -- ia al -- le -- lu -- ia
al -- le -- lu -- ia al -- le -- lu -- ia
}

bassVoice = \relative c {
  \global
  \dynamicUp
  r4 r4 d8\mf fis a2 d,1 r4 fis8 a d2(
  a2) d,4\fermata \breathe r4 r4 g8 b d4 d, r4 a'8 ais b4 b g2( a4) a 
  d,2 d4 r4 r4 g8 b d4 d, r4 a'8 ais b4 b g2 a4 a d,1\fermata \bar "|."
  % Music follows here.
  
}

verseBassVoice = \lyricmode {
  % Lyrics follow here.
 Al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia 
 al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia al -- le -- lu -- ia 
}

sopranoVoicePart = \new Staff \with {
  instrumentName = "Soprano"
  midiInstrument = "acoustic grand"
} { \sopranoVoice }
\addlyrics { \verseSopranoVoice }

altoVoicePart = \new Staff \with {
  instrumentName = "Alto"
  midiInstrument = "acoustic grand"
} { \altoVoice }
\addlyrics { \verseAltoVoice }

tenorVoicePart = \new Staff \with {
  instrumentName = "Tenor"
  midiInstrument = "acoustic grand"
} { \clef "treble_8" \tenorVoice }
\addlyrics { \verseTenorVoice }

bassVoicePart = \new Staff \with {
  instrumentName = "Bass"
  midiInstrument = "acoustic grand"
} { \clef bass \bassVoice }
\addlyrics { \verseBassVoice }

\score {
  <<
    \sopranoVoicePart
    \altoVoicePart
    \tenorVoicePart
    \bassVoicePart
  >>
  \layout { }
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 100/4)
    }
  }
}
