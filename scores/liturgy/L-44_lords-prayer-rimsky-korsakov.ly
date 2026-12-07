\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.
\paper {
    #(set-paper-size "letter")
  }


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano" \relative f' { \voiceOne \cadenzaOn

a2\pp a2 a1 a4 a a a2\<( g4 f) g1\> \bar "|"
g4\pp g g g a2. a4 a g f2. f4 f f f f g2\< g4 g4 g4 a bes2\mf bes2 \bar "|"
bes4 bes bes bes bes bes2\>( a4) g a1\pp \bar "|"
a4 a a a a a2( g4) f g1 g4 g g g g g g g g a2.( g4) f1 \bar "|"
f4\< f f f f f f f2( g4 a) bes1 \bar "|"
bes4\f bes bes bes bes bes bes2\>( g2) a1\pp \bar "|."
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 

f2 f2 f1 f4 f f c1 e1
e4 e e e f2. f4 f e d2. d4 d d d d e2 e4 e e f g2 g2 
g4 g g g g g2( f4 e) f1
f4 f f f f c2. d4 e1
e4 e e e e e e e e f2.( e4) d1
d4 d d  d d d d d2( e4 f) g1
g4 g g g g g g( f4) e2 f1

 } >>

\new Lyrics \lyricsto soprano {  


Our Fa -- ther who art in hea -- ven, hal -- lowed  be thy name. Thy king 
-- dom come, thy will be done on earth as it is in hea -- ven. Give us this day our dai -- ly bread; and for -- give us our tress -- pass es as we for -- give those who tres -- pass a -- gainst us; and lead us not in -- to temp -- ta -- tion, but de -- li -- ver us from e -- vil.


 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c'{ \voiceOne

c2 c2 c1 c4 c4 c4 f,2 g4 a c1
c4 c c c c2. c4 c c a2. a4 a a a a c2
c4 c c c d2 d2
d4 d d d d d2( c4) c4 c1
c4 c c c c f,2( g4 a) c1
c4 c c c c c c c c c1 a
d4 d d d d d d a2( c) d1
d4 d  d d d d d2( c4 bes) a1

} \\

\new Voice = "bass"  \relative f {  \voiceTwo 

<<f2\pp f,2>> <<f'2 f,2>> << f'1 f,1>> f'4 f f f2\<( e4 d) c1\>
c4\pp c c c f2. f4 f c d2. d4 d d    d d c2\< 
c4 c c a g2\mf g2
g'4 g g g g g2\> c,2 f1\pp
f4 f f f f f2( e4) d c1
c4 c c c c c c c c f2.( c4) d1
d4\< d d d d d d d2( c4 a) g1
g4\f g g g g g g2\>( c2) f1\pp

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
\tempo 4 = 100
}

}
\header {
title= "Rimsky-Korsakov Lord's Prayer, L-44"
arranger= "Kahanick?"

tagline= "1/24/10"
}

