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
%\accidentalStyle forget
\clef treble
 \key c \major \time 6/8
\new Voice = "soprano"   { \voiceOne \tempo  8=80

g'8.( a'16) g'8 e'4.  g'8.( a'16) g'8 e'4.  d''8.( cis''16) d''8 b'4. c''8.( b'16) c''8 g'4.

a'8.( gis'16) a'8 c''8.( b'16) a'8 g'8. a'16 g'8 e'4. 
a'8.( gis'16) a'8 c''8. b'16 a'8 g'8. a'16 g'8 e'4. 

b'8.( ais'16) b'8 d''8. c''16 b'8 c''4.( e''4.) 
c''8.( g'16) e'16( a'16) g'8. f'16 d'8 c'2.

 

%amen



 } \\



\new Voice = "alto"  { \voiceTwo 

e'8.( f'16) e'8 c'4.  e'8.( f'16) e'8 c'4.  f'8.( e'16) f'8 d'4. e'8.( dis'16) e'8 c'4.

f'8.( e'16) f'8 a'8. g'16 f'8 e'8.( f'16) e'8 c'4. 
f'8.( e'16) f'8 a'8. g'16 f'8 e'8. f'16 e'8 c'4. 

d'8.( cis'16) d'8 f'8. e'16 d'8 e'4.( g'4.) 
e'8.( e'16) c'16( f'16) e'8. d'16 b8 c'2.



 } >>

\new Lyrics \lyricsto soprano { 

\set stanza = "1." Si -- lent night, Ho -- ly night. All is calm, all is bright, round yon Vir -- gin Mo -- ther and Child. Ho -- ly in -- fant so ten -- der and mild. Sleep in Hea -- ven -- ly peace! Sleep in Hea -- ven -- ly peace! 
 }

\new Lyrics \lyricsto soprano {
\set stanza = "2."



Si -- lent night! Ho -- ly night! Shep -- herds quake at the sight; Glo -- ries stream from hea -- ven a -- far, Hea -- ven -- ly hosts sing A -- lle -- lu -- ia,
Christ, the Sa -- vior is born! Christ the Sa -- vior is born!



}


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
title= "Silent Night, Original Melody"


tagline= "12/11/2008"
}

