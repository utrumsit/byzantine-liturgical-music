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
\new Voice = "soprano"  { \voiceOne \cadenzaOn f'4( g') a' a'\breve a'4 g'2 bes'4 bes' a'2 \bar "|" f'4 g' a' a'\breve a'4 g'2 bes'4 bes' a'2 \bar "||"

f'4 g' a'2 bes'4 bes' a' g' f'( e') f'2 g'2 a'4 g' f'( e') d'2 \bar "||"


   f'4 g' a' a'\breve a'4 g'2( bes'2) a'2 \bar "|"

f'4 g' a' a' a' a' g' g' bes'2 a'2 \bar "||"

f'4 g' a'2 bes'4 bes' a' g' f'( e') f'2 g'2 a'4 g' f'( e') d'2 \bar "||" \pageBreak

%Second Antiphon
f'4( g') a' a'\breve a'4 g'2( bes'2) a'2 \bar "|"
f'4 g' a' a'\breve a'4 g' g' bes'2 a'2 \bar "||"
f'4( g') a'2.( bes'4) a'4( g' f') e' f'2 \bar "|"
bes'2 a'2 g'2 a'4( g' f') e' f'2 g'4 g' a'( g' f' e') d'1 \bar "|."
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  d'4( e') f' f'\breve f'4 e'2 g'4 g'4 f'2 
d'4( e') f' f'\breve f'4 e'2 g'4 g'4 f'2
d'4 e' f'2 g'4 g' f' e' d'( cis') d'2 e'2 f'4 e' d'( cis') d'2
     
%Doxology
d'4 e' f' f'\breve f'4 e'2( g'2) f'2
d'4 e' f' f' f' f' e' e' g'2 f' 
d'4 e' f'2 g'4 g' f' e' d'( cis') d'2 e'2 f'4 e' d'( cis') d'2
 %Second Antiphon
d'4( e') f' f'\breve f'4 e'2( g') f'
d'4 e' f' f'\breve f'4 e' e' g'2 f'2
f'4 e' f'2.( g'4) f'4( e' d') cis' d'2 
g'2 f' e' f'4( e' d') cis' d'2 e'4 e' f'( e' d' cis') d'1  } >> \new Lyrics \lyricsto soprano { The heav -- "ens declare" the glo -- ry of God, and the fir -- "mament proclaims" his han -- di -- "" -- work. Through the pray'rs of the The -- o -- to -- kos, O Sav -- ior, save us.  
Glo -- ry to "the Father, and to the Son, and to the Ho" -- ly Spi -- rit, now and ev -- er and for -- ev -- er. A -- men. Through the pray'rs of the The -- o -- to -- kos, O Sav -- ior, save us.

The Lord "will hear you on" the "day of di" -- stress; the "" name "of Jacob's God will" pro -- tect "" "" you. O good Com -- for -- ter, save us who sing to you: Al -- le -- lu -- ia! }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne a4( c') c' c'\breve c'4 c'2 c'4 c'4 c'2 
a4( c') c' c'\breve c'4 c'2 c'4 c'4 c'2
a4 c' c'2 c'4 c'4 c'4 c'4 a4( a4) a2 c'2 c'4 c' a( a) a2 
 
%Doxology
a4 c' c' c'\breve c'4 c'2( c'2) c'
a4 c' c' c' c' c' c' c' c'2 c'2 
a4 c' c'2 c'4 c'4 c'4 c'4 a4( a4) a2 c'2 c'4 c' a( a) a2 

% Second Antiphon
a4( c') c' c'\breve c'4 c'2( c'2) c'2
a4 c' c' c'\breve c'4 c' c' c'2 c'2
a4 c'4 c'2. d'4 c'4( c' a) a a2 
c'2 c' c' c'4( c' a) a a2
c'4 c' c'( c' a a) a1} \\

\new Voice = "bass"  {  \voiceTwo d4( c) f f\breve  f4 c2 e4 e f2
d4( c) f f\breve f4 c2 e4 e f2
d4 c f2 e4 e f c d( a,) d2 c f4 c d( a,) d2
%Doxology
d4 c f f\breve f4 c2 e f
d4 c f f f f c c e2 f
d4 c f2 e4 e f c d( a,) d2 c f4 c d( a,) d2
 
%Second Antiphon
d4( c) f f\breve f4 c2( e) f
d4 c f f\breve f4 c c e2 f2
f4 c f2. bes,4 f4( c d) a, d2 
e2 f2 c2 f4( c d) a, d2
c4 c f( c d a,) d1  }>>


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
title= "First and Second Antiphons, Pentecost. L-3-Pentecost, L-4-Pentecost"
arranger= "Schudt"

tagline= "5/19/2015"
}

