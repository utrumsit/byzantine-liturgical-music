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
 \key f \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn 
%Creed
\relative c'
{
f4 g4 a2 a4 a\breve a4 a2 g2 \bar "|"
e4 g2 g4 g\breve g4 f a2 a4 a2 \bar "|"
f4 f g a a a\breve a4 a2 g2 \bar "|"
e4 e f g g g g f a2 a \bar "|"
f4 g a2 a4 a a a2 g2 \bar "|"
e4 g2 g4 g g2 \bar "|"
g4 g\breve g4 g2 \bar "|"
g4 g f a2 a4 a2 \bar "|"
f4 a2 a4 a\breve a4 a2 g2 \bar "|"
e4 e f g2 g4 g\breve g4 g f a2 \bar "|"
f4 g a2 a4 a\breve a4 a2 g2 \bar "|"
e4 g2 g4 g f a2 a2 \bar "|"
f4 a2 a4 a4 a2 g2 \bar "|"

%page 2

e4 g2 g4 g  f a2 a2 \bar "|"
f4 g a2 a4 a\breve a4 a2 g2 \bar "|"
e4 e f g2 g4 g\breve g4 g2 \bar "|" 
g4 g\breve g4 f a2 a4 a2 \bar "|"
f4 f g a2 a4 a\breve a4 a2 g2 \bar "|"
e4 g2 g4 g\breve g4 g2 \bar "|"
g4 g g f a2 a2 \bar "|"
f4 a2 a4 a\breve a4 a2 g4 g2 \bar "|"
e4 f g2 g4 g\breve g4 f a2 \bar "|"
f4 g a2 a4 a\breve a4 g2 \bar "|" 
g4 a bes bes a c bes a2 g2 f1 


\bar "|."
 }} \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo  
%Creed
 d4 e4 f2 f4 f\breve f4 f2 e2 \bar "|"
c4 e2 e4 e\breve e4 d f2 f4 f2 \bar "|"
d4 d e f f f\breve f4 f2 e2 \bar "|"
c4 c d e e e e d f2 f \bar "|"
d4 e f2 f4 f f f2 e2 \bar "|"
c4 e2 e4 e e2 \bar "|"
e4 e\breve e4 e2 \bar "|"
e4 e d f2 f4 f2 \bar "|"
d4 f2 f4 f\breve f4 f2 e2 \bar "|"
c4 c d e2 e4 e\breve e4 e d f2 \bar "|"
d4 e f2 f4 f\breve f4 f2 e2 \bar "|"
c4 e2 e4 e d f2 f2 \bar "|"
d4 f2 f4 f4 f2 e2 \bar "|"

%page 2

c4 e2 e4 e  d f2 f2 \bar "|"
d4 e f2 f4 f\breve f4 f2 e2 \bar "|"
c4 c d e2 e4 e\breve e4 e2 \bar "|" 
e4 e\breve e4 d f2 f4 f2 \bar "|"
d4 d e f2 f4 f\breve f4 f2 e2 \bar "|"
c4 e2 e4 e\breve e4 e2 \bar "|"
e4 e e d f2 f2 \bar "|"
d4 f2 f4 f\breve f4 f2 e4 e2 \bar "|"
c4 d e2 e4 e\breve e4 d f2 \bar "|"
d4 e f2 f4 f\breve f4 e2 \bar "|" 
e4 f g g f a g f2 e2 c1 



 } >>

\new Lyrics \lyricsto soprano { I be -- lieve in "one God, the Father" Al -- migh -- ty, Cre -- a -- tor "of heaven and earth, of all things visible" and in -- vi -- si -- ble; and in one Lord Je -- "sus Christ, Son of God, the only" -- be -- go -- tten, born of the Fa -- ther be -- fore all a -- ges.

Light from light, true God from true God, be -- go -- tten, not made, one "in essence with the" Fa -- ther; through whom all things were made. 

For us and "for our salvation, he came down" from hea -- ven and was in -- car -- nate "from the Holy Spirit and the Virgin Mary," and  be -- came man. 

He was cru -- ci -- "fied for us under Pon" -- tius Pi -- late, and su -- ffered and was bu -- ried. He rose on the third day a -- ccor -- ding to the scri -- ptures. He a -- scen -- ded "into heaven and is seated at the right hand of" the Fa -- ther, and he is com -- ing "again in glory to judge the living and" the dead, and "his king" -- dom will have no end. 

And in the Ho -- ly "Spirit, the Lord, the Creator of Life, who proceeds from" the Fa -- ther. To -- ge -- ther "with the Father and the Son he is worshiped and glo" ri -- fied; he spoke through the pro -- phets. In one ho -- "ly, catholic, and ap" -- o -- sto -- lic Church. I pro -- fess one "baptism for the remi" -- ssion of sins. I ex -- pect the  "resurrection of" the dead and the life of the world to come. A -- men.

 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne

%a4 c4 c2 c4 c\breve c4 c2 c2 
%c4 c2 c4 c\breve c4 a4 c2 c4 c2 
%a4 a4 c c c c\breve c4 c2 c2
%c4 c a4 c c c c a c2 c2
%light from light
%a4 c4 c2 c4 c c c2 c
%c4 c2 c4 c4 c2 
%c4 c\breve c4 c2
%c4 c4 a c2 c4 c2 
%a4 c2 c4 c\breve c4 c2 c2 
%and was incarnate
%c4 c a c2 c4 c\breve c4 c a c2
%a4 c c2 c4 c\breve c4 c2 c2 
%c4 c2 c4 c a c2 c2
%a4 c2 c4 c c2 c2 
%c4 c2 c4 c a c2 c
%He ascended
%a4 c c2 c4 c\breve c4 c2 c2
%c4 c a c2 c4 c\breve c4 c2
%c4 c\breve c4 a c2 c4 c2
%a4 a c c2 c4 c\breve c4 c2 c2
%c4 c2 c4 c\breve c4 c2
%c4 c c a c2 c2 
%c4 c2 c4 c\breve c4 c2 c4 c2
%c4 a c2 c4 c\breve c4 a c2
%a4 c c2 c4 c\breve c4 c2
%c4 c4 c4 c4 c4 c c c2 c2 a1


%Creed
 } \\

\new Voice = "bass" \relative c {  \voiceTwo
d4 c f2 f4 f\breve f4 f2 c2 
c4 c2 c4 c\breve c4 d4 f2 f4 f2
d4 d c f4 f f\breve f4 f2 c2
c4 c d4 c4 c c c d f2 f2 
%Light from light
d4 c f2 f4 f f f2 c2
c4 c2 c4 c c2
c4 c\breve c4 c2
c4 c d4 f2 f4 f2
d4 f2 f4 f\breve f4 f2 c2
%and was incarnate
c4 c d c2 c4 c\breve c4 c d f2
d4 c f2 f4 f\breve f4 f2 c2 
c4 c2 c4 c d f2 f
d4 f2 f4 f4 f2 c2
c4 c2 c4 c d f2 f2 
%he ascended
d4 c f2 f4 f\breve f4 f2 c2
c4 c c c2 c4 c\breve c4 c2
c4 c\breve c4 d f2 f4 f2
d4 d c f2 f4 f\breve f4 f2 c2
c4 c2 c4 c\breve c4 c2
c4 c c d f2 f
d4 f2 f4 f\breve f4 f2 c4 c2
c4 c c2 c4 c\breve c4 d f2 
d4 c f2 f4 f\breve f4 c2
c4 f bes, bes f' f c f2 c2 f\breve



 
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
title= "Creed L-28"
arranger= "Schudt"

tagline= "11/15/07"
}

