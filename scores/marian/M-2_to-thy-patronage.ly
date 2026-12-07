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
 \key g \major 
\new Voice = "soprano"  { \voiceOne  \relative d' {

\cadenzaOn

g2( fis) g a b4( c) b1 \bar "|"
b2( a) g fis g( a) b1 a2( g) fis2 fis4 fis g1 \bar "|"
g1 fis2( g) a2 b4( c) b1 \bar "|"
b2( a2) g2( fis) g1 \bar "|"
a2 a4 a b1 a2 g2 fis1 g1 \bar "|"
a2. a4 b1( a2 c2) b2( a2) g2( b2) a2( g2) fis1 g1 \bar "|"
\repeat volta 1 {
g4 g g g g2 g4 a b2( a2) g2( fis) g1 }
%Repeat above

g4 g g g g2 g4 a b2(c4 a) g2( fis) g1 \bar "|."

}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


\cadenzaOn

e2( dis) e fis g4( a) g1 \bar "|"
g2( fis) e dis e( fis) g1 fis2( e) dis2 dis4 dis e1 \bar "|"
e1 dis2( e) fis2 g4( a) g1 \bar "|"
g2( fis2) e2( dis) e1 \bar "|"
fis2 fis4 fis g1 fis2 e2 dis1 e1 \bar "|"
fis2. fis4 g1( fis2 a2) g2( fis2) e2( g2) fis2( e2) dis1 e1 \bar "|"

e4 e e e e2 e4 fis g2( fis2) e2( dis) e1 
%Repeat above

e4 e e e e2 e4 fis g2(a4 fis) e2( dis) e1 




 } } >>

\new Lyrics \lyricsto soprano { 
To thy pa -- tro -- nage we ha -- sten O Vir -- gin Mo -- ther of God
De -- spise not our prayers in our need
de -- li -- ver us from all dan -- ger 
who a -- lone art pure and ble -- ssed.
O most ho -- ly Mo -- ther of God, save us!

O most ho -- ly Mo -- ther of God, save us!


}



\new Staff = "tb" <<
\clef bass 
\key g \major

\new Voice = "tenor" \relative c' { \voiceOne  

\cadenzaOn

b2( b) b d d4( d) d1 \bar "|"
d2( d) b b b( d) d1 d2( b) b2 b4 b b1 \bar "|"
b1 b2( b) d2 d2 d1 \bar "|"
d2( d2) b2( b) b1 \bar "|"
d2 d4 d d1 d2 b2 b1 b1 \bar "|"
d2. d4 d1( d2 c2) b2( b2) b2( b2) c2( b2) b1 b1 \bar "|"

b4 b b b b2 b4 d d2( b2) b2( b) b1 
%Repeat above

b4 b b b b2 b4 d d2(e4 c) b2( b) b1 




} \\

\new Voice = "bass" \relative d {  \voiceTwo

\cadenzaOn

e2( b) e d d2 g1 \bar "|"
g2( d) e b e( d) g1 d2( e) b2 b4 b e1 \bar "|"
e1 b2( e) d2 d2 g1 \bar "|"
g2( d2) e2( b) e1 \bar "|"
d2 d4 d g1 d2 e2 b1 e1 \bar "|"
d2. d4 g1( d2 dis2) e1 e1 dis2( e2) b1 e1 \bar "|"

e4 e e e e2 e4 d g2( d2) e2( b) e1 
%Repeat above

e4 e e e e2 e4 d g2(  a2) b2( b,) e1 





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
\tempo 4 = 90
}

}
\header 
{title= "To Thy Patronage, M-2"
arranger= ""

tagline= "6/3/2010"
}

