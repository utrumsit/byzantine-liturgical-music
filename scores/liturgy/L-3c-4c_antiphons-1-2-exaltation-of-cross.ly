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
\new Voice = "soprano"  { \voiceOne \cadenzaOn f'4( g') a' a' a' a' a'2 \bar "|" a'4 a' a' a' g'2 bes'2 a'2 \bar "|" f'4 g' a' a'\breve a'4 g'2( bes'2)  a'2 \bar "||"

f'4 g' a'2 bes'4 bes' a' g' f'( e') f'2 g'2 a'4 g' f'( e') d'2 \bar "||"


   f'4 g' a' a'\breve a'4 g'2( bes'2) a'2 \bar "|"

f'4 g' a' a' a' a' g' g' bes'2 a'2 \bar "||"

f'4 g' a'2 bes'4 bes' a' g' f'( e') f'2 g'2 a'4 g' f'( e') d'2 \bar "||" \pageBreak

%Second Antiphon
f'4 g' a' a'\breve a'4 g'2( bes'2) a'2 \bar "|"
f'4 f' g' a' a'\breve a'4 g'2( bes'2) a'2 \bar "||"
a'2 a'4( g' f') e' f'2 a'4 a' a' g'2 bes'2 a'2 \bar "|"
bes'2 a'2 g'2 a'4( g' f') e' f'2 g'4 g' a'( g' f' e') d'1 \bar "|."
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  d'4( e') f' f' f' f' f'2   f'4 f' f' f' e'2 g'2 f'2 
d'4 e' f' f'\breve f'4 e'2( g'2)  f'2
d'4 e' f'2 g'4 g' f' e' d'( cis') d'2 e'2 f'4 e' d'( cis') d'2
     
%Doxology
d'4 e' f' f'\breve f'4 e'2( g'2) f'2
d'4 e' f' f' f' f' e' e' g'2 f' 
d'4 e' f'2 g'4 g' f' e' d'( cis') d'2 e'2 f'4 e' d'( cis') d'2
 %Second Antiphon
d'4 e' f' f'\breve f'4 e'2( g') f'
d'4 d' e' f' f'\breve f'4 e'2(  g'2) f'2
f'2 f'4( e' d') cis' d'2 f'4 f' f' e'2 g' f'
g'2 f' e' f'4( e' d') cis' d'2 e'4 e' f'( e' d' cis') d'1  } >>

\new Lyrics \lyricsto soprano { My God, my God, hear me; why have you for -- sa -- ken me? Far from my "salvation are the words of my" trans -- gres -- sions. 
 Through the pray'rs of the The -- o -- to -- kos, O Sav -- ior, save us.

Glo -- ry to "the Father, and to the Son, and to the Ho" -- ly Spi -- rit, now and ev -- er and for -- ev -- er. A -- men. Through the pray'rs of the The -- o -- to -- kos, O Sav -- ior, save us.

Why, O God, "have you cast us off" for -- ev -- er? Why does your an -- "ger smoulder against the sheep of" your pas -- ture? O Son of God, cru -- ci -- fied in the flesh, save us who sing to you: Al -- le -- lu -- ia! }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne a4( c') c' c' c' c' c'2  c'4 c'4 c'4 c'4 c'2 c'2 c'2 
a4 c' c' c'\breve c'4 c'2( c'2) c'2
a4 c' c'2 c'4 c'4 c'4 c'4 a4( a4) a2 c'2 c'4 c' a( a) a2 
 
%Doxology
a4 c' c' c'\breve c'4 c'2( c'2) c'
a4 c' c' c' c' c' c' c' c'2 c'2 
a4 c' c'2 c'4 c'4 c'4 c'4 a4( a4) a2 c'2 c'4 c' a( a) a2 

% Second Antiphon
a4 c' c' c'\breve c'4 c'2( c'2) c'2
a4 a c' c' c'\breve c'4 c'2( c'2) c'2
c'2 c'4( c' a) a a2 c'4 c'4 c'4  c'2 c'2 c'2 
c'2 c' c' c'4( c' a) a a2
c'4 c' c'( c' a a) a1} \\

\new Voice = "bass"  {  \voiceTwo d4( c) f f f f f2  f4 f f f c2 e2 f2
d4 c f f\breve f4 c2( e2) f2
d4 c f2 e4 e f c d( a,) d2 c f4 c d( a,) d2
%Doxology
d4 c f f\breve f4 c2( e) f
d4 c f f f f c c e2 f
d4 c f2 e4 e f c d( a,) d2 c f4 c d( a,) d2
 
%Second Antiphon
d4 c f f\breve f4 c2( e) f
d4 d4 c f f\breve f4 c2( e2) f2
f2 f4( c d) a, d2 f4 f f c2 e f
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
title= "1st, 2nd Antiphons, Exaltation of Cross. L-3c, L-4c"
arranger= "Schudt"

tagline= "8/6/2008"
}

