\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
\paper {
system-count=5
}


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key d \major 
\new Voice = "soprano" \relative f' { \voiceOne \cadenzaOn

a4.^"A" g8 a b b2. a2. \bar "||"
a4.^"B" a8 a8 a8 a2. a2. \bar "||"

a8^"I" a a a a a a a a4. g8 a b b2. a2. \bar "||"
a8^"II" a a a a a a a b4. a8 g fis g2. fis \bar "||"

a8^"III" a a a a a a a d4. cis8 b a g2. fis2. \bar "||"
a8^"IV" a a a a a a a b4. a8 g8 fis e2. d2. \bar "||"

a'2.( b2. b2.) a2  \bar "|."




 } \\

%Note, I can trick it to stretching that 'last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 

fis4. e8 fis g g2. fis2. \bar "||"
e4. e8 fis8 g8 g2. fis2. \bar "||"

fis8 fis fis fis fis fis fis fis fis4. e8 fis g g2. fis2. \bar "||"
fis8 fis fis fis fis fis fis fis g4. d8 cis d d2( cis4) d2. \bar "||"


fis8 fis fis fis fis fis fis fis fis4. a8 g fis e2( cis4) d2.
cis8 cis cis cis cis cis cis cis cis4. d8 e d d2( cis4) a2.


fis'2.( g2. gis2.) e2



 } >>

\new Lyrics \lyricsto soprano {  


Lord O Lord have me -- rcy 

Lord O Lord have me -- rcy 
Lord have me -- rcy 

Lord have me -- rcy 
Lord O Lord have me -- rcy
Lord have me -- rcy Lord have me -- rcy 
Lord O Lord have me -- rcy

Lord have me -- rcy Lord have me -- rcy 
Lord O Lord have me -- rcy

Lord have me -- rcy Lord have me -- rcy 
Lord O Lord have me -- rcy
A -- men
}



\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c'{ \voiceOne
a4. a8 a g g4( b cis) d2. 
cis4. cis8 d cis cis2. d2.
a8 a a a a a a a a4. a8 a g g4( b cis) d2.
d8 d d d d d d d d4. d8 a8 a a2. a2.

d8 d d d d d d d d4. d8 d d b2( a4) a2.
e8 e e e e e e e g4. fis8 b8 a g2. fis2.
d'2.( d2. e2 d4) cis2.


} \\

\new Voice = "bass"  \relative f {  \voiceTwo 
d4. d8 d d d2. d2. 
a'4. g8 fis e e2. d2.
d8 d d d d d d d d4. d8 d8 d8 d2. d2.
d8 d d d d d d d g4. fis8 e d e2( a,4) d2.

d8 d d d d d d d b'4. fis8 g d e2( a,4) d2.
a8 a a a a a a a a4. a8 a a a2. d2.

d2.( g2. e2.) <<a2. a,2.>>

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
\tempo 4 = 60
}

}
\header {
title= "Insistent Litany L-19A"
arranger= "Archangelskij, Kahanick"

tagline= "Typeset 1/10/10"
}

