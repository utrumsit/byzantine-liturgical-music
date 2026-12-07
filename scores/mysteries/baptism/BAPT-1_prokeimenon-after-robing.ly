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
 \key d \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn

%amen

d'2 fis'2 e'2 fis'4 g' a'2 g'2 fis'2 \bar "|" fis'2 e'2 fis'2 g'2 g' g'  fis'4( g') a'2 fis'2 a'( g') fis' \bar "|" a'4( g') fis' e' d'( fis') e'2 d'2 \bar "|." \break

\key f \major a'4^\markup { \bold {Tone 3 Prokiemenon} Verse: The Lord is the stronghold of my life, before whom should I shrink? } a'\breve a'4 g' a'2 g'2 \bar "|" \break a'4( g') f'2 g'4( a'4) g'2( a'4 bes'2) \bar "|" c''4( bes'4) a'2 g'4( fis' g' a') e'1 \bar "|."



%Second Antiphon

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo 


 } >>

\new Lyrics \lyricsto soprano { O most mer -- ci -- ful Christ our God, You clothe your -- self with light as with a gar -- ment. give me a robe of light.

The "Lord is my enlightenment" and my Sa -- vior, whom shall I fear? Whom shall I fear? }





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
title= "After Robing the Baptised, Prokiemenon"
arranger= "Tone 8"

tagline= "1/30/2008"
}

