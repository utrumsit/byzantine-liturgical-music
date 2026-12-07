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
 \key d \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \bar ".|:-|" a'2^"3 times" d'' a'4 a' a' b'2 a'4 g' fis' e'2 \bar "|" e'4 fis' g'( b') a'( g') fis'2 \bar "|" a'4 a' d''2.( a'4 b'2 a'4 g') fis'1^"Fine" \bar ":|."
 
%glory
fis'2 fis'4 fis'\breve fis'4 fis'2 e'2 \bar "|" 
e'2 e'4 e'\breve e'4 \bar "|" e'2 fis' \bar "||"

e'4 fis' g'( b') a'( g') fis'2 \bar "|" a'4 a' d''2.( a'4 b'2 a'4 g') fis'1^"D.C. al Fine" \bar "||"

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  a'2 fis' fis'4 e'4 fis' g'2 fis'4 e'4 d' cis'2  
cis'4 d' e'( g') fis'( e') d'2 
a'4 a' fis'2.( fis'4 g'2 fis'4 e' d'1 )

%glory 

d'2 d'4 d'\breve d'4 d'2 cis'2 
cis'2 cis'4 cis'\breve cis'4 cis'2 d'2

cis'4 d' e'( g') fis'( e') d'2 
a'4 a' fis'2.( fis'4 g'2 fis'4 e' d'1 )
  } >>

\new Lyrics \lyricsto soprano { All you who have been bap -- tized in -- to Christ Have been clothed with Christ. Al -- le -- lu -- ia!
Glo -- ry "to the Father and to the Son, and to the Ho" -- ly Spi -- rit, now and "ever and fore" -- ver. A -- men. 

Have been clothed with Christ. Al -- le -- lu -- ia!

 }


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" { \voiceOne a2 a2 d'4 cis'4 d'4 d'2 d'4 cis' a4 a2
a4 a cis'( e') d'( cis') a2

a4 a a2.( a4 d'2 d'4 cis'4  a1)

%glory

a2 a4 a\breve a4 a2 a2 
a2 a4 a\breve a4 
a2 a2

a4 a cis'( e') d'( cis') a2

a4 a a2.( a4 d'2 d'4 cis'4  a2)
} \\

\new Voice = "bass"  {  \voiceTwo a2 d2 d4 a,4 d4 g,2 d4 a,4 d4 e2

e4 d4 a,4( a,) a,4( a,) d2

a4 a d2.( d4 g,2 a,4 cis4 d1)

%glory

d2 d4 d\breve d4 d2 a,2 
a,2 a,4 a,\breve a,4 a,2 d2

e4 d4 a,4( a,) a,4( a,) d2

a4 a d2.( d4 g,2 a,4 cis4 d1) }>>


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
title= "All You Who Have Been Baptized, B. L-15"
arranger= "Schudt"

tagline= "7/17/2007"
}

