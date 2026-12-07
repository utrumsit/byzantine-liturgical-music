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


d4 e4 fis2. e4 d1 \bar "|"
fis2 e4 fis4 fis g a2 g4 fis4 e1 g4 a b2( a2.) g4 fis1 \bar "|"
a4 fis fis fis fis g a a g fis e1 \bar "|"
g4( a) b b a( g) fis2. \bar "|"
fis4 a2. fis4 fis fis8 g a2 g4 fis4 e1 \bar "|"
g4 g g a b b a g fis2. \bar "|"
fis4 a2( g2.) fis4 e2. \bar "|"
e4 g2. g4 g g8 g g4 g fis( g) a2. fis4 e2.( d4 cis1) \bar "|."
%New melody



}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


d4 e4 fis2. e4 d1 \bar "|"
d2 cis4 d4 d e fis2 e4 d4 cis1 e4 fis g2( fis2.) e4 d1 \bar "|"
fis4 d d d d e fis fis e d cis1 \bar "|"
e4( fis) g g fis( e) d2. \bar "|"
d4 fis2. d4 d d8 e fis2 e4 d4 cis1 \bar "|"
e4 e e fis g g fis e d2. \bar "|"
d4 fis2( e2.) d4 cis2. \bar "|"
b4 e2. e4 e e8 e e4 e d( e) fis2. d4 cis2.( d4 cis1)





 } } >>

\new Lyrics \lyricsto soprano { 

Tell us now bro -- ther where do you go from us si -- lent -- ly and with -- out a word? Look back and con -- sole your wee -- ping re -- la -- tives, and com -- fort your friends. Be -- hold the grief and the tears shed for you. Where now are your re -- la -- tives and friends? Be -- hold we part! In -- deed all hu -- man en -- dea -- vor is va -- ni -- ty.



}

\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c { \voiceOne  



d4 e4 fis2. e4 d1 \bar "|"
a'2 a4 a4 a a a2 a4 a4 a1 b4 a b2( a2.) g4 fis1 \bar "|"
a4 a a a a a a a a a a1 \bar "|"
b4( a) b b a( g) fis2. \bar "|"
a4 a2. a4 a a8 a a2 a4 a4 a1 \bar "|"
b4 b b a b b a g fis2. \bar "|"
a4 a2( a2.) a4 a2. \bar "|"
g4 b2. b4 b b8 b b4 b fis( g) a2. a4 a2.( a4 a1) \bar "|."





} \\

\new Voice = "bass" \relative d {  \voiceTwo


d4 e4 fis2. e4 d1 \bar "|"
d2 a4 d4 d a d2 cis4 d4 a1 e'4 d g,2( a2.) a4 b1 \bar "|"
d4 a d d d a d d cis d a1 \bar "|"
e'4( d) g, g a( a) b2. \bar "|"
a4 d2. d4 d d8 a d2 cis4 d4 a1 \bar "|"
e'4 e e d g, g a a b2. \bar "|"
d4 d2( cis2.) d4 a2. \bar "|"
b4 e2. e4 e e8 e e4 e b( g) d'2. d4 a2.( d4 a1)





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
title= "Hymn of Farewell #2, F-2b"
arranger= "arr. Schudt"

tagline= "2/9/2011"
}

