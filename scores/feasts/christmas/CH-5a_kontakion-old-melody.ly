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
 \key f \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative d' {

f4 g g( a) f bes( a) g f f g a c bes bes a( g a bes) g2 \bar "|"
f4 g g( a) f bes( a) g f2 \bar "|"
f4 g a c bes bes a( g a bes) g2 \bar "|"
c2 b4 c2 bes4 bes bes a( bes c d) c bes bes bes a( g a bes) g2 \bar "|"
bes4( a) g4 f f g a c bes bes bes bes a( g a bes) g2 \bar "|"
a4 bes c bes a bes bes( c) c2 f,4 a bes c( d) c bes a4 g bes2 a4 g 
g2^"Molto Ritardando"( g8 f e4 d8 e f2.) \bar "|."



}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {


f4 e e( f) d g( f) e c c e f a g g f( e f g) e2 \bar "|"
f4 e e( f) d g( f) e c2 \bar "|"
f4 e f a g g f( e f g) e2 \bar "|"
a2 gis4 a2 g4 g g f( g a bes) a g g g f( e f g) e2 \bar "|"
g4( f) e4 c c e f a g g g g f( e f g) e2 \bar "|"
f4 g a g f g g( a) a2 f4 f g a( bes) a g f4 e g2 f4 e 
e2( e8 d c4 d8 e f2.) \bar "|."





 } } >>

\new Lyrics \lyricsto soprano { 

On this day the Vir -- gin com -- eth to the cave to give birth to God the Word in -- ef -- fa -- bly, Who was be -- fore all the ag -- es. 
Dance for joy, O earth, on hear -- ing the glad -- some ti -- dings; with the An -- gels and the shep -- herds now glo -- ri -- fy Him Who is will -- ing to be gazed on as a young Child Who be -- fore the ag -- es is God.


}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c { \voiceOne  







} \\

\new Voice = "bass" \relative d {  \voiceTwo



f4 c c( c) a bes( c) c a a c f f c c c( c c c) c2 \bar "|"
f4 c c( a) a bes( c) c a2 \bar "|"
f'4 c c f c c c( c c c) c2 \bar "|"
f2 f4 f2 c4 c c f( e f f) f c c c c( c c c) c2 \bar "|"
c4( c) c4 a a c c f c c c c c( c c c) c2 \bar "|"
f4 c f c c c c( f) f2 f4 f e f( f) f c c4 c c2 c4 c 
c2( c8 d c4 d8 e f2.) \bar "|."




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
title= "Christmas Kontakion, old melody CH-5a"
arranger= "arr. Schudt"

tagline= "12/20/2009"
}

