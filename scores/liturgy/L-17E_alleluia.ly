\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
\paper{

%annotate-spacing=##t
top-margin = 0
head-separation =  0
 
obsolete-between-system-padding = #0.1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space) 
obsolete-between-system-space = #0.1  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space) 
} 

 


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano" \relative c' { \voiceOne \cadenzaOn

d  e f2 d4 
f  e g2 f4
\bar "|"
f4 g a2 g2
f2 d4( e) f2 d1 \bar "|"

d\breve \bar "|"

%amen
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 

d4 d d2 d4 
d d d2 d4
d4  c f( e) d2 
d2 d2 d2 d1 \bar "|"

d\breve  \bar "|"



} >>

\new Lyrics \lyricsto soprano { 
A -- lle -- lu -- ia A -- lle -- lu -- ia A -- lle -- lu -- ia A -- lle -- lu -- ia 

Verse
}


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne
a4  a a2 a4 
a a bes2 a4 \bar "|"
a4 a c2 bes2
a2 a2  a2 a1

a\breve  \bar "|"



} \\

\new Voice = "bass" \relative c {  \voiceTwo 

d4 d4 d2 d4 
d4 d g,4( bes4) d
d4 c f2 g2
d2 d2 d2 d1

%Glory

d\breve \bar "|"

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
title= "Alleluia, L-17C"
arranger= "Schudt, after Archangelsky"

tagline= "4-19-11"
}

