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

%amen

f'2( g'2) f'2  \bar "|." \break

%Lord have mercy 1

c'4( d' e') f' g'2 f'2 \bar "||" \break

%Lord Have Mercy 2
g'4( a' bes') a' g'2 f'2 \bar "||" \break

%Lord have mercy 3
f'4 f' f' f' g' g' g' g' \bar "|" a'( bes' c''2) a' bes'4( a' g'2) f'2 \bar "||" \break

%Lord have mercy 4
f'2 f'4( c') f'( g') a'2 \bar "|" a'2 a'4( g') a'( bes') c''2 \bar "|" c''4( d'' c'') bes' a'2( g'2) f'2 \bar "||" \break

%Grant this O lord 1, 2
f'2 g'4 e'4 f'2 \bar "||" a'2 g'4 e' f'2 \bar "||" \break

%To you, O Lord

f'4 a'2 g' f' \bar "||" 



%Second Antiphon

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo 
%amen

f'2( e'2) c'2  \bar "|." \break

%Lord have mercy 1

c'4( d' e') f' e'2 c'2 \bar "||" \break

%Lord Have Mercy 2
e'4( f' g') f' e'2 c'2 \bar "||" \break

%Lord have mercy 3
f'4 f' f' f' e' e' e' e' \bar "|" f'( g' a'2) f' g'4( f' e'2) f'2 \bar "||" \break

%Lord have mercy 4
f'2 f'4( c') f'( e') f'2 \bar "|" f'2 f'4( e') f'( g') a'2 \bar "|" a'4( bes' a') g' f'2( e'2) f'2 \bar "||" \break

%Grant this O lord 1, 2
f'2 e'4 c'4 c'2 \bar "||" f'2 e'4 c' c'2 \bar "||" \break

%To you, O Lord

f'4 f'2 e' c' \bar "||" 


 } >>

\new Lyrics \lyricsto soprano { A -- men. Lord, have mer -- cy. Lord, have mer -- cy. Lord have mer -- cy, Lord have mer -- cy, Lord have mer -- cy.  Lord have mer -- cy, Lord have mer -- cy, Lord have mer -- cy. Grant this, O Lord. Grant this, O Lord. To you, O Lord.
 }


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne
%amen

a2( bes2) a2  \bar "|." \break

%Lord have mercy 1

c4( d e) f bes2 a2 \bar "||" \break

%Lord Have Mercy 2
c'2. c'4 bes2 a2 \bar "||" \break

%Lord have mercy 3
f4 f f f g g g g \bar "|" c'( c' c'2) c' d'4( c' c'2) f2 \bar "||" \break

%Lord have mercy 4
f2 f4( c) f( g) c'2 \bar "|" c'2 c'4( c') c'( c') c'2 \bar "|" c'4( d' c') d' c'2( c'2) f2 \bar "||" \break

%Grant this O lord 1, 2
a2 bes4 g4 a2 \bar "||" c'2 bes4 bes a2 \bar "||" \break

%To you, O Lord

a4 c'2 bes a \bar "||" 


} \\

\new Voice = "bass"  {  \voiceTwo 

%amen

f2( c2) <f f,>2 \bar "|." \break

%Lord have mercy 1

c4( d e) f c2 <f f,>2 \bar "||" \break

%Lord Have Mercy 2
c2.  f4 c2 <f f,>2 \bar "||" \break

%Lord have mercy 3
f4 f f f c c c c \bar "|" a,( c f2) c d4( c e2) <f f,>2 \bar "||" \break

%Lord have mercy 4
f2 f4( c) a,( c) f2 \bar "|" f2 f4( c) a,( c) f2 \bar "|" f4( d c) d f2( c2) <f f,>2 \bar "||" \break

%Grant this O lord 1, 2
f2 c4 c4 <f f,>2 \bar "||" f2 c4 c <f f,>2 \bar "||" \break

%To you, O Lord

f4 f2 c <f f,> \bar "||" 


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
title= "Various Lord Have Mercies and Grant Thises, L-1A"
arranger= "Schudt"

tagline= "11/7/2007"
}

