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
%\accidentalStyle forget
\clef treble
 \key g \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn  g'4 g' g' g' g' g' a' a'  \bar "|" a'( g' fis' g') a'2 g'1( fis'2 g'4 fis' e'2 fis') e'1 \bar "||"

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo e'4 e'4 e' e' e' e' fis' fis' fis'( d'2.) d'2 d'1( d' d') b1  
  } >>

\new Lyrics \lyricsto soprano { Al -- le -- lu -- ia, Al -- le -- lu -- ia, Al -- le -- lu -- ia.   }


\new Staff = "tb" <<
\clef bass 
\key g \major

\new Voice = "tenor" { \voiceOne b4 b b b b b d' d' d'(  b a b) d'2 b1( a2 b4 a b2 a2) g1 } \\

\new Voice = "bass"  {  \voiceTwo e4 e e e e e d d d1 fis2 g1( d1 g2 d2) e1 }>>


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
title= "Alleluia, Znammeny tone 2, L-17B"
arranger= "Arkhangelsky"

tagline= "3/12/2008"
}

