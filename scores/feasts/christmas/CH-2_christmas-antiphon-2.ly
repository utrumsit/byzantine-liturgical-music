\version "2.24.0"
\include "english.ly"
\include "gregorian.ly"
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
\clef treble
 \new Voice = "soprano"  { \voiceOne f'4 g'4 a'4  a'\breve a'4 g'2 bf'2 a'1 \break
\divisioMinima   f'4 g'4 a'4 a'4 g'2 bf'2 a'1 
\divisioMinima \break  a'2( g'4) a'4( g'4) f'4(  e'4) f'2 
a'2 g'4 g' bf'2 a'2 
 bf'2 a'4 g'4 a'4( g'4) f'4( e'4) f'2
\divisioMinima g'2 a'4( g'4) f'4( e'4) d'1
\finalis } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo d'4 e'4 f'4 f'\breve f'4 e'2 g'2 f'1 
d'4( e'4) f'4 f'4 e'2 g'2 f'1 
f'2 e'4 f'4 e'4 d'4 cs'4 d'2    f'2 e'4 e' g'2 f'2    g'2 f'4 e'4 f'4 e'4 d'4 cs'4 d'2    e'2 f'4 e'4 d'4 cs'4  
         } >>

\new Lyrics \lyricsto soprano { \set stanza = "1." 

Hap -- py the man who fears the Lord, "    who" ___ takes "delight in all" his com --mands. 

O  Son of God, born of a vir -- gin, save us who sing to you, A -- lle -- lu -- ia. 
 }
\new Lyrics \lyricsto soprano { \set stanza = "2." His po -- sterity "will be" power -- ful on earth; "   the" ___ children "of the upright" are ble -- ssed  }
\new Lyrics \lyricsto soprano { \set stanza = "3." Glo -- ry and "wealth" are in His house; "   His" ___ justice "stands firm" for -- e -- ver.  }
\new Lyrics \lyricsto soprano { \set stanza = "4." Glo -- ry be "to the Father and to the Son and to the" Ho -- ly Spi -- rit, "   now" and ev -- "er and forev" -- er A -- men. }


\new Staff = "tb" <<
\clef bass 
 \new Voice = "tenor" { \voiceOne a4( c'4) c'4 \divisioMinima c'\breve c'4 c'2 c'2 c'1
 \divisioMinima a4( c'4) c'4 c'4 c'2 c'2 c'1 
 \divisioMinima c'2 c'4 c' c' a a a2      
  c'2 c'4 c'4 c'2 c'2 
  c'2 c'4 c'4 c' c' a a a2
  c'2 c'4 c'4 a a a1 
  \finalis
  } \\

\new Voice = "bass"  {  \voiceTwo d4( c4) f4 f\breve  f4 c2 e2 f1  
 d4( c4) f4 f4 c2 e2 f1  
 
 f2 c4 f c d a, d2
 f2 c4 c e2 f2 
 c2 f4 c f c d a, d2 
 c2 f4 c d a, d1
 }>>


>>

%This works, putting four voices on two staves. If I can get lyrics to work, this will be fine.
 \layout {
         \context {
           \Staff
           \remove "Time_signature_engraver"
           \remove "Bar_engraver"
           \override Stem.transparent = ##t
         }
         \context {
           \Voice
           \override Stem.length = #0
         }
         \context {
           \Score
           forbidBreakBetweenBarLines = ##f
         }

       }


\midi {}

}
\header {
title= "Antiphon 2 for Christmas"
arranger= "CH-2"

tagline= "12/23/2006"
}

