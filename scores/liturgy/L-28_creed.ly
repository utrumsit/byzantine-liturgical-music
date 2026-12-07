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
\new Voice = "soprano"  { \voiceOne \cadenzaOn 
%Creed
a'4. a'8 a'2 f'4 f'\breve f'4 g' a'2( g'4 f') e'2 \bar "|"
e'4 e'\breve e'4 e' g' g' g' f' e' f'2 f'4 f'2 \bar "|"
a'4 a'\breve a'4 a' a' a' bes' c''2( bes'4 a'4) g'2 \bar "|"
g'4 g'\breve g'4 a'2 a'2 \bar "|"
f'4 f'\breve f'4 f'4 g'4 a'2( g'4 f'4) e'2 \bar "|"
e'4 e' e' e' e'2 \bar "|"
e'4 e'\breve e'4 g'2 g'2 \bar "|"
g'4 f'4 e'4 f'2 f'4 f'2 \bar "|"
%for us and for our salvation
a'4 a'\breve a'4 bes'  c''2( bes'4 a'4) g'2 \bar "|"
g'4 g'\breve g'4 a'2 a' \bar "|"
f'4 f'\breve f'4 f'4 g'4 a'2( g'4 f'4) e'2 \bar "|"
e'4 f'2 e'2  e'4 ^","  e' f'2 e'2 \bar "|"
e'4 e'\breve e'4 g'4 g' f' e' f'2 f'2 \bar "|"
a'4 a'\breve a'4 bes' c''2( bes'4 a') g'2 \bar "|"
g'4 g'\breve g'4 g'2 \bar "|"
g'4 g'\breve g'4 a'2 a'4 a'2 \bar "|"

%and in the holy spirit
f'4 f'\breve f'4 g' a'2( g'4 f'4) e'2 \bar "|"
e'4 e'\breve e'4 e'2 \bar "|"
e'4 g'2 f'4 e'4 f'2 f'2 \bar "|"
a'4 a'\breve a'4 bes' c''2( bes'4) a'4 g'2 \bar "|"

g'4 g'\breve g'4 a'2 a'4 a'4 a'2 \bar "|"
f'4 f'\breve f'4 g'4 a'2 a'4 g'4 f'4 e'2 \bar "|"
e'4 e' g'2 g'4 g' bes' bes' a'2  g'2 ^"," f'1 
 



\bar "|."
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  
%Creed
f'4. f'8 f'2 d'4 d'\breve d'4 e' f'2( e'4 d') cis'2 \bar "|"
cis'4 cis'\breve cis'4 cis' e' e' e' d' cis' d'2 d'4 d'2 \bar "|"
f'4 f'\breve f'4 f' f' f' g' a'2( g'4 f'4) e'2 \bar "|"
e'4 e'\breve e'4 f'2 f'2 \bar "|"
d'4 d'\breve d'4 d'4 e'4 f'2( e'4 d'4) cis'2 \bar "|"
cis'4 cis' cis' cis' cis'2 \bar "|"
cis'4 cis'\breve cis'4 e'2 e'2 \bar "|"
e'4 d'4 cis'4 d'2 d'4 d'2 \bar "|"
%for us and for our salvation
f'4 f'\breve f'4 g'  a'2( g'4 f'4) e'2 \bar "|"
e'4 e'\breve e'4 f'2 f' \bar "|"
d'4 d'\breve d'4 d'4 e'4 f'2( e'4 d'4) cis'2 \bar "|"
cis'4 d'2 cis'2  cis'4 ^","  cis' d'2 cis'2 \bar "|"
cis'4 cis'\breve cis'4 e'4 e' d' cis' d'2 d'2 \bar "|"
f'4 f'\breve f'4 g' a'2( g'4 f') e'2 \bar "|"
e'4 e'\breve e'4 e'2 \bar "|"
e'4 e'\breve e'4 f'2 f'4 f'2 \bar "|"

%and in the holy spirit
d'4 d'\breve d'4 e' f'2( e'4 d'4) cis'2 \bar "|"
cis'4 cis'\breve cis'4 cis'2 \bar "|"
cis'4 e'2 d'4 cis'4 d'2 d'2 \bar "|"
f'4 f'\breve f'4 g' a'2( g'4) f'4 e'2 \bar "|"

e'4 e'\breve e'4 f'2 f'4 f'4 f'2 \bar "|"
d'4 d'\breve d'4 e'4 f'2 f'4 e'4 d'4 cis'2 \bar "|"
cis'4 cis' e'2 e'4 e' g' g' f'2  e'2 ^"," c'1 
 

 } >>

\new Lyrics \lyricsto soprano { I be -- lieve in "one God, the Fa" -- ther Al -- migh -- ty, Cre -- "ator of heaven and earth, of" all things vi -- si -- ble and in -- vi -- si -- ble; and "in one Lord Jesus Christ, Son of" God, the on -- ly -- be -- go -- tten, born "of the Father before" all a -- ges.

Light "from light," true God from true God, be -- go -- tten, not made, one "in essence with" the Fa -- ther; through whom all things were made. 

For "us and for our salvation, he came" down from hea -- ven and "was incarnate from the Holy Spirit and the Virgin Mary, and " be -- came man. 

He "was crucified for us un" -- der Pon -- tius Pi -- late, and su -- ffered and was bu -- ried. He "rose on the third day" a -- ccor -- ding to the scri -- ptures. He "ascended into heaven and is seated at the right hand" of the Fa -- ther, and "he is coming again in glory to judge the living and" the dead, and "his kingdom" will have no end. 

And "in the Holy Spirit, the Lord, the Creator of Life, who proceeds" from the Fa -- ther. To -- "gether with the Father and the Son he is worshiped and glo" -- ri -- fied; he spoke through the pro -- phets. In "one, holy, catholic, and" a -- po -- sto -- lic Church. I "profess one baptism for the" re -- mi -- ssion of sins. I "expect the" re -- su -- rre -- ction of the dead and the life of the world to come. A -- men.

 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne

%Creed
c'4. c'8 c'2 a4 a\breve a4 c' c'2( a4 a) a2 \bar "|"
a4 a\breve a4 a cis' cis' cis' a a a2 a4 a2 \bar "|"
c'4 c'\breve c'4 c' c' c' c' c'2( c'4 c'4) c'2 \bar "|"
c'4 c'\breve c'4 c'2 c'2 \bar "|"
a4 a\breve a4 a4 c'4 c'2( a4 a4) a2 \bar "|"
a4 a a a a2 \bar "|"
a4 a\breve a4 cis'2 cis'2 \bar "|"
cis'4 a4 a4 a2 a4 a2 \bar "|"
%for us and for our salvation
c'4 c'\breve c'4 c'  c'2( c'4 c'4) c'2 \bar "|"
c'4 c'\breve c'4 c'2 c' \bar "|"
a4 a\breve a4 a4 c'4 c'2( a4 a4) a2 \bar "|"
a4 a2 a2  a4  a a2 a2 \bar "|"
a4 a\breve a4 cis'4 cis' a a a2 a2 \bar "|"
c'4 c'\breve c'4 c' c'2( c'4 c') c'2 \bar "|"
c'4 c'\breve c'4 c'2 \bar "|"
c'4 c'\breve c'4 c'2 c'4 c'2 \bar "|"

%and in the holy spirit
a4 a\breve a4 c' c'2( a4 a4) a2 \bar "|"
a4 a\breve a4 a2 \bar "|"
a4 cis'2 a4 a4 a2 a2 \bar "|"
c'4 c'\breve c'4 c' c'2( c'4) c'4 c'2 \bar "|"

c'4 c'\breve c'4 c'2 c'4 c'4 c'2 \bar "|"
a4 a\breve a4 c'4 c'2 c'4 a4 a4 a2 \bar "|"
a4 a cis'2 cis'4 cis' e' e' d'2  c'2 ^"," a1 
 } \\

\new Voice = "bass"  {  \voiceTwo
 f4. f8 f2 d4 d\breve d4 a,4 d2( cis4 d) a,2 \bar "|"
a,4 a,\breve a,4 a,4 a, a, a, a, a, d2 d4 d2 \bar "|"


f4 f\breve f4 f f f c f2( e4 f4) c2 \bar "|"
c4 c\breve c4 f2 f2 \bar "|"
d4 d\breve d4 d4 a,4 d2( cis4 d4) a,2 \bar "|"
a,4 a, a, a, a,2 \bar "|"
a,4 a,\breve a,4 a,2 a,2 \bar "|"
a,4 a,4 a,4 d2 d4 d2 \bar "|"
%for us and for our salvation
f4 f\breve f4 c  f2( e4 f4) c2 \bar "|"
c4 c\breve c4 f2 f \bar "|"
d4 d\breve d4 d4 a,4 d2( cis4 d4) a,2 \bar "|"
a,4 d2 a,2  a,4 ^","  a, d2 a,2 \bar "|"
a,4 a,\breve a,4 a,4 a, a, a, d2 d2 \bar "|"
f4 f\breve f4 c f2( e4 f) c2 \bar "|"
c4 c\breve c4 c2 \bar "|"
c4 c\breve c4 f2 f4 f2 \bar "|"

%and in the holy spirit

d4 d\breve d4 a, d2( cis4 d4) a,2 \bar "|"
a,4 a,\breve a,4 a,2 \bar "|"
a,4 a,2 a,4 a,4 d2 d2 \bar "|"
f4 f\breve f4 c f2( e4) f4 c2 \bar "|"

c4 c\breve c4 f2 f4 f4 f2 \bar "|" 
d4 d\breve d4 a,4 d2 d4 cis4 d4 a,2 \bar "|"
a,4 a, a,2  a,4 a, cis cis  d2   c2 ^"," f1 
 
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

