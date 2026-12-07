\version "2.24.0"
#(set-default-paper-size "letter")
\header {
  title = "GL-p.34 Now Do I Go to the Cross"
  arranger = "Woods, T."
}

global = {
  \key c \minor
  \time 4/4
}

soprano = \relative c' {
  \global
  \cadenzaOn ees2\p d4 c g'2.\< aes4\!( g\>) f g2\! \bar "|" \cadenzaOff
  \cadenzaOn ees2 d4 c g'2.\< aes4\! g\> f g2\! \bar "|" \cadenzaOff
  \cadenzaOn c2 g2 aes f ees\> d c1\! \bar "|" \cadenzaOff
  %refrain
  \repeat volta 2 {
    \cadenzaOn c'2\mf b4 c d2\< d4\! ees4\> d c b2\! \bar "|" \cadenzaOff
    \cadenzaOn c2 b4 c d2.\< ees4\! d\> c b2\! \bar "|" \cadenzaOff
    \cadenzaOn c2 g\> aes f ees d c1\! \cadenzaOff
  }
  % Music follows here.
  
}

alto = \relative c' {
  \global
  % Music follows here.
  
  \cadenzaOn c2 b4 c ees2. f4( ees) d ees2 \cadenzaOff
  \cadenzaOn c2 b4 c ees2. f4 ees d ees2 \cadenzaOff
  \cadenzaOn ees2 e2 f d c b c1 \cadenzaOff
  %refrain
  \repeat volta 2 {
    \cadenzaOn ees2 d4 ees f2 f4 g4 f ees d2 \cadenzaOff
    \cadenzaOn ees2 d4 ees f2. g4 f ees d2 \cadenzaOff
    \cadenzaOn ees2 e f d c b c1 \cadenzaOff
  }
}

tenor = \relative c' {
  \global
  % Music follows here.
  
  \cadenzaOn g2 g4 g c2. c4( c) bes bes2 \cadenzaOff
  \cadenzaOn g2 g4 g c2. c4 bes bes bes2 \cadenzaOff
  \cadenzaOn c2 c2 c c c b c1 \cadenzaOff
  %refrain
  \repeat volta 2 {
    \cadenzaOn g2\p g4 g aes2 aes4 c4 b c d2 \cadenzaOff
    \cadenzaOn g,2 g4 g aes2. c4 b c d2 \cadenzaOff
    \cadenzaOn c2 c c c c b c1 \cadenzaOff
}
}
bass = \relative c {
  \global
  % Music follows here.
  
  
  \cadenzaOn c2 d4 ees c2. f4( g) bes ees,2 \cadenzaOff
  \cadenzaOn c2 d4 ees c2. f4 g bes ees,2 \cadenzaOff
  \cadenzaOn aes2 g2 f4( g)  aes2 g g c,1 \cadenzaOff
  %refrain
  \repeat volta 2 {
    \cadenzaOn c2 c4 c c2 c4 c4 d ees g2 \cadenzaOff
    \cadenzaOn c,2 c4 c c2. c4 d ees g2 \cadenzaOff
    \cadenzaOn aes2 g f4( g) aes2 g g c,1 \cadenzaOff
}
}




\score {
  \new ChoirStaff <<
    \new Staff \with {
      midiInstrument = "acoustic grand"
      instrumentName = \markup \center-column { "Soprano" "Alto" }
    } <<
      \new Voice = "soprano" { \voiceOne \soprano } \addlyrics {
        \set stanza = #"1. "
        Now do I go to the Cross. No _  where else shall I find you. Je -- sus Lord, peace of my soul.
        There shall I find the Mo -- ther of God, 
      So -- rrow and pain pier -- cing her heart So -- rrow now is all I feel. }
      \addlyrics {
        \set stanza = #"2. "
        Dark -- ness has come over the earth, see -- ing its Lord suff -- ring such pain. All of na -- ture weeps for Christ.
        There a -- lone stands the Mo -- ther of God, left to shed tears all by her -- self full of so -- rrow by the Cross. }
      
      
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    
    \new Staff \with {
      midiInstrument = "acoustic grand"
      instrumentName = \markup \center-column { "Tenor" "Bass" }
    } <<
      \clef bass
      \new Voice = "tenor" { \voiceOne \tenor }
      \new Voice = "bass" { \voiceTwo \bass }
    >>
  >>
  \layout { }
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 100/4)
    }
  }
}
