\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

\paper {
system-count=5
}


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key d \major 
\new Voice = "soprano" \relative f' { \voiceOne \cadenzaOn

 a4 a a a a g fis( g) a2 \bar "|"
 c4 b a2 a4( b4) a2 \bar "|"
 a4( b) a a a fis g2 fis e \bar "|"
 e4 fis fis  fis fis g a( g) fis2 \bar "|"
 b2 a4 gis a b a g fis2 \bar "|"
 b4 b a gis a4( b) a g fis2 \bar "|"
 e4 fis2 e4 fis fis fis fis fis g a4( g) fis2 \bar "|"
 a4 a a a a fis g4 fis2 e2 \bar "|"
 b'4 b b b a gis a2( b) fis1 \bar "||"


 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 

 fis4 fis fis fis fis e d( e) fis2 \bar "|"
 a4 g fis2 fis4( g4) fis2 \bar "|"
 fis4( g) fis fis fis d e2 d cis \bar "|"
 cis4 d d  d d e fis( e) d2 \bar "|"
 g2 fis4 f fis g fis e d2 \bar "|"
 g4 g fis f fis4( g) fis e d2 \bar "|"
 cis4 d2 cis4 d d d d d e fis4( e) d2 \bar "|"
 fis4 fis fis fis fis d e4 d2 cis2 \bar "|"
 g'4 g g g fis f fis2( g) d1 \bar "||"




 } >>

\new Lyrics \lyricsto soprano {  


Our Fa -- ther who art in hea -- ven, hal -- lowed  be thy name. Thy king 
-- dom come, thy will be done on earth as it is in hea -- ven. Give us this day our dai -- ly bread; and for -- give us our tress -- pass es as we for -- give those who tres -- pass a -- gainst us; and lead us not in -- to temp -- ta -- tion, but de -- li -- ver us from e -- vil.


 }


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c'{ \voiceOne
d4 d d d d cis a( cis) d2
d4 d d2 d4( d4) d2
d4( d) d d d a cis2 a2 a2
a4 a4 a a a cis d4( cis) a2
d2 a4 a a d4 a4 cis a2
d4 d a a a( d) a cis a2
a4 a2 a4 a a a a a cis d( cis) a2
d4 d d d d a cis a2 a2 
d4 d4 d d d d d2( d) a1

} \\

\new Voice = "bass"  \relative f {  \voiceTwo 
d4 d d d d a d( g) d2
d4 g d2 d4( d) d2
d4 g d d d d a2 d2 a2
a4 d4 d d d a d( a) d2
g,2 d'4 d d g, d' a d2
g4 g d d d( g) d a d2
a4 d2 a4 d d d d d a d( a) d2
d4 d d d d d a d2 a2
g'4 g g g d4 d d2(  g2 ) d1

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
\tempo 4 = 140
}

}
\header {
title= "Paschal Lord's Prayer, L-46E"
arranger= "Schudt"

tagline= "3/11/09"
}

