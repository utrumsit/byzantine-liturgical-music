\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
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
\new Voice = "soprano"  { \voiceOne \cadenzaOn 
%Second Antiphon
f'4( g') a' a'\breve a'4 g'2( bes'2) a'2 \bar "|"
f'4 g' a' a'\breve a'4 g' g' bes'2 a'2 \bar "||"
a'2 a'4( g' f') e' f'2 a'4 a' g'2 bes'2 a'2 \bar "|"
bes'2 a'2 g'2 a'4( g' f') e' f'2 g'4 g' a'( g' f' e') d'1 \bar "|."
 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo  
     
d'4( e') f' f'\breve f'4 e'2( g') f'
d'4 e' f' f'\breve f'4 e' e' g'2 f'2
f'2 f'4( e' d') cis' d'2 f'4 f' e'2 g' f'
g'2 f' e' f'4( e' d') cis' d'2 e'4 e' f'( e' d' cis') d'1  } >>

\new Lyrics \lyricsto soprano { \set stanza = "1." 
Be gra -- "cious to us, O God," and bless us; let your face "shine upon us and" have mer -- cy on us. O Son of God, ris -- en from the dead, save us who sing to you: Al -- le -- lu -- ia! }

\new Lyrics \lyricsto soprano { \set stanza = "2." "That your" way "may be known" u -- pon  earth, "among" all   na -- "tions your" sal -- va -- " " " "tion. }

\new Lyrics \lyricsto soprano { \set stanza = "3." "Let all" peo -- "ples praise" you O  God, Let all peo -- ples " " praise " "" " you. }
\new Staff = "tb" <<
\clef bass 
\key f \major

\new Voice = "tenor" { \voiceOne 
a4( c') c' c'\breve c'4 c'2( c'2) c'2
a4 c' c' c'\breve c'4 c' c' c'2 c'2
c'2 c'4( c' a) a a2 c'4 c' c'2 c'2 c'2 
c'2 c' c' c'4( c' a) a a2
c'4 c' c'( c' a a) a1} \\

\new Voice = "bass"  {  \voiceTwo 
d4( c) f f\breve f4 c2( e) f
d4 c f f\breve f4 c c e2 f2
f2 f4( c d) a, d2 f4 f c2 e f
e2 f2 c2 f4( c d) a, d2
c4 c f( c d a,) d1  }>>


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
title= "Second Antiphons, Sundays. L-4-extended"
arranger= "Schudt"

tagline= "6/4/2007"
}

