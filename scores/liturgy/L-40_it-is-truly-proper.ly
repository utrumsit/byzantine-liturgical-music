\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
\paper{

%annotate-spacing=##t
top-margin = 0
head-separation =  0
 
obsolete-between-system-padding = #0.1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space) 
obsolete-between-system-space = #0.1  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space) 
} 

 


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano" \relative c' { \voiceOne \cadenzaOn

e4 f g g g g f a a a g2 \bar "|"
c4 c d c( bes) a2 \bar "|"
c4 c4 c4 c c c c c c2 c4 c d d c bes a2 \bar "|"
bes4 bes\breve bes4 c4 c bes a g2 \bar "|"
c4 c4 c c c c c c c d d c bes a2 \bar "|"
bes4 bes c c c c c bes2 a4 g2 \bar "|"
g2 g4( a) bes4 c d d c2 d2 c4 bes2 a2 g1 \bar ".|-|"






%amen
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 

e4 f g g g g f f f f e2 \bar "|"
g4 g g g( f) e2 \bar "|"
f4 f4 f f f f e e f2 f4 f4 f f f e f2 
d4 d\breve d4 f4 f f f d2 \bar "|"
f4 f f f e e f f f f f e g f2  \bar "|"
d4 d f f f d d d2 fis4 g2 \bar "|"
g2 g4( fis) d4 f f f f2 f2 ees4 d2 fis2 g1 \bar ".|-|"



} >>

\new Lyrics \lyricsto soprano { 
 It is tru -- ly pro -- per to glo -- ri -- fy you, O The -- o -- to -- kos, the e -- ver -- ble -- ssed, i -- mma -- cu -- late, and the mo -- ther of our God. More "honora" -- ble than the che -- ru -- bim, and be -- yond com -- pare more glo -- ri -- ous than the ser -- a -- phim; who, a vir -- gin, gave birth to God the Word, you, tru -- ly the The -- o -- to -- kos, we mag -- ni -- fy. 


}


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c { \voiceOne

e4 f4 g g g g f c' c c c2 
e4 c d d2 cis2 \bar "|"


a4 a a a a a g g a2 a4 a bes bes c4 c c2
bes4 bes\breve bes4 a4 a d4 c4 bes2

a4 a a a g g a a a bes bes g c c2

bes4 bes a4 a a a4 a bes2 c4 bes2

bes2 bes4( d8 c) bes4 a4 bes4 bes a2 bes2

g4 g2 c2 bes1


 

} \\

\new Voice = "bass" \relative c {  \voiceTwo 

e4 f4 g g g g f f f f e2  
c4 e g g2 a2   \bar "|"


f4 f f f f f c c f2 f4 f bes bes a4 g f2
g4 g\breve g4 f4 f f4 f4 g2

f4 f f f c c f f f bes, bes c e f2

g4 g f4 f f fis4 fis g2 d4 g2

g2 g4( d ) g4 f4 bes4 bes f2 bes,2

c4 d2 d2 <<g1 g,1 >> 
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
title= "It is Truly Proper, L-40"
arranger= "revised Schudt"

tagline= "7/14/08"
}

