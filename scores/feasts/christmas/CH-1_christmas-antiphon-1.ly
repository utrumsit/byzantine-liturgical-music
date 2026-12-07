\version "2.24.0"
\include "english.ly"
\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
%\paper {
%  #(set-paper-size "letter")
%  left-margin = 1\in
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
\divisioMinima \break  a'4 g'4 a'2 bf'4 a'4 g'4 f'4 e'4 f'2
\divisioMinima g'2 a'4( g'4) f'4( e'4) d'1
\finalis } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo d'4 e'4 f'4 f'\breve f'4 e'2 g'2 f'1 
d'4( e'4) f'4 f'4 e'2 g'2 f'1 
f'4 e'4 f'2 g'4 f'4 e'4 d'4 cs'4 d'2  
e'2 f'4 e'4 d'4 cs'4 d'1 
         } >>

\new Lyrics \lyricsto soprano { \set stanza = "1." I will give "thanks to you, O Lord," with my whole heart; I will declare "all your" won -- drous deeds.   through the prayers of the mo -- ther of God O Saviour save __ us.  Glo -- ry be to the "   Father and to the Son and to the" Ho -- ly -- Spi -- rit, now and e -- ver and for -- e -- ver A -- men,  through the prayers of the mo -- ther of God O Saviour save __ us.  }
\new Lyrics \lyricsto soprano { \set stanza = "2." In the company "and assemb" -- ly of the Just, "   great" ___ are "the works" of the Lord. }
\new Lyrics \lyricsto soprano { \set stanza = "3." Ma -- je -- stic "and glori" -- ous are His works, His ju -- stice "stands firm" for -- e -- ver. }
\new Lyrics \lyricsto soprano { \set stanza = "4." Glo -- ry be "to the Father and to the Son and to the" Ho -- ly Spi -- rit, now and ev -- "er and forev" -- er A -- men. }


\new Staff = "tb" <<
\clef bass 
 \new Voice = "tenor" { \voiceOne a4( c'4) c'4 \divisioMinima c'\breve c'4 c'2 c'2 c'1
 \divisioMinima a4( c'4) c'4 c'4 c'2 c'2 c'1 
 \divisioMinima  c'4 c'4 c'2 c'4 c'4 a4 a4 a4 a2 
 \divisioMinima c'2 c'4 ~ c'4 a4 ~ a4 a1 
 \finalis } \\

\new Voice = "bass"  {  \voiceTwo d4( c4) f4 f\breve  f4 c2 e2 f1  
 d4( c4) f4 f4 c2 e2 f1  
 f4 c4 f2 e4 f4 c4 d4 a,4 d2 
 c2 f4( c4) d4( a,4) d1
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
title= "Antiphon 1 for Christmas"
arranger= "CH-1"

tagline= "12/21/2006"
}

