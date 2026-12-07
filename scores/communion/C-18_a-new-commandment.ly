\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")

 


\score {

\new ChoirStaff
<<


\new Staff = "sa" <<
\accidentalStyle forget
\clef treble
 \key f \major 
\new Voice = "soprano" \relative c' { \voiceOne 

c2 d4 e4 f2 f4 g a2 g2 f1 
c2 d4 e4 f2 f4 g a2 g2 f1 
a2 g4( a) c2. bes4 a1 g1 
a2 g4( a) c2. bes4 a1 g1 
c,2 d4 e f2 bes2 a2( g) f1

c2 d4( e4) f2 f4( g) a2 g2 f1 
c2 d4( e4) f2 f4( g) a2 g2 f1 
a2 g4 a c2. bes4 a1 g1 
a2 g4 a c2. bes4 a1 g1 
c,2 d4 e f2 bes4 bes a2( g) f1


 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 

c2 d4 e4 f2 f4 g a2 g2 f1
c2 d4 e4 d2 d4 d f2 e2 c1
f2 e4( f) a2. g4 f1 e1
f2 e4( f) a2. g4 f2( d2) e1
c2 d4 e4 d2 g2 f2( d4 e) f1

c2 d4( e4) f2 f4( g) a2 g2 f1
c2 d4( e4) d2 d4( d) f2 e2 c1
f2 e4 f a2. g4 f1 e1
f2 e4 f a2. g4 f2( d2) e1
c2 d4 e4 d2 g4 g4 f2( d4 e) f1



} >>

\new Lyrics \lyricsto soprano { 
 A new com -- mand -- ment I give to you; A new com -- mand -- ment I give to you; that you love each oth -- er, that you love each oth -- er, e -- ven as I have loved you.

By this will all peo -- ple know By this will all peo -- ple know that you are my dis -- ci -- ples, that you are my dis -- ci -- ples, if you have love for each oth -- er.



}


\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c { \voiceOne
c2 d4 e4 f2 f4 g a2 g2 f1
c2 d4 e4 a2 bes4 d c2 c2 a1
c2 c c2. c4 c1 c1
c2 c c2. d4 c1 c1 
c2 bes4 bes a2 bes4( d) c2( bes) a1

c,2 d4( e4) f2 f4( g) a2 g2 f1
c2 d4( e4) a2 bes4( d) c2 c2 a1
c2 c4 c  c2. c4 c1 c1
c2 c4 c c2. d4 c1 c1 
c2 bes4 bes a2 bes4 d c2( bes) a1


} \\

\new Voice = "bass" \relative c {  \voiceTwo 
c2 d4 e4 f2 f4 g a2 g2 f1
 c2 d4 e4 d2 bes4 g c2 c2 f1
f2 c4( f) f2. e4 f1 c1
f2 c4( f) f2. bes,4 c1 c1
c2 d4 d4 d2 bes4( g) c1 f1

 c2 d4( e4) f2 f4( g) a2 g2 f1
 c2 d4( e4) d2 bes4( g) c2 c2 f1
f2 c4 f f2. e4 f1 c1
f2 c4 f f2. bes,4 c1 c1
c2 d4 d4 d2 bes4 g c1 f1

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
title= "A New Commandment (John 13:34) C-18"
arranger= "traditional"

tagline= "7/16/08"
}

