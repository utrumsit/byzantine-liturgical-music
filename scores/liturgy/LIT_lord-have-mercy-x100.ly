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
 \key f \major 
\new Voice = "soprano"  { \voiceOne \cadenzaOn \relative d' {

f\breve f4 f a2 a1 \bar "|" 
g\breve g4 g e2 f1 \bar "|"\break

f\breve f4 f a2 a1 \bar "|" 
g\breve g4 g e2 f1 \bar "|"\break

f\breve f4 f a2 a1 \bar "|"
g\breve g4 g e2 f1 \bar "|"\break
f\breve f4 f a2 a1 \bar "|"
g\breve g4 g e2 f1 \bar "|."
}

 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo \relative d' { 

f\breve f4 f f2 f1
e\breve e4 e e2 f1
f\breve f4 f f2 f1
e\breve e4 e e2 f1

f\breve f4 f f2 f1
e\breve e4 e e2 f1

f\breve f4 f f2 f1
e\breve e4 e e2 f1



} } >>

\new Lyrics \lyricsto soprano { 


"LHM 12 times" Lord have mer -- cy "LHM 11 times" Lord have mer -- cy

"HPML 12 times" Hospo -- dipo -- mi -- luj "HPML x11" Hospo -- dipo -- mi -- luj 

"KE 12 times" Ky "rie e" -- lei -- son "KE 11 times" Ky "rie e" -- lie -- son


"LHM x12" Lord have mer -- cy "LHM 11 times" Lord have mer -- cy

}

\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" \relative c { \voiceOne  

f\breve f4 f c'2 c1
c\breve c4 c bes2 a1

f\breve f4 f c'2 c1
c\breve c4 c bes2 a1

f\breve f4 f c'2 c1
c\breve c4 c bes2 a1

f\breve f4 f c'2 c1
c\breve c4 c bes2 a1






} \\

\new Voice = "bass" \relative c {  \voiceTwo

f\breve f4 f f2 f1
c\breve c4 c c2 <<f1 f,1>>

f'\breve f4 f f2 f1
c\breve c4 c c2 <<f1 f,1>>

f'\breve f4 f f2 f1
c\breve c4 c c2 <<f1 f,1>>

f'\breve f4 f f2 f1
c\breve c4 c c2 <<f1 f,1>>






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
title= "Lord Have Mercy x 100"
arranger= "Schudt"

tagline= "9/11/2008"
}

