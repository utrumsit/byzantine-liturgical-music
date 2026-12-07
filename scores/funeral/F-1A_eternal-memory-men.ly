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
 \key aes \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative d' {

f2 f4 g aes4. aes8 g2 \bar "|" aes2 aes4 bes c4. c8 bes2 \bar "|"
aes4 aes bes c2 c4 c bes c bes( aes g) aes f2

 \bar "|."

}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' {

f2 f4 e f4. f8 e2 
f2 f4 g aes4. aes8 g2 
f4 f g aes2 aes4 aes g4 aes g4( f e) f4 c2




 } }







 >>

\new Lyrics \lyricsto soprano { 

E -- ter -- nal me -- mo -- ry, E -- ter -- nal me -- mo -- ry, ble -- ssed re -- pose and E -- ter -- nal me -- mo -- ry. 


}

\new Staff = "tb" <<
\clef bass 
\key aes \major

\new Voice = "tenor" \relative c' { \voiceOne  


} \\

\new Voice = "bass" \relative d {  \voiceTwo



f2 f4 c f4. f8 c2
f2 f4 c f4. f8 c2
f4 f c f2 f4 f c f c4( c4) c4( c4) f,2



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
\tempo 4 = 80
}

}
\header {
title= "Eternal Memory for men. F-1A"
arranger= "arr. Schudt"

tagline= "10/8/2008"
}

