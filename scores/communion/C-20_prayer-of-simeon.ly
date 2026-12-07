\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
\paper {
  #(set-paper-size "letter")
	system-count=#4
	obsolete-between-system-padding = #0.1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  obsolete-between-system-space = #0.1  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
	}


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key d \major 
\new Voice = "soprano" \relative f' { \voiceOne \cadenzaOn

%amen

d4( e fis2) e2 fis4 b a2( g4 a fis2) \bar "|"
fis2( e) fis4( e) fis b a2( g4 a fis2) \bar "|"
a2( b4 cis) d2( b2 a) \bar "|"
g4( fis e b') a4 g fis2 e2 d1 \bar "||"
d4( e fis2 e) fis4( b) a2( g4 a fis2) \bar "|"
fis2( e fis4 b) a2( g4 a fis2) \bar "|"
a2 b4( cis) d2( b2) a2 \bar "|"
g4( fis) e( b') a( g) fis2( e) d2 \bar "|"
a'4 a a b4( a) g fis e2 d1 \bar "||"
d4( e) fis2 e4   e e fis e fis b a2( g4 a) fis2 \bar "|"
a2 b4( cis) d2( b2) a2 g4( fis) e( b') a2 g fis e d1 \bar "||" \break

%Holy God

d4^"Three times" e fis2( e2) \bar "|" fis4 fis4 b a2( g4 a) fis2 \bar "|"
a4 a4 b4 cis d2 b2 
a4( b4) a2.( g4 fis2) e4 e4 d1 \bar "||"
} \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative f' { \voiceTwo 

d4( e fis2) e2 fis4 g fis2( e4 fis d2) \bar "|"
d2( cis) d4( cis) d g fis2( e4 fis d2) \bar "|"
fis2( g4 a) b2( g2 fis) \bar "|"
e4( d cis g') fis4 e d2 cis2 d1 \bar "||"
d4( e fis2 e) fis4( g) fis2( e4 fis d2) \bar "|"
d2( cis d4 g) fis2( e4 fis d2) \bar "|"
fis2 g4( a) b2( g2) fis2 \bar "|"
e4( d) cis( g') fis( e) d2( cis) d2 \bar "|"
fis4 fis fis g4( fis) e d cis2 d1 \bar "||"
d4( e) fis2 e4   e e d cis d g fis2( e4 fis) d2 \bar "|"
fis2 g4( a) b2( g2) fis2 e4( d) cis( g') fis2 e d cis d1 \bar "||"


d4 e fis2( e2) \bar "|" fis4 fis4 g fis2( e4 fis) d2 \bar "|"
fis4 fis4 g4 a b2 g2 
fis4( g4) fis2.( e4 d2) cis4 cis4 d1 \bar "||"

 } >>

\new Lyrics \lyricsto soprano {  

Now you may di -- smiss your ser -- vant O Lord, 
in peace, a -- ccord -- ing to your word;
for my eyes have seen your sal -- va -- tion
which you have pre -- pared be -- fore the face of all peo -- ple:
a light for re -- ve -- la -- tion to the Gen -- tiles, and the glo --
ry of your peo -- ple I -- sra -- el.

Ho -- ly God! Ho -- ly and Migh -- ty! Ho -- ly and I -- mmor -- tal have mer -- cy on us.  }


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c{ \voiceOne

d4( e fis2) e2 a4 d d2( cis4 d a2) \bar "|"
a2( a) a4( a) a d d2( cis4 d a2) \bar "|"
a2( g4 fis) g2( g2 a) \bar "|"
a4( a a d) d4 a a2 a4( g) fis1 \bar "||"


d4( e fis2 e2) a4( d) d2( cis4 d a2) \bar "|"
a2( a a4 d) d2( cis4 d a2) \bar "|"
a2 g4( fis) g2( g2) a \bar "|"
a4( a) a( d) d4( a) a2( a4 g) fis2 \bar "||"



a4 a a d4( d) a a a( g) fis1 \bar "||"

d4( e fis2) e4 e e a a a4 d d2( cis4 d) a2 \bar "|"

a2 g4( fis) g2( g2) a \bar "|"
a4( a) a( d) d2 a a2 a4( g) fis1 \bar "||"



d4 e fis2( e2) \bar "|" a4 a4 d d2( cis4 d) a2 \bar "|"
a4 a4 g4 fis4 g2 g2 
a4( d4) d2.( a4 a2) a4 g4 fis1 \bar "||"


} \\

\new Voice = "bass"  \relative f {  \voiceTwo 


d4( e fis2) e2 d4 g d2( a4 a d2) \bar "|"
d2( a) d4( a) d g d2( a4 a d2) \bar "|"
d2( d4 d) g,2( b2 d) \bar "|"
a4( a a a) a4 a a2 cis2 d1 \bar "||"


d4( e fis2 e2) d4( g) d2( a4 a d2) \bar "|"
d2( a d4 g) d2( a4 a d2) \bar "|"
d2 d4( d) g,2( b2) d \bar "|"
a4( a) a( a) a4( a) a2( cis2) d2 \bar "|"


d4 d d g4( d) cis d a2 d1 \bar "||"

d4( e) fis2 e4 e e d a d4 g d2( a4 a) d2 \bar "|"

d2 d4( d) g,2( b2) d \bar "|"
a4( a) a( a) a2 a a2 cis2 d1 \bar "|"


d4 e fis2( e2) \bar "|" d4 d4 g d2( a4 a) d2 \bar "|"
d4 d4 d4 d4 g,2 b2 
d4( d4) d2.( a4 a2) cis4 cis4 fis1 \bar "||"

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
title= "The Prayer of the Holy Prophet Simeon, C-20"
arranger= "Schudt"

tagline= "5/20/2009"
}

