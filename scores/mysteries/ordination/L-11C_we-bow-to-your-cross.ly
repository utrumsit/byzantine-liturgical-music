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
 \key d \major 
 \new Voice = "soprano"  { \voiceOne \cadenzaOn   fis'4^"3x"  a'2 g'4 g'4 fis'2 e'4( d'4 e' fis') g'2( fis' e'1) \bar "|" fis'4 g' a' a' fis'2 g'4( a') b' b' a' b' a'2( g'2) ^"fine" fis'1 \bar "||" 

fis'2 fis'4 fis'\breve fis'4 fis'2 e'2 \bar "|" e'2 e'4 e'\breve e'4 e'2 fis'2 \bar "||"  

fis'4 g' a' a' fis'2 g'4( a') b' b' a' b' a'2( g'2) ^"Da capo al fine" fis'1 \bar "||"



 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo   \cadenzaOn   fis'4 fis'2 e'4 e'4 d'2 cis'4( b4 cis' d') e'2( d' cis'1) \bar "|" d'4 e' fis' fis' d'2 e'4( fis') g' g' fis' g' fis'2( e'2)  d'1 \bar "||" 

d'2 d'4 d'\breve d'4 d'2 cis'2 \bar "|" cis'2 cis'4 cis'\breve cis'4 cis'2 d'2 \bar "||"  

d'4 e' fis' fis' d'2 e'4( fis') g' g' fis' g' fis'2( e'2)  d'1 \bar "||" 


  } >>

\new Lyrics \lyricsto soprano { We bow to your cross, O Lord, and we glo -- ri -- fy your ho -- ly re -- sur -- rec -- tion. Glo -- ry "to the Father, and to the Son, and to the Ho" -- ly Spi -- rit, now and "ever and forev" -- er. A -- men. and we glo -- ri -- fy your ho -- ly re -- sur -- rec -- tion.   }


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" { \voiceOne fis4 a2 cis'4 cis'4 d'2 a1 a2( a2 a1) \bar "|" 

a4 a d'4 d' a2 a4( d'4) d'4 d' d' d' d'2( cis')  a1

a2 a4 a\breve a4 a2 a2 \bar "|" a2 a4 a\breve a4 a2 a2 \bar "||"
a4 a d'4 d' a2 a4( d'4) d'4 d' d' d' d'2( cis')  a1

}  \\

\new Voice = "bass"  {  \voiceTwo fis4 d2 a,4 a,4 d2 a,1 a,2( d2 a,1) \bar "|" 

d4 d d4 d d2 d4( d4) g,4 g, a, g, a,2( cis)  d1

d2 d4 d\breve d4 d2 a,2 \bar "|" a,2 a,4 a,\breve a,4 a,2 d2 \bar "||"

d4 d d4 d d2 d4( d4) g,4 g, a, g, a,2( cis)  d1
}
>>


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
title= "We Bow to your Cross, L-11C"
arranger= "arr. Woods/Schudt"

tagline= "6/27/2008"
}

