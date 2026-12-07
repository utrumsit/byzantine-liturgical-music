\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

\paper{
	#(set-paper-size "letter")
%annotate-spacing=##t
%top-margin = 0
%head-separation =  0
%obsolete-page-top-space = 0  top-system-spacing.basic-distance = #(/ obsolete-page-top-space staff-space)
%next-space = 1
%next-padding = 1 
%obsolete-between-system-padding = #0.1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space) 
%obsolete-between-system-space = #0.1  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space) 
%ragged-last-bottom = ##f
%      ragged-bottom = ##f
system-count = #7
} 

 


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key d \major 
\new Voice = "soprano" \relative d' { \voiceOne \cadenzaOn

fis4 g fis e e\breve e4 fis g2 \bar "|" 
g4( a) b a g e a( g) fis2 \bar "|"
a4 b4 g2 g2 \bar "|"
g4 g fis( e) fis( g) fis2( e2) d1 \bar "||"
fis4( g) fis e e\breve e4 fis g2 \bar "|"
g4( a) b4( a) g e a( g) fis2 \bar "|"
a2 a4  a b g2 g2 \bar "|"
g4 a b( a) g( e) a( g) fis2 \bar "|"
fis4 g a2 a4 a\breve a4 b4 g2 g2 \bar "|"
g4 a b( a) g e a( g) fis2 \bar "|"
fis4 g a a\breve a4 b g2 \bar "|"
g4 a b( a) g( e) a g fis2 \bar "|"
fis4 g a2 a4 a a b g2 g4 g2 \bar "|" 
g4 g\breve g4 g g fis( e) fis( g) \breathe fis2( e) d1 \bar ".|-|"



 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 
d4 e d cis cis\breve cis4 d e2 \bar "|" 
e4( fis) g fis e cis fis( e) d2 \bar "|"
fis4 g4 e2 e2 \bar "|"
e4 e d( cis) d( e) d2( cis2) a1 \bar "||"


d4( e) d cis cis\breve cis4 d e2 \bar "|"
e4( fis) g4( fis) e cis fis( e) d2 \bar "|"
fis2 fis4  fis g e2 e2 \bar "|"
e4 fis g( fis) e( cis) fis( e) d2 \bar "|"
d4 e fis2 fis4 fis\breve fis4 g4 e2 e2 \bar "|"
e4 fis g( fis) e cis fis( e) d2 \bar "|"
d4 e fis fis\breve fis4 g e2 \bar "|"
e4 fis g( fis) e( cis) fis e d2 \bar "|"
d4 e fis2 fis4 fis fis g e2 e4 e2 \bar "|" 
e4 e\breve e4 e e d( cis) d( e) \breathe d2( cis) a1 \bar "|."

} >>

\new Lyrics \lyricsto soprano { 

Glo -- ry to the "Father, and" to the Son, and to the Ho -- ly Spi -- rit, now and ev -- er and for -- ev -- er A -- men. O On -- ly "begotten Son and" Word of God, who be -- ing im -- mor -- tal, deigned for our sal -- va -- tion to be -- come in -- car -- nate of the ho -- ly "Theotokos and Ever" Vir -- gin Ma -- ry and be -- came man with -- out change; you were also "crucified O" Christ our God and by death have tram -- pled Death, be -- ing One of the Ho -- ly Tri -- ni -- ty, glorified "with the Father and" the Ho -- ly Spi -- rit save us.




}


\new Staff = "tb" <<
\clef bass 
\key d \major

\new Voice = "tenor" \relative c' { \voiceOne
a4 a a a a\breve a4 a cis2
cis4 d4 d d a a a( cis) a2
a4 d cis2 cis
cis4 cis a4( a) a( a) a2( a2) fis1

a4( a) a a a\breve a4 a cis2 
cis4( d) d( d) a a a( cis) a2
a2 a4 a d4 cis2 cis
cis4 d4 d( d) a( a) a( cis) d2
a4 cis a2 a4 a\breve a4 d cis2 cis
cis4 d d( d) a a a( cis) a2

a4 cis a a\breve a4 d cis2
cis4 d d( d) a( a) a4 cis d2
a4 cis a2 a4 a4 a4 d cis2 cis4 cis2
cis4 cis\breve cis4 cis cis a( a) a( a) a2( a2) fis1 
} \\

\new Voice = "bass" \relative c {  \voiceTwo 
d4 cis d a a\breve a4 d a2
a4 d g d cis a d( a) d2
d4 d a2 a2
a4 a d a d cis d2( a) d1

d4 cis d a4 a\breve a4 d4 a2
a4( d) g( d) cis a d( a) d2 
d2 d4 d4 d4 a2 a2
a4 d g( d) cis( a) d( a) d2
d4 a d2 d4 d\breve d4 d a2 a2
a4 d g( d) cis a d( a) d2
d4 a d4 d\breve d4 d a2
a4 d g( d) cis( a) d a d2
d4 a d2 d4 d d d a2 a4 a2 
a4 a\breve a4 a a d( a) d( cis) d2( a2) d1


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
title= "Only Begotten Son B  L-5C"


tagline= "7/16/08"
}

