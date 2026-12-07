\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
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
#(set-accidental-style 'forget)
\clef "G_8"
 \key g \major 
\new Voice = "soprano" \relative f { \voiceOne \cadenzaOn

%amen


e4 dis2( e4 fis) g2 fis4( g) a( g) fis2( g4 a2)

\bar "|"

b2 c2 b2. a4 g2( fis2) e4( dis) e1



 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f { \voiceTwo 
%amen



e4 dis2( e4 fis) e2 dis4( e) fis( e) dis2( e4 fis2)

\bar "|"

g2 a2 g2. fis4 e2( dis2) b4( dis) e1

\bar ".|-|"

 } >>

\new Lyrics \lyricsto soprano { 


The Lord reigns, the Lord reigns, He is clothed in ma -- je -- sty. 



 }


\new Staff = "tb" <<
\clef bass 
\key g \major

\new Voice = "tenor" \relative c'{ \voiceOne
%amen



} \\

\new Voice = "bass"  \relative f {  \voiceTwo 

%amen
e4 b2( b4 b) e2 b4( b) b( b) b2( b4 d2)

\bar "|"

g,2 a2 b2. c4 d2( dis2) e4( b) e,1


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
\context {
       \Score
       tempoWholesPerMinute = #(ly:make-moment 110 4)
       }
}

}
\header {
title= "Saturday Evening Prokiemenon"
arranger= "Schudt"

tagline= "9/13/2016"
}

