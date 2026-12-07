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
 \key d \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative d' {


d2 e4 e e fis2. e4 d1 \bar "|"
fis4 fis fis fis fis fis fis fis g a2( g4 fis) e1 \bar "|"
g2 g4 a b b b a g fis1 \bar "|"
a4 fis a a8 a8 g4 fis e1 \bar "|"
g4 g g a b b8 b a2. g4 fis2 \bar "|"
a4 fis a4 a g( fis) e1 \bar "|"
d4 e fis2. e4 fis fis fis e d2. \bar "|"
fis4 a2( g2.) fis4 e1 \bar "|"
e4 fis g g8 g g1 fis4( g4) a2. fis4 e2.( d4 cis1) \bar "|."


}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


d2 e4 e e fis2. e4 d1 \bar "|"
d4 d d d d d d d e fis2( e4 d) cis1 \bar "|"
e2 e4 fis g g g fis e d1 \bar "|"
fis4 d fis fis8 fis8 e4 d cis1 \bar "|"
e4 e e fis g g8 g fis2. e4 d2 \bar "|"
fis4 d fis4 fis e( d) cis1 \bar "|"
d4 e fis2. e4 fis fis fis e d2. \bar "|"
d4 fis2( e2.) d4 cis1 \bar "|"
b4 d e e8 e e1 d4( e) fis2. d4 cis2.( d4 cis1) \bar "|."





 } } >>

\new Lyrics \lyricsto soprano { 

Come, let us give thanks to God and bid a last fare -- well to the de -- part -- ed; for he/she is leav -- ing his/her re -- la -- tives, and is hast -- en -- ing to the grave, no long -- er con -- cerned a -- bout vanr -- i -- ties and his/her hu -- man pa -- ssions where now are his/her re -- la -- tives and friends? Be -- hold we part! Let us pray to the Lord for his/her re pose.


}

\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c { \voiceOne  

d2 e4 e e fis2. e4 d1 \bar "|"
a'4 a a a a a a a a a2( a4 a) a1 \bar "|"
b2 b4 a b b b a g fis1 \bar "|"
a4 a a a8 a8 a4 a a1 \bar "|"
b4 b b a b b8 b a2. g4 fis2 \bar "|"
a4 a a4 a a( a) a1 \bar "|"
d,4 e fis2. e4 fis fis fis e d2. \bar "|"
a'4 a2( a2.) a4 a1 \bar "|"
g4 b b b8 b b1 fis4( g) a2. a4 a2.( a4 a1) \bar "|."






} \\

\new Voice = "bass" \relative d {  \voiceTwo


d2 e4 e e fis2. e4 d1 \bar "|"
d4 d d d d d d d a d2( cis4 d) a1 \bar "|"
e'2 e4 d g, g g a a b1 \bar "|"
d4 a d d8 d8 cis4 d a1 \bar "|"
e'4 e e d g, g8 g a2. a4 b2 \bar "|"
d4 a d4 d cis( d) a1 \bar "|"
d4 e fis2. e4 fis fis fis e d2. \bar "|"
d4 d2( cis2.) d4 a1 \bar "|"
b4 d e e8 e e1 b4( g) d'2. d4 a2.( d4 a1) \bar "|."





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
title= "Hymn of Farewell #1, F-2"
arranger= "arr. Schudt"

tagline= "9/25/2008"
}

