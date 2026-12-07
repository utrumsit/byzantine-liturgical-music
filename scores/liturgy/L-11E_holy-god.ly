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

d d( e) f2 d4 
f f( e) g2 f4
\bar "|"
f4 f g a2 g2
f2 d4( e f2) d2 d1 \bar "|"

d4 d( e) f2( d4) 
f f e g2 f4
\bar "|"
f4 f f g a2 g2
f2 d4( e) f2 d2 d1 \bar "|"

d4 d( e) f2 d4 
f f( e) g2 f4
\bar "|"
f4 f g a2 g2
f2 d4( e f2) d2 d1 \bar "|"

%Glory

d2 d4 d\breve d4 d2 \bar "|"
d4 d4 d4 d\breve d2 d2 \bar "|"
f4 f g a2 g2
f2 d4( e f2) d2 d1 \bar "|"

d4 d( e) f2 d4 
f f( e) g2 f4
\bar "|"
f4 f g a2 g2
f2 d4( e f2) d2 d1 \bar "|."


%amen
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 

d4 d( d) d2 d4 
d d( d) d2 d4
d4 d c f( e) d2 
d2 d2( d2) d2 d1 \bar "|"

d4 d( d) d2( d4) 
d d d d2 d4
d4 d d c f( e) d2 
d2 d2 d2 d2 d1 \bar "|"

d4 d( d) d2 d4 
d d( d) d2 d4
d4 d c f( e) d2 
d2 d2( d2) d2 d1 \bar "|"




%Glory

d2 d4 d\breve d4 d2 \bar "|"
d4 d4 d4 d\breve d2 d2 \bar "|"

d4 d c f( e) d2 
d2 d2( d2) d2 d1 \bar "|"

d4 d( d) d2 d4 
d d( d) d2 d4
\bar "|"
d4 d c f( e) d2 
d2 d2( d2) d2 d1 

} >>

\new Lyrics \lyricsto soprano { 
Svja -- tyj Bo -- že, svja -- tyj krip -- kij, svja -- tyj bez -- smert -- nyj po -- mi -- luj -- nas

Ho -- ly God, Ho -- ly and Migh -- ty, Ho -- ly and I -- mor -- tal, have mer -- cy on us
Svja -- tyj Bo -- že, svja -- tyj krip -- kij, svja -- tyj bez -- smert -- nyj po -- mi -- luj -- nas


Sla -- va "Ot -- cu, i Sy -- nu, i svja to -- mu" Du -- chu. I ny -- ňi, "i pri -- sno, i vo vi -- ki vi -- kov" a -- miň.

Svja -- tyj bez -- smert -- nyj po -- mi -- luj nas. 

Svja -- tyj Bo -- že, svja -- tyj krip -- kij, svja -- tyj bez -- smert -- nyj po -- mi -- luj -- nas


}


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c' { \voiceOne
a4 a( a) a2 a4 
a a2 bes a4 \bar "|"
a4 a a c2 bes2
a2 a2( a2) a2 a1

a4 a( a) a2( a4) 
a4 a a  bes2 a4 \bar "|"
a4 a a a c2 bes2
a2 a2( a2) a2 a1

a4 a( a) a2 a4 a a2 bes a4 \bar "|"
a4 a a c2 bes2
a2 a2( a2) a2 a1

a2 a4 a\breve a4 a2 \bar "|"
a4 a4 a4 a\breve a2 a2 \bar "|"

a4 a a c2 bes2
a2 a2( a2) a2 a1

a4 a( a) a2 a4 a a2 bes a4 \bar "|"
a4 a a c2 bes2
a2 a2( a2) a2 a1



} \\

\new Voice = "bass" \relative c {  \voiceTwo 

d4 d4( d) d2 d4 
d4 d2 g,4( bes4) d
d4 d c f2 g2
d2 d2( d2) d2 d1

d4 d4( d) d2( d4) 
d4 d4 d4 g,4( bes4) d
d4 d d c f2 g2
d2 d2( d2) d2 d1

d4 d4( d) d2 d4 
d4 d2 g,4( bes4) d
d4 d c f2 g2
d2 d2( d2) d2 d1

%Glory

d2 d4 d\breve d4 d2 \bar "|"
d4 d4 d4 d\breve d2 d2 \bar "|"

d4 d c f2 g2
d2 d2( d2) d2 d1 

d4 d4( d) d2 d4 
d4 d2 g,4( bes4) d
d4 d c f2 g2
d2 d2( d2) d2 <<d1 d,1>>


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
title= "Holy God, L-11E"
arranger= "Archangelsky"

tagline= "3/31/08"
}

