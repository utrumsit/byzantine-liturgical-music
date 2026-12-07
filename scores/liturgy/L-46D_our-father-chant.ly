\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
%\paper {
%  #(set-paper-size "letter")
%%  left-margin = 1\in
%  line-width = 7\in
%  top-margin = 0\in
%}


\score {

\new ChoirStaff 
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative d' {

f4( g4) a2 g4 f4 e f a2 g2 \bar "|"
bes4( a g) f a2 g2 f2 \bar "|"
f4 a g f2 \bar "|"
f4 f\breve f4 g a2 g2 \bar "|"
g4 a bes a g( f) a2 g4 f2 \bar "|"
f4 g a g f a2 g4 g2 \bar "|" 
g4 g a bes2 a g4 g g f a2( g4) f2 \bar "|"
f4 f g a a g f a2 g2 \bar "|"
g4 a bes a g f a2( g2) f1 \bar "|."

}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {
d4( e4) f2 e4 d4 c d f2 e2 \bar "|"
g4( f e) d f2 e2 c2 \bar "|"
d4 f e d2 \bar "|"
d4 d\breve d4 e f2 e2 \bar "|"
e4 f g f e( d) f2 e4 c2 \bar "|"
d4 e f e d f2 e4 e2 \bar "|" 
e4 e f g2 f e4 e e d f2( e4) c2 \bar "|"
d4 d e f f e d f2 e2 \bar "|"
e4 f g f e d f2( e2) c1 \bar "|."






 } } >>

\new Lyrics \lyricsto soprano { 

Our Fa -- ther who art in hea -- ven, ha -- llowed be thy name; thy king -- dom come; thy "will be done on earth as it" is in hea -- ven. Give us this day our dai -- ly bread; and for -- give us our tres -- pa -- sses as we for -- give those who tres -- pass a -- gainst us; and lead us not in -- to temp -- ta -- tion, but de -- li -- ver us from e -- vil.
}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne  
a4( c) c2 c4 a g4 a c2 c2 
c4( c c) a a2 c4( bes) a2
a4 c c a2
a4 a\breve a4 c4 c2 c2
c4 c c c c( a)  a2 c4 a2
a4 c c c a c2 c4 c2
c4 c4 c c2 a2 c4 c c a a2( c8 bes) a2
a4 a c c c c a c2 c2
c4 c c c c a a2( c4 bes4) a1
} \\

\new Voice = "bass" \relative d {  \voiceTwo

d4( c4) f2 c4 d4 e d f2 c2 \bar "|"
c4( f c) d d2 c2 f2 \bar "|"
d4 f c d2 \bar "|"
d4 d\breve d4 c f2 c2 \bar "|"
c4 c c f c( d) d2 c4 f2 \bar "|"
d4 c f c d f2 c4 c2 \bar "|" 
c4 c f c2 d c4 c c d d2( c4) f2 \bar "|"
d4 d c f f c d f2 c2 \bar "|"
c4 c c f c d d2( c2) f1 \bar "|."

  }>>


>>

%This works, putting four voices on two staves. If I can get lyrics to work, this will be fine.
 %\layout {
  %       \context {
   %        \Staff
    %       \remove "Time_signature_engraver"
     %      \remove "Bar_engraver"
      %     \override Stem.transparent = ##t
       %  }
        % \context {
         %  \Voice
          % \override Stem.length = #0
        % }
         %\context {
         %  \Score
         %  forbidBreakBetweenBarLines = ##f
        % }

      % }

\layout{}

\midi {
\tempo 4 = 120
}

}
\header {
title= "Our Father L-46-D"
arranger= "Tone 4 podoben, Udivisia Josif, harm. Schudt"

tagline= "9/28/2009"
}

