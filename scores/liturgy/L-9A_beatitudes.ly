\version "2.24.0"
\include "english.ly"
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
\new Voice = "soprano"  { \voiceOne \cadenzaOn 
%Beatitudes

fs'4 a'2 a'4 b'4 c''4 b'2 \bar "|"

b'4 b'4 a'4 a'4 b'4 a'2.( g'4) fs'2 \bar "||"
a'2 a'4 a' a' b' c'' b'2 b'2 \bar "|"
b'4 a'4 a'\breve a'4 b' a'2.( g'4) fs'2 \bar "||"
a'2 a'4 a' b' c'' b'2 \bar "|" b'4 a' a' b' a'2. g'4 fs'2 \bar "||"
%Meek
a'2 a'4 b' c'' b'2 \bar "|" b'4 a' a' b' a'2 a'4 g'4 fs'2 \bar "||"
%Righteuosness
a'2 a'4 a' a'\breve a'4 b'4 c'' b'2 b'4 b'2 \bar "|"
b'4 a'4 a' b' a'2. g'4 fs'2 \bar "||"
a'2 a'4 b' c'' b'2 b'4 b'2 \bar "|" b'4 a' a' a' b' a'2.( g'4) fs'2 \bar "||"
%heart
a'2 a'4 a' a' b' c'' b'2 \bar "|" b'4 a' b' a'2.( g'4) fs'2 \bar "||"
a'2 a'4 b' c'' b'2 b'4 b'2 \bar "|" b'4 a' a' a' b' a'2 a'4 g' fs'2 \bar "||"
%persecuted
a'2 a'4 a'\breve a'4 b' c'' b'2 b'4 b'2 \bar "|" b'4 a' a'\breve a'4 b'4 a'2.( g'4) fs'2 \bar "||"
%insult
a'2 a'4 a' a' a' a' a' a' b' c'' b'2 b'4 b'4 b'2 \bar "|" b'4 a' a' a'\breve a'4 b' a'2. g'4 fs'2 \bar "||"
fs'4 a'2 b'4 c'' b'2 \bar "|" b'4 a' a'\breve a'4 b' a'2.( g'4) fs'1 \bar ".|-|"




 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  
 d'4 fs'2 fs'4 g'4 a'4 g'2 \bar "|"

g'4 g'4 fs'4 fs'4 g'4 fs'2.( e'4) d'2 \bar "||"
fs'2 fs'4 fs' fs' g' a' g'2 g'2 \bar "|" g'4 fs'4 fs'\breve fs'4 g' fs'2.( e'4) d'2 \bar "||"
fs'2 fs'4 fs' g' a' g'2 \bar "|" g'4 fs' fs' g' fs'2. e'4 d'2 \bar "||"
%Meek
fs'2 fs'4 g' a' g'2 \bar "|" g'4 fs' fs' g' fs'2 fs'4 e'4 d'2 \bar "||"
%Righteuosness
fs'2 fs'4 fs' fs'\breve fs'4 g'4 a' g'2 g'4 g'2 \bar "|"
g'4 fs'4 fs' g' fs'2. e'4 d'2 \bar "||"
fs'2 fs'4 g' a' g'2 g'4 g'2 \bar "|" g'4 fs' fs' fs' g' fs'2.( e'4) d'2 \bar "||"
%heart
fs'2 fs'4 fs' fs' g' a' g'2 \bar "|" g'4 fs' g' fs'2.( e'4) d'2 \bar "||"
fs'2 fs'4 g' a' g'2 g'4 g'2 \bar "|" g'4 fs' fs' fs' g' fs'2 fs'4 e' d'2 \bar "||"
%persecuted
fs'2 fs'4 fs'\breve fs'4 g' a' g'2 g'4 g'2 \bar "|" g'4 fs' fs'\breve fs'4 g'4 fs'2.( e'4) d'2 \bar "||"
%insult
fs'2 fs'4 fs' fs' fs' fs' fs' fs' g' a' g'2 g'4 g'4 g'2 \bar "|" g'4 fs' fs' fs'\breve fs'4 g' fs'2. e'4 d'2 \bar "||"
d'4 fs'2 g'4 a' g'2 \bar "|" g'4 fs' fs'\breve fs'4 g' fs'2.( e'4) d'1 \bar ".|-|"
 

 } >>

\new Lyrics \lyricsto soprano { Re -- mem -- ber us, O Lord, when you come in your king -- dom.
Bless -- ed are the poor in spi -- rit, for theirs "is the king" -- dom of hea -- ven. Bless -- ed are they who mourn, for they will be com -- for -- ted. Bless -- ed are the meek, for they will in -- he -- rit the land. Bless -- ed are "they who hunger" and thirst for righ -- teous -- ness, for they will be sa -- tis -- fied. Bless -- ed are the mer -- ci -- ful, for they will be shown mer -- cy. Bless -- ed are the pure of heart, for they will see God. Bless -- ed are the peace -- mak -- ers, for they will be called chil -- dren of God. Bless -- ed "are they who are persecuted for" the sake of right -- eous -- ness, for theirs "is the king" -- dom of hea -- ven. Bless -- ed are you when they in -- sult you and per -- se -- cute you and ut -- ter "every kind of evil against you false" -- ly be -- cause of me. Re -- joice and be glad for your "reward will be" great in hea -- ven. 
 }


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" { \voiceOne
a4 d'2 d'4 d'4 d'4 d'2
d'4^"Similarly for the rest" d'4 d'4  d'4 d'4 d'2.( cs'4) a2 


d'2 d'4 d' d' d' d' d'2 d'2 \bar "|"
d'4 d'4 d'\breve d'4 d' d'2.( cs'4) a2 \bar "||"
d'2 d'4 d' d' d' d'2 \bar "|" d'4 d' d' d' d'2. cs'4 a2 \bar "||"
%Meek
d'2 d'4 d' d' d'2 \bar "|" d'4 d' d' d' d'2 d'4 cs'4 a2 \bar "||"
%Righteuosness
d'2 d'4 d' d'\breve d'4 d'4 d' d'2 d'4 d'2 \bar "|"
d'4 d'4 d' d' d'2. cs'4 a2 \bar "||"
d'2 d'4 d' d' d'2 d'4 d'2 \bar "|" d'4 d' d' d' d' d'2.( cs'4) a2 \bar "||"
%heart
d'2 d'4 d' d' d' d' d'2 \bar "|" d'4 d' d' d'2.( cs'4) a2 \bar "||"
d'2 d'4 d' d' d'2 d'4 d'2 \bar "|" d'4 d' d' d' d' d'2 d'4 cs' a2 \bar "||"
%persecuted
d'2 d'4 d'\breve d'4 d' d' d'2 d'4 d'2 \bar "|" d'4 d' d'\breve d'4 d'4 d'2.( cs'4) a2 \bar "||"
%insult
d'2 d'4 d' d' d' d' d' d' d' d' d'2 d'4 d'4 d'2 \bar "|" d'4 d' d' d'\breve d'4 d' d'2. cs'4 a2 \bar "||"
a4 d'2 d'4 d' d'2 \bar "|" d'4 d' d'\breve d'4 d' d'2.( cs'4) a1 \bar ".|-|"



 } \\

\new Voice = "bass"  {  \voiceTwo
 
d4 d2 d4 d4 d4 <<g,2 g>> \bar "|"

<<g4 g,4>> <<g4 g,4>> d4 d4 g4 d2.( a,4) d2 \bar "||"

d2 d4 d d d d g2 g2 \bar "|" g4 d4 d\breve d4 g d2.( a,4) d2 \bar "||"
d2 d4 d d d g2 \bar "|" g4 d d g d2. a,4 d2 \bar "||"
%Meek
d2 d4 d d g2 \bar "|" g4 d d g d2 d4 a,4 d2 \bar "||"
%Righteuosness
d2 d4 d d\breve d4 d4 d g2 g4 g2 \bar "|"
g4 d4 d g d2. a,4 d2 \bar "||"
d2 d4 d d g2 g4 g2 \bar "|" g4 d d d g d2.( a,4) d2 \bar "||"
%heart
d2 d4 d d d d g2 \bar "|" g4 d d d2.( a,4) d2 \bar "||"
d2 d4 d d g2 g4 g2 \bar "|" g4 d d d g d2 d4 a, d2 \bar "||"
%persecuted
d2 d4 d\breve d4 d d g2 g4 g2 \bar "|" g4 d d\breve d4 g4 d2.( a,4) d2 \bar "||"
%insult
d2 d4 d d d d d d d d g2 g4 g4 g2 \bar "|" g4 d d d\breve d4 g d2. a,4 d2 \bar "||"
d4 d2 d4 d g2 \bar "|" g4 d d\breve d4 g d2.( a,4) d1 \bar ".|-|"
 
 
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
title= "Beatitudes L-9A"
arranger= "Schudt"

tagline= "1/9/08"
}

