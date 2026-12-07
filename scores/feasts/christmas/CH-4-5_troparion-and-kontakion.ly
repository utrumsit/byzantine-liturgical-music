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
 \key f \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative e' {

a4 a a a2 bes2 a2 \bar "|"
bes4 bes bes bes bes bes bes bes bes bes2.( bes4) a1 \bar "|"
a4 a a a a a2 bes4 bes4 a2 \bar "|"
bes4 bes bes bes bes bes bes2. bes4 a1 \bar "|"
a4 a a a2( bes) a2 \bar "|"
bes4 bes bes bes bes bes2 bes4 bes4 a2 \bar "|"
a2 a4 a g2 g4 a2 
 \bar "|."

f4 g a\breve g4 a bes( c) c2 \bar "|"
c4 c\breve bes2 a4 g4 f2 \bar "|."

f4 f^"Kontakion" g a a a a a g a bes2 c4 c2 \bar "|"
c4 c\breve c4 bes2 a4( g) f2 \bar "|"
f4( g) a4 a a a a a g4 a bes( c) c2 \bar "|"
c4 c c bes c d2. d4 c2 \bar "|"
c4 c c c c c c2 bes4 a2 \bar "|"
bes4( c) d( c) bes( a) bes2 a1 \bar "|."
 

}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


f4 f f f2 g2 fis2 \bar "|"
g4 g g g g g g g g g2.( e4) f1 \bar "|"
f4 f f f f f2 g4 g4 fis2 \bar "|"
g4 g g g g g g2. e4 f1 \bar "|"
f4 f f f2( g) fis2 \bar "|"
g4 g g g g g2 g4 e4 f2 \bar "|"
f2 f4 f e2 e4 f2 
 \bar "|."

d4 e f\breve e4 f g( a) a2 \bar "|"
a4 a\breve g2 f4 e4 d2 \bar "|."

d4 d e f f f f f e f g2 a4 a2 \bar "|"
a4 a\breve a4 g2 f4( e) d2 \bar "|"
d4( e) f4 f f f f f e4 f g( a) a2 \bar "|"
a4 a a g a bes2. bes4 a2 \bar "|"
a4 a a a a a a2 g4 f2 \bar "|"
g4( a) bes( a) g( f) g2 f1 \bar "|."
 



 } } >>

\new Lyrics \lyricsto soprano { 


Your birth, O Christ our God, has shed u -- pon the world the light of know -- ledge; for through it those who wor -- shipped the stars have learned from a star to wor -- ship you the Sun of Jus -- tice, and to know you, the Dawn from on High. Glo -- ry to you, O Lord.

Glo -- ry "to the Father and to the Son and to the" Ho -- ly Spi -- rit, now "and ever and for" -- ev -- er A -- men.

To -- day the Vir -- gin gives birth to the Tran -- scen -- dent One; and "the earth offers a cave to the Un" -- a -- pproach -- a -- ble. The an -- gels sing his glo -- ry with the shep -- herds; the wise men jour -- ney with the star. The e -- ter -- nal God is born for us as an in -- fant child.

}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne  


c4 c c c2 d2 d2 \bar "|"
d4 d d d d d d d d c2.( c4) c1 \bar "|"
c4 c c c c c2 d4 d4 d2 \bar "|"
d4 d d d d d c2. c4 c1 \bar "|"
c4 c c c2( d) d2 \bar "|"
d4 d d d d d2 c4 c4 c2 \bar "|"
c2 c4 c c2 c4 c2 
 \bar "|."

a4 c c\breve c4 c e( f) f2 \bar "|"
f4 f\breve c2 c4 bes4 a2 \bar "|."

a4 a c c c c c c c c e2 f4 f2 \bar "|"
f4 f\breve f4 c2 c4( bes) a2 \bar "|"
a4( c) c4 c c c c c c4 c e( f) f2 \bar "|"
f4 f f f f f2. f4 f2 \bar "|"
f4 f f f f f f2 c4 c2 \bar "|"
f4( f) f( f) e( f) e2 f1 \bar "|."
 


} \\

\new Voice = "bass" \relative d {  \voiceTwo


f4 f f a2 g2 d2 \bar "|"
g4 g g g g g g g g c,2.( c4) f1 \bar "|"
f4 f f f f a2 g4 g4 d2 \bar "|"
g4 g g g g g c,2. c4 f1 \bar "|"
f4 f f a2( g) d2 \bar "|"
g4 g g g g g2 g4 e4 f2 \bar "|"
f2 f4 f c2 c4 f2 
 \bar "|."

d4 c f\breve c4 c c( f) f2 \bar "|"
f4 f\breve e2 f4 c4 d2 \bar "|."

d4 d c f f f f f c c c2 f4 f2 \bar "|"
f4 f\breve f4 e2 f4( c) d2 \bar "|"
d4( c) f4 f f f f f c4 c c( f) f2 \bar "|"
f4 f f g f bes2. bes,4 f'2 \bar "|"
f4 f f f f f f2 e4 f2 \bar "|"
bes,2 bes2 c2 c2 <<f1 f,1>>  \bar "|."
 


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
\tempo 4 = 120
}

}
\header {
title= "Christmas Troparion and Kontakion CH-4,5"
arranger= "revised Schudt"

tagline= "10/8/2008"
}

