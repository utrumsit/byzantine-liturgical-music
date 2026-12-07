\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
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

d4( e) fis fis8 fis fis2 fis2 e4( fis) d2. \bar "|"
fis4 fis fis g2 a g4 fis e1 \bar "|"
g4 a b b a2. g4 fis1 \bar "|"
a4 a fis2 fis a2 g4( fis) e1 \bar "|"
d2. e4 fis fis fis fis fis fis fis g a a g fis e1 \bar "|"
g4( a) b2( a2.) g4 fis2. \bar "|"
e4 g2. g4 g g8 g g4 g fis( g) a2. fis4 e2.( d4 cis1) \bar "|."





}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


d4( e) fis fis8 fis fis2 fis2 e4( fis) d2. \bar "|"
d4 d d e2 fis e4 d cis1 \bar "|"
e4 fis g g fis2. e4 d1 \bar "|"
fis4 fis d2 d fis2 e4( d) cis1 \bar "|"
d2. cis4 d d d d d d d e fis fis e d cis1 \bar "|"
e4( fis) g2( fis2.) e4 d2. \bar "|"
b4 e2. e4 e e8 e e4 e d( e) fis2. d4 cis2.( d4 cis1) \bar "|."




 } } >>

\new Lyrics \lyricsto soprano { 

I go to the Lord God my judge, to stand be -- fore His judg -- ment seat and to an -- swer for my deeds. I im -- plore you pray for me that the Sa -- vior may be mer -- ci -- ful to me on judg -- ment day. Be -- hold we part! In -- deed all hu -- man en -- dea -- vor is va -- ni -- ty.




}

\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c { \voiceOne  


d4( e) fis fis8 fis fis2 fis2 e4( fis) d2. \bar "|"
a'4 a a a2 a a4 a a1 \bar "|"
b4 a b b a2. g4 fis1 \bar "|"
a4 a a2 a a2 a4( a) a1 \bar "|"
d2. a4 a a a a a a a a a a a a a1 \bar "|"
b4( a) b2( a2.) g4 fis2. \bar "|"
e4 b'2. b4 b b8 b b4 b fis( g) a2. a4 a2.( a4 a1) \bar "|."





} \\

\new Voice = "bass" \relative d {  \voiceTwo


d4( e) fis fis8 fis fis2 fis2 e4( fis) d2. \bar "|"
d4 d d a2 d cis4 d a1 \bar "|"
e'4 d g, g a2. a4 b1 \bar "|"
d4 d a2 a d2 cis4( d) a1 \bar "|"
d2. a4 d d d d d d d a d d cis d a1 \bar "|"
e'4( d) g,2( a2.) a4 b2. \bar "|"
b4 e2. e4 e e8 e e4 e b( g) d'2. d4 a2.( d4 a1) \bar "|."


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
title= "Hymn of Farewell #3, F-2c"
arranger= "arr. Schudt"

tagline= "2/9/2011"
}

