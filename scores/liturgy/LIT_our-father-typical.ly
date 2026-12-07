\version "2.24.0"

\header {
  title = "Our Father"
  subtitle = "typickal"
  composer = "Traditional"
  arranger = "Schudt"
}

global = {
  \key f \major
  \time 4/4
}

sopranoVoice = \relative c' {
  \global
  \dynamicUp
\cadenzaOn
f4 g a2 g f4 e f a2 g2  

% Music follows here.
  
}

verseSopranoVoice = \lyricmode {
  % Lyrics follow here.
  
}

altoVoice = \relative c' {
  \global
  \dynamicUp
  % Music follows here.
  f4 e f2 e2 d c d f2 e2
}

verseAltoVoice = \lyricmode {
  % Lyrics follow here.
  
}

tenorVoice = \relative c' {
  \global
  \dynamicUp
  % Music follows here.
  
}

verseTenorVoice = \lyricmode {
  % Lyrics follow here.
  
}

bassVoice = \relative c {
  \global
  \dynamicUp
  % Music follows here.
  
}

verseBassVoice = \lyricmode {
  % Lyrics follow here.
  
}

\score {
  <<
    \new Staff \with {
      instrumentName = "S-A"
      midiInstrument = "choir aahs"
    } { \sopranoVoice } { \altoVoice}
    \addlyrics { \verseSopranoVoice }
    \new Staff \with {
      instrumentName = "Alto"
      midiInstrument = "choir aahs"
    } { \altoVoice }
    \addlyrics { \verseAltoVoice }
    \new Staff \with {
      instrumentName = "Tenor"
      midiInstrument = "choir aahs"
    } { \clef "treble_8" \tenorVoice }
    \addlyrics { \verseTenorVoice }
    \new Staff \with {
      instrumentName = "Bass"
      midiInstrument = "choir aahs"
    } { \clef bass \bassVoice }
    \addlyrics { \verseBassVoice }
  >>
  \layout { }
  \midi {
    \tempo 4 = 100
  }
}
