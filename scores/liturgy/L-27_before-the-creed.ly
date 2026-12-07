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
\new Voice = "soprano"  { \voiceOne \cadenzaOn

%amen

f'2( g'2) f'2  \bar "|." \break

%And to your spirit

a'2 g'4 a' bes'2( a'4 g'4) f'1 \bar "||" \break

%The Father etc.

f'4 a'4. a'8 g'4 a' bes'2 c''4 c'' bes' a' g'2 f'2 \bar "|" \break
f'4 a'4. a'8 a'4 g' a' bes'2 a'2 g'4( f'4) g'4 a'4 bes'2.( a'4 g'2) f'1 \bar "|." \break
 \pageBreak

%Second Antiphon

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo 

f'2( e'2) c'2 

%atys

f'2 e'4 f'4 g'2( f'4 e'4) c'1

%tfats

c'4 f'4. f'8 e'4 f' g'2 a'4 a' g' f' e'2 c'2 \bar "|"
c'4 f'4. f'8 f'4 e' f' g'2 f'2 e'4( d'4) e'4 f'4 g'2.( f'4 e'2) c'1
 } >>

\new Lyrics \lyricsto soprano { A -- men. And to your spi -- rit. 
The Fa -- ther and the Son, and the Ho -- ly Spi -- rit, the Tri -- ni -- ty, one in e -- ssence and un -- di -- vi -- ded. }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne

a2( bes2) a2

%atys

c'2 c'4 c'4 c'2( d'4 c'4) a1

a4 c'4. c'8 c'4 c' c'2 c'4 c' c' c' c'2 c'2 \bar "|"
a4 c'4. c'8 c'4 c' c' c'2 c'2 c'4( a4) c'4 c'4 c'2.( c'4 c'2) a1

} \\

\new Voice = "bass"  {  \voiceTwo 

f2( c2) <f f,>2

%atys

f2 c4 f4 c2( d4 c4) <f f,>1

%tfats

f4 f4. f8 c4 f e2 f4 f e f c2 f2 \bar "|"
f4 f4. f8 f4 c f e2 f2 c4( d4) c4 f4 e2.( f4 c2) <f f,>1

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
\tempo 4 = 110
}

}
\header {
title= "Before the Creed, L-27"
arranger= "Schudt"

tagline= "10/7/2007"
}

