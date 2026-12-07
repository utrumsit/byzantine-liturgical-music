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

c'2^"Torzestvenno" f'4( g'4) a'2 g' c'' bes' a'4( bes' a' g'2) \bar "|" a'4 c''2 c''4 bes' a' g'2 \bar "|" a'4 bes'4 c''2 bes'4 a'4 g'2 \bar "|" a'2 bes'4 a'4 g'2 \bar "||" \break

%slavonic
c'4 f'( g') a'2 g'2 c'' bes' bes' a'4( bes' a' g'2) \bar "|"
a'2 c''4 c'' bes' a' g'2 \bar "|" \break  a'4 bes'2 c''4 c''8( bes'8) a'4 g'2 \bar "|"
c''2 bes' a'4( bes') a'4 g'1
\bar "|."






 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.


\new Voice = "alto"  { \voiceTwo  

 c'2 f'4( e'4) f'2 e' f' g' f'4( g' f' e'2) \bar "|" f'4 a'2 a'4 g' f' e'2 \bar "|" f'4 g'4 a'2 g'4 f'4 e'2 \bar "|" f'2 g'4 f'4 e'2 \bar "||"

%slavonic
c'4 f'( e') f'2 e'2 f' g' g' f'4( g' f' e'2) \bar "|"
f'2 a'4 a' g' f' e'2 \bar "|" f'4 g'2 a'4 a'8( g'8) f'4 e'2 \bar "|"
a'2 g' f'4( g') f'4 e'1
\bar "|."

 } >>

\new Lyrics \lyricsto soprano {Christ is ri -- sen from the dead! By death he tram -- pled Death; and to those in the tombs he gran -- ted life.

Chris -- tos vos -- kre -- se iz mert -- vych, smer -- ti -- ju smert po -- prav, i su -- sčim vo hro -- bich, zi -- vot da -- ro vav.
}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne

c'2 f4( c'4) c'2 c' c' d' c'4( c'4 c'4 c'2) 

c'4 c'2 c'4 c'4 c'4 c'2
c'4 c' c'2 c'4 c' c'2 
c'2 c'4 c'4 c'2

c'4 f4( c'4) c'2 c' c' c' d' c'4( c'4 c'4 c'2) 

c'2 c'4 c'4 c'4 c'4 c'2
c'4 c'2 c'4 c'4 c'4 c'2 
c'2 c'2 c'4( c'4 c'4) c'1

 } \\

\new Voice = "bass"  {  \voiceTwo
 
c2 f4( c4) f2 c2 a2 g2 f4( e f c2) 
f4 f2 f4 e f c2
f4 e f2 e4 f c2 
f2 e4 f c2

%slavonic


 c4 f4( c4) f2 c2 a2 g2 g2 f4( e f c2) 
f2 f4 f4 e f c2
f4 e2 f4 f8( e8) f4 c2 
f2 e2 f4( e4) f4 c1
 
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
title= "Christ is Risen E-1"
arranger= "Schudt"

tagline= "3/4/08"
}

