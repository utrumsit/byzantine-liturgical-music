\version "2.24.0"
\include "english.ly"
\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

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
\clef treble
 \key f \major 
\new Voice = "soprano"  { \voiceOne a'2 a'4 a'\breve a'4 a'2 g'2 \break

g'2 g'4 g'\breve g'4 g'2 a'2 \divisioMinima

a'4 a'\breve a'2. a'4 a'2 g'4 
\divisioMinima \break
g'2. g'4 g'2 a'2 \finalis
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  f'2 f'4 f'\breve f'4 f'2 e'2 

e'2 e'4 e'\breve e'4 e'2 f'2 \divisioMinima 

f'4 f'\breve f'2. f'4 f'2 e'4 
\divisioMinima
e'2. e'4 e'2 f'2 \finalis
         } >>

\new Lyrics \lyricsto soprano { Glo -- ry "to the Father, and to the Son, and to the Ho" -- ly Spi -- rit,

"   now" and "ever and forev" -- er. A -- men. 

Lord, "have mercy. Lord, have mercy." Lord, have mer -- cy.

"     Give" the bless -- ing. 
 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne c'2 c'4 c'\breve c'4 c'2 c'2 

c'2 c'4 c'\breve c'4 c'2 c'2 \divisioMinima 

c'4 c'\breve c'2. c'4 c'2 c'4 
\divisioMinima
c'2. c'4 c'2 c'2 \finalis
  } \\

\new Voice = "bass"  {  f2 f4 f\breve f4 f2 c2 

c2 c4 c\breve c4 c2 f2 \divisioMinima 

f4 f\breve f2. f4 f2 c4 
\divisioMinima
c2. c4 c2 f2 \finalis
 }>>


>>

%This works, putting four voices on two staves. If I can get lyrics to work, this will be fine.
 \layout {
         \context {
           \Staff
           \remove "Time_signature_engraver"
           \remove "Bar_engraver"
           \override Stem.transparent = ##t
         }
         \context {
           \Voice
           \override Stem.length = #0
         }
         \context {
           \Score
           forbidBreakBetweenBarLines = ##f
         }

       }


\midi {}

}
\header {
title= "Glory to the Father . . ."
arranger= "L-59"

tagline= "2/20/2007"
}

