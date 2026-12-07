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
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano" \relative f' { \voiceOne \cadenzaOn

%amen

f2^"Amen"( g2) f2  \bar "|." 

%And to your spirit

a2 g4 a bes2( a4 g) f2 \bar "|."

%To You O Lord

f4 a2 g f \bar "||" 


%Long Amen

f4^"Long Amen"( g a2 g4 a bes2 a4 g d2 e2) f1 \bar "|."

%One is Holy

f2 g a a \bar "|" bes2 a4( g) f2( g4 a) bes2( a4) g4 f2 \bar "|" f4 g a2 a4 a g a bes2 a2 \bar "|" g2.( f4 g a bes2 a g) f1 \bar "|."


 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 
%amen

f2( e2) c2  \bar "|." 

%And to your spirit

f2 e4 f g2( f4 e) c2 

%To You, O Lord


f4 f2 e c \bar "||" 

%Long Amen

f4( e f2 e4 f g2 f4 e d2 c2) c1

%One is Holy

f2 e2 f2 f2 
g2 f4( e) d2( e4 f)
g2( f4 e) d2 
d4 e f2 f4 f e f g2 f2 
e2. d4 e f g2 f e c1




 } >>

\new Lyrics \lyricsto soprano { A -- men. 


And to your spi -- rit. 

To you, O Lord.

A -- men.

One is ho -- ly one is Lord, Je -- sus Christ, to the glo -- ry of God the Fa -- ther. A -- men. 

 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c'{ \voiceOne
%amen

a2( bes2) a2  \bar "|." 

%And to your Spirit

c2 c4 c c2( a4 c4 ) a2


%To You O Lord

a4 c2 bes a \bar "||" 

%Long Amen

f4( c'4 c2 c4 c4 d2 d4 d bes2 bes2) a1

%One is Holy
f2 c'2 c2 c2 
c2 c2 a2( c4 c4) d2 (c4 bes) a2
a4 c4 c2 c4 c4 c4 c4 d2 c2
c2.( a4 c c bes2 c2 c4 bes4) a1

} \\

\new Voice = "bass"  \relative f {  \voiceTwo 

%amen

f2( c2) <f f,>2 \bar "|." 


% And to your Spirit
f2 e4 f c2( d4 e) f2


%To You O Lord


f4 f2 c <f f,> \bar "||" 

%Long Amen

f4( c4 f2 c'4 a g2 a4 bes g2 c,) <f f,>1


%One is Holy
f2 c f f
e c2 d2( c4 f4) bes,2 (c4 cis) d2
d4 c f2 f4 f e4 f bes,2 f'2
c2.( d4 c c c2 c2 c4 e) f1 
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
title= "After Lord's Prayer, One is Holy L-49B"
arranger= "Schudt, Woods (long amen)"

tagline= "1/14/2009"
}

