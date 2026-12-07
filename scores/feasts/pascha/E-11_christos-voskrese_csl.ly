\version "2.24.0"

%% Fit on one page as under 2.18 (2.24 spilled one system onto page 2): staff size 19.5 instead of 20.
#(set-global-staff-size 19.5)

\header {
  title = "Christos Voskrese"
  subtitle = "E-11"
  tagline = "typeset 3/14/2015"
}

global = {
  \key c \major
  \numericTimeSignature
  \time 2/4
}

soprano = \relative c'' {
  
\global

g4 c c8 d e4 g,4 c c8 d e4
f2 e d8( c) b( a) g2 
g4 c c8 d e4 g,4 c c8 d e4 d4. d8 d4 fis fis2 g4 r4 
c,8( g) e( g) c2 c8( g) e( g) e'2 f4( d) e c d g g8( f e d)
c8( g) e( g) c2 c8( g) e( g) e'2 g4( f) e d c b c2\fermata

%break
\tempo "Slower" c4.( a8) g4 bes8 bes8 a4 bes8 bes a4 a4 c4.( a8) g4 bes8 bes a4 bes8 bes a4 a 

\tempo "Tempo I" g4 c c8 d e4 g,4 c c8 d e4
f2 e d8( c) b( a) g2 
g4 c c8 d e4 g,4 c c8 d e4 g,4 c c8( d8) e8( f) g2 b,2 c4 r4 r4 d4( c) b c4 r4 r4 d4( c4) b4 c4 r4 c4 r4 c4 r4 c4. c8 c2

 \bar"|." 
}

alto = \relative c' {
  \global
  % Music follows here.
%perhaps put lyrics to alto part
e4 e4 e8 f g4 e4 e e8 f g4 g2 g2
f4 e d2 
e4 e e8 f g4 e4 e e8 f g4 
g4. g8 g4 a a2 b4 r 
e,8 r e r e2
e8 r e r g2 
g2 g4 g g c b2 

e,8 r e r e2
e8 r e r g2 
a2 g4 f e d e2 
%break
a4.( f8) e4 g8 g f4 g8 g f4 f 
a4.( f8) e4 g8 g f4 g8 g f4 f

e4 e e8 f g4 e4 e e8 f g4 
g2 g f4 e d2  
e4 e e8 f g4 e4 e e8 f g4 e4 e e a g2 g g4 g f a( g) g g g f a( g) g g r g r g r g4. g8 g2
}

tenor = \relative c' {
  \global
  % Music follows here.
 g4 g g8 b c4 g4 g g8 b c4 b2 c g4 g8( a) b2 
g4 g g8 b c4 g4 g g8 b c4 b4. b8 b4 c c2 d4 r4 
g,8 r8 g8 r8 g2 g8 r8 g8 r8 c2 b2 c4 e f e d2 
g,8 r8 g8 r8 g2 g8 r8 g8 r8 c2 d2 c4 a g g g2 

%break

c2 c4 c8 c8 c4 c8 c c4 c c2 c4 c8 c c4 c8 c c4 c4

 
 g4 g g8 b c4 g4 g g8 b c4 b2 c g4 g4 b2
 
g4 g g8 b c4 g4 g g8 b c4 g4 g4 c8( b) c( d) e2 f e4

e4 d f( e) d e 
e d f( e) d e r4 e r e r e4. e8 e2

}

bass = \relative c {
  \global
  % Music follows here.
c4 c c8 c c4 c4 c c8 c c4 d2 c b4 c g'8( f e d) 
c4 c c8 c c4 c4 c c8 c c4 d4. d8 d4 d d2 g2
c,8 r c r c2 c8 r c r c8( e g c)
g4( g,) c4 c b c g'2

c,8 r c r c2 c8 r c r c2
f4( d) e f g g, c2 

f2 c4 e8 e f4 c8 c f4 f 
f2 c4 e8 e f4 c8 c f4 f
c4 c c8 c c4 c4 c c8 c c4 d2 c2 b4 c <g' g,>2
c,4 c c8 c c4 c c c8 c c4 c c c f g2 g, c4 r r f4( g4) g, c4 r
r f( g) g, c4 r c4 r c r c4. c8 c2
}

verse = \lyricmode {
  % Lyrics follow here.
 Chris -- tos vos -- kre -- se, Chri -- stos vos -- kre -- se
 chris -- tos vos -- kre -- se, 
 Chris -- tos vos -- kre -- se, Chris -- tos vos -- kre -- se
 vos -- kre -- se iz mert -- vyich
 smer  ti  ju smert' po prav
 smer -- ti -- ju smert' po -- prav
 smer  ti ju smert' po prav 
 smer -- ti -- ju smert' po -- prav;

 i su -- sčim vo hro -- bich vo hro -- bich
 
 i su -- sčim vo hro -- bich vo hro -- bich

 ži -- vot da -- ro vav, ži -- vot da -- ro -- vav, ži -- vot da -- ro -- vav ži -- vot da -- ro -- vav ži -- vot da -- ro -- vav, ži -- vot, ži -- vot da -- ro -- vav

 ži -- vot da -- ro -- vav, ži -- vot da -- ro -- vav, ži vot da -- ro -- vav!
}

\score {
  \new ChoirStaff <<
    \new Staff \with {
      midiInstrument = "acoustic grand"
      instrumentName = \markup \center-column { "Soprano" "Alto" }
    } <<
      \new Voice = "soprano" { \voiceOne \soprano }
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    \new Lyrics \with {
      \override VerticalAxisGroup.staff-affinity = #CENTER
    } \lyricsto "alto" \verse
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
      tempoWholesPerMinute = #(ly:make-moment 120 4)
    }
  }
}
