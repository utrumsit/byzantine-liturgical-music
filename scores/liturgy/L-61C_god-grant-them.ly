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
\new Voice = "soprano" \relative c' { \voiceOne \cadenzaOn

d2 b4( c) d2 \bar "|" d4 d g a b2 \bar "|" b2 c4( b4) a2 \bar "|" a4 a b a g2 \bar "|"


d2( b4 c) d2 \bar "|" d2 g4 a b2 \bar "|" b2 c4( b4) a2 \bar "|" a4 a b a g2 \bar "|."


 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 

d2 b4( c) d2 \bar "|" d4 d g fis g2 \bar "|" g2 a4( g4) fis2 \bar "|" fis4 fis g fis d2 \bar "|"


d2( b4 c) d2 \bar "|" d4 d g fis g2 \bar "|" g2 a4( g4) fis2 \bar "|" fis4 fis g fis d2 \bar "|"




 } >>

\new Lyrics \lyricsto soprano { 
\set stanza = "1."
God grant them ma -- ny ble -- ssed years. God grant them ma -- ny ble -- ssed years. 

In health and ha -- ppi -- ness, God grant them ma -- ny ble -- ssed years. 

}


\new Lyrics \lyricsto soprano {
\set stanza = "2. "

Mno haja lit bla " " ha -- ja lit Mno haja lit bla " " ha ja lit
"voz dravi" je spa se -- ni  je mno haja lit bla ha ja " " lit

}






\new Staff = "tb" <<
\clef bass 
\key g \major

\new Voice = "tenor" \relative c{ \voiceOne

d2 b4( c) d2 
d4 d b' c d2
d2 e4( d) c2 
c4 c d c b2

d,2( b4 c) d2 
d4 d b' c d2
d2 e4( d) c2 
c4 c d c b2



} \\

\new Voice = "bass"  \relative f {  \voiceTwo 

d2 b4( c) d2
d4 d4 g4 d4 g2
g2 d4( d) d2 
d4 d4 g4 d4 g2


d2( b4 c) d2
d4 d4 g4 d4 g2
g2 d4( d) d2 
d4 d4 g4 d4 g2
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
title= "God Grant Them L-61-D"
arranger= "Schudt"

tagline= "1/25/2009"
}

