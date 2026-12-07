\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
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
\accidentalStyle forget
\clef treble
 \key g \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn 

g'4 g' a' c''8 c'' b'4( a') g'2 \bar "|"
g'4 g' a' c'' b'( a') g'2 \bar "||"
c''4. b'8 d''4( b') a'2 \bar "|"
b'4. c''8 d''4 d'' \bar "|"
g'4( b') c''( a') g'2 g' \bar "||"

 



 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  

d'4 d' fis' fis'8 fis' g'4( fis') d'2 \bar "|"
d'4 d' fis' fis' g'( fis') d'2 \bar "||"
a'4. g'8 b'4( g') fis'2 \bar "|"
g'4. a'8 b'4 b' \bar "|"
g'4( g') a'( fis') d'2 d' \bar "||"
 } >>

\new Lyrics \lyricsto soprano { Praise the Lord from the hea -- vens, praise him in the high -- est. A -- lle -- lu -- ia! A -- lle -- lu -- ia! A -- lle -- lu -- ia!

 }


\new Staff = "tb" <<
\clef bass 
\key g \major

\new Voice = "tenor" { \voiceOne
b4 b c' a8 a d'4( c') b2 \bar "|"
b4 b c' a d'( c') b2 \bar "||"
d'4. d'8 d'4( d') d'2 \bar "|"
d'4. d'8 d'4 d' \bar "|"
b4( d') d'( c') b2 b \bar "||"

 } \\

\new Voice = "bass"  {  \voiceTwo

 g4 g d d8 d d4( d) g2 \bar "|"
g4 g d d d( d) g2 \bar "||"
d4. d8 d4( d) d2 \bar "|"
<g g,>4. <g g,>8 <g g,>4 <g g,> \bar "|"
<g g,>( <g g,>) d4( d4) <g g,>2 <g g,>2  \bar "||"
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
title= "Christmas Communion, C-16"
arranger= "Schudt, Thompson, Kahanick"

tagline= "11/25/07"
}

