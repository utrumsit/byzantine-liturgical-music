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
\new Voice = "soprano"  { \voiceOne  \relative d' {

f4 c f g a bes a g4 

c4( a) f bes a4( g) f2

f4 c f g a bes a g4 

c4( a) f bes a4( g) f2 \bar "||"

c'2( a4) d4 c1  f,2 bes4 a4 g1


c2 a4 d4 c1  f,2 bes4 a4 g1

f4 c f g a bes a g4 

c4 a f bes a4 g f2 \bar "|."



}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


c4 c d e f f f e4 

a4( f) d g f4( e) c2

c4 c d e f f f e4 

a4( f) d g f4( e) c2


a'2( f4) bes4 a1  f2 g4 f4 e1

a2 f4 bes4 a1  f2 g4 f4 e1


c4 c d e f f f e4 

a4 f d f f4 e c2






 } } >>

\new Lyrics \lyricsto soprano { 
\set stanza = "1. "

Vir -- gin Mo -- ther in -- ter -- ce -- ssor, O Ma -- ry Ma -- ry 
help to keep us from mis -- for -- tune 
O Ma -- ry Ma -- ry

O Ma -- ry,

Faith -- ful Mo -- ther,
Be our help -- er
Me -- di -- a -- tor,
Call u -- pon your son our sa -- vior
and pro -- tect us from all sin.



}

\new Lyrics \lyricsto soprano {
\set stanza = "2. "

If you leave us un -- pro -- tec -- ted, O Ma -- ry Ma -- ry
Mo -- ther of God we would per -- ish
O Ma -- ry Ma -- ry
}


\new Lyrics \lyricsto soprano {
\set stanza = "3. "


We are al -- ways Chris -- tian peo -- ple. O Ma -- ry Ma -- ry.
Un -- der your pro -- tec -- tive man -- tle. O Ma -- ry Ma -- ry.

}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne  



a4 a a c c d c c4 

c2 a4 d c4( bes4) a2 



a4 a a c c d c c4 

c2 a4 d c4( bes4) a2 

c2( c4) bes4 c1  a2 c4 c4 c1

c2 c4 bes4 c1  a2 c4 c4 c1


a4 a a c c d c c4 

c4 c a d c4 bes a2







} \\

\new Voice = "bass" \relative d {  \voiceTwo




f4 f d c f bes, c c4 

f2 f4 bes, c2 f2 

f4 f d c f bes, c c4 

f2 f4 bes, c2 f2 

f2( f4) f4 f1  f2 e4 f4 c1

f2 f4 f4 f1  f2 e4 f4 c1


f4 f d c f bes, c c4 

f4 f f bes, c4 c f2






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
{title= "Virgin Mother Intercessor, M-5"
arranger= ""

tagline= "10/15/2008"
}

