\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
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
\new Voice = "soprano" \relative f' { \voiceOne 

%Palm Sunday Hymn

\partial 4 a4 a a b b g8( a8) b4 a2 fis4( a) g4 fis e4.( fis8) e2

a4 a8 a b2 g8 a b4 a2 fis4 a g fis e4. fis8 e2

fis4 fis e e a a g2 fis4 fis e e a a g2
a4 a b cis \tuplet 3/2 { d4( cis b)} a2 a4( b) a( g) fis2. r4

a4 a8 a b4 b g8( a b4) a2 fis4 a g fis e4.( fis8) e2

a4 a b b g8( a) b4 a2 fis4 a g fis e4. fis8 e2

%Repeated part

\repeat volta 2
{
fis4 fis e e a8 a a4 g2 fis4 fis e e a a g2
a4 a8 a b4 cis \tuplet 3/2 { d4( cis b) } a2 a4( b) a4( g) fis2. r4 

}


 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 


%Palm Sunday Hymn

\partial 4 fis4 fis fis g g e8( fis8) g4 fis2 d4( fis) e4 d cis4.( d8) cis2

fis4 fis8 fis g2 e8 fis g4 fis2 d4 fis e d cis4. d8 cis2

d4 d cis cis fis fis e2 d4 d cis cis fis fis e2
fis4 fis g a \tuplet 3/2 { b4( a g)} fis2 fis4( g) fis( e) d2. r4

fis4 fis8 fis g4 g e8( fis g4) fis2 d4 fis e d cis4.( d8) cis2

fis4 fis g g e8( fis) g4 fis2 d4 fis e d cis4. d8 cis2

%Repeated part

\repeat volta 2
{
d4 d cis cis fis8 fis fis4 e2 d4 d cis cis fis fis e2
fis4 fis8 fis g4 a \tuplet 3/2 { b4( a g) } fis2 fis4( g) fis4( e) d2. r4 

}


 } >>

\new Lyrics \lyricsto soprano {  

Re -- joice to -- day with all your heart, O daugh -- ter Zi -- on. 
Here is your King com -- ing to you, as He sits u -- pon a colt
Ze -- cha -- ri -- ah now pro -- claims, Ze -- pha -- ni -- ah joins with him 
to pro -- claim the Mas -- ter, the Mas -- ter. 
Ho -- sa -- na in the high -- est, He Who comes is ble -- ssed!
En -- ter now Je -- ru -- sa -- lem, the Re -- dee -- mer of the world.

Now we sing in glo -- ri -- ous praise and pro -- claim His ho -- ly Name,

Ho -- sa -- na in the high -- est, for -- e -- ver


 }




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
title= "Palm Sunday Hymn CC-1"
arranger= "Schudt"

tagline= "3/7/2016"
}

