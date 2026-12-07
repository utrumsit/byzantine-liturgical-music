\version "2.24.0"
\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

\paper {

  left-margin = .5\in   
     #(set-paper-size "letter")
}

\score {




\new ChoirStaff
<< 

\time 2/4

\new Staff = "sa" <<
\clef treble
\key g \major  
\new Voice = "soprano" {\voiceOne  \new Voice = "verse"  \repeat volta 2 { g'2^"Majestically" fs'4 e'4 d'2 b'2 a'4 c''4 b'2} 



\repeat volta 2 { g'4 a'8( b'8) c''2 b'4 a'4 b'2

b'4 d''4 a'4.( g'8) fs'4 e'4 d'2

 b'4 b' a' a' g'2 } } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  \repeat volta 2 { g'2 fs'4 e'4 d'2 g'2 fs'4 a'4 g'2}

 \repeat volta 2 { d'4 fs'8 g'8 a'2 g'4 fs'4 g'2

g'4 g'4 e'2 d'4 cs'4 d'2

g'4 g' fs' fs' d'2 }  } >>

\new Lyrics \lyricsto alto { \set stanza = "1. " BOH pred -- vič -- nyj na ro -- dil -- sja. 
 Pri -- šol ___ dne so ne -- bes, a -- by spas __ L'ud svoj ves, i u -- t'i -- šil -- sja. }

\new Lyrics \lyricsto alto  { \set stanza = "2. " V¯Vi -- fle -- je -- mi na ro -- dil -- sja. Me -- ssi ___ -- ja Chri -- stos naš, i Pan naš __ d'la vsich nas, nam na -- ro -- dil -- sja.   }

\new Lyrics \lyricsto alto  { \set stanza = "3. " E -- ter -- nal God, thru gates of birth, She -- pherds a -- dore, an -- gel's sing; Star shines "   on    the" "new-" born King. Je -- sus Christ is born. }

\new Lyrics \lyricsto verse  { From hea -- ven's throne, came down to earth. } 




\new Lyrics \lyricsto alto { \set stanza = "4. " Beth -- le -- hem's Child, born in a cave; De -- stined to make sa -- cri -- fice; On -- ly "   God    could" pay such price, for the fall of man. }
\new Lyrics \lyricsto verse { Me -- ssi ___ -- ah, sent here to save }




\new Staff = "tenor" <<
\clef "G_8" 
\key g \major
 \new Voice = "tenor"  {  \repeat volta 2 { g2 fs4 e4 d2 d'2 d'4 d' d'2 } 

\repeat volta 2 { b4 d'4 d'2 d'4 d' d'2 d'4 b4 e'2 a4 g4 fs2 
d'4 d' d' c' b2 }}\\ >>

\new Staff = "bass" 

<<
\clef bass \key g \major \new Voice = "bassfirst"  {  \voiceThree \repeat volta 2 { g2 fs4 e4 d2 g2 d4 fs4 g2  }

\repeat volta 2 { g4 g fs2 g4 d4 g2 g4 g c4. cs8 d4 a,4 d2

g4 g4 d4 d4 g2} }

\new Voice = "basssecond" {  \voiceFour \repeat volta 2 { g2 fs4 e4 d2 g,4( b,4) d4 d4 g,2 }

\repeat volta 2 {g4 g4 d2 g4 d4 g,2 g,4 g,4 c4.( cs8) d4 a,4 d8( c8 b,8 a,8) 

g,4 b,4 d4 d,4 g,2 }}  >>


>>

%This works, putting four voices on two staves. If I can get lyrics to work, this will be fine.
 \layout {
         \context {
           \Staff
         %  \remove "Time_signature_engraver"
         %  \remove "Bar_engraver"
         %  \override Stem.transparent = ##t
         }
         \context {
           \Voice
         %  \override Stem.length = #0
         }
         \context {
           \Score
        %   forbidBreakBetweenBarLines = ##f
         }

       }






\midi {

 }

}






\header {
title= "Boh Predvičnyj"
arranger= "CH-8"
}

\midi {

 }

%}