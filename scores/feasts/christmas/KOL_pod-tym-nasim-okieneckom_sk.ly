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
\new Voice = "soprano"  { \voiceOne

f'4. a'8 c''8 a'4.   g'4. bes'8 d''8 d''4.   c''8 c''4. bes'8 e'4. f'2. r4
f'4. a'8 c''8 a'4.   g'4. bes'8 d''8 d''4.   c''8 c''4. bes'8 e'4. f'2. r4

\repeat volta 2 {f''8 f''4. e''8 e''4.  d''4. e''8 f''8 d''4.   bes'4. g'8 d''8 d''4.  
c''4. c''8 d''8 c''4.  f'4. a'8 c''8 a'4.  g'4. bes'8 d''8 d''4. 
 c''8 c''4. bes'8 e'4. f'2. r4
}




 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo 


f'4. f'8 a'8 f'4.   e'4. g'8 bes'8 bes'4.   a'8 a'4. g'8 e'4. f'2. r4
f'4. f'8 a'8 f'4.   e'4. g'8 bes'8 bes'4.   a'8 a'4. g'8 e'4. f'2. r4


d''8 d''4. c''8 c''4.  bes'4. c''8 d''8 bes'4.   g'4. e'8 bes'8 bes'4.  
a'4. a'8 bes'8 a'4.  f'4. f'8 a'8 f'4.  e'4. g'8 bes'8 bes'4. 
 a'8 a'4. g'8 e'4. f'2. r4



 } >>

\new Lyrics \lyricsto soprano { \set stanza = "1." Pod tým na -- ším o -- kie -- neč -- kom bý -- va veľ -- ký mráz,

   av tej na -- šej stu -- die -- neč -- ke ne -- ni vo -- dy zas.

   Vez -- mem si ja se -- ke -- reč -- ku, pre -- rú -- bem tu stu -- die -- neč -- ku,

   av tej na -- šej stu -- die -- neč -- ke bu -- de vo -- dy zas!

}
\new Lyrics \lyricsto soprano {\set stanza = "2."  Pod tým na -- ším o -- kie -- neč -- kom "z bie" -- lej ru -- že kvet,

   po -- vedz -- že mi, mo -- ja mi -- lá, čo ťa mr -- zí svet?

    a mňa svet ten nič ne -- mr -- zí, len ma mo -- ja hláv -- ka bo -- lí,

   len ma mo -- ja hláv -- ka bo -- lí, pla -- ka -- la by hneď. }

\new Lyrics \lyricsto soprano {
\set stanza = "3." Pod tým na -- ším o -- kie -- neč -- kom bie -- la ľa -- li -- a,

   po -- vedz -- že mi, mo -- ja mi -- lá, kto "k vám" cho -- die -- va?

   Ku nám ve -- ru nik ne -- cho -- dí, le -- bo sa mňa kaž -- dý bo -- jí,

   le -- bo sa mňa kaž -- dý bo -- jí, že som chu -- dob -- ná.
 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne

f4. f8 c'8 c'4.   g4. g8 d'8 d'4.   c'8 c'4. g8 g4. f2. r4
f4. f8 c'8 c'4.   g4. g8 d'8 d'4.   c'8 c'4. g8 g4. f2. r4


bes8 bes4. c'8 c'4.  d'4. c'8 bes8 g4.   g4. g8 g8 g4.  
f4. f8 f8 f4. f4. f8 c'8 c'4.   g4. g8 d'8 d'4.   c'8 c'4. g8 g4. f2. r4

 


} \\

\new Voice = "bass"  {  \voiceTwo 

f4. f8 f8 f4.   c4. c8 g8 g4.   f8 f4. c8 c4. f2. r4
f4. f8 f8 f4.   c4. c8 g8 g4.   f8 f4. c8 c4. f2. r4


bes8 bes4. a8 a4.  g4. g8 d8 d4.   bes,4. bes,8 d8 d4.  
c4. c8 bes,8 c4. f4. f8 f8 f4.   c4. c8 g8 g4.   f8 f4. c8 c4. f2. r4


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
title= " Pod tým naším okienečkom F-1"
arranger= "Traditional, arranged by K. Schudt"

tagline= "11/9/2007"
}

