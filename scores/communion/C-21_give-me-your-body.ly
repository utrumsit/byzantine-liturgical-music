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
 \key c \major \time 2/4
\new Voice = "soprano" \relative g' { \voiceOne 

g4 e8 f g4 f8 e d2 f4 f8 g a4 g8 f e4. f8 e2
a4.^"Repeat from here to end" b8 c4 b8 a g2 a4 g8 f e f e d e2 e2 \bar "|."



 } \\

%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto" \relative c' { \voiceTwo 


e4 c8 d e4 d8 c b2 d4 d8 e f4 e8 d c4. d8 c2
f4. g8 a4 g8 f e2 f4 e8 d c d c b c2 c2


} >>

\new Lyrics \lyricsto soprano { 
\set stanza = "1. "
Give me Your Bo -- dy, O Christ, Sa -- vior and So -- vreign, O Guest Di -- vine.

Come and rest in my soul, Christ, li -- ving God now and for -- e -- ver. }
\new Lyrics \lyricsto soprano {
\set stanza = "2. "
Sal -- va -- tion's cup I re -- ceive, Filled with your Bo -- dy and pu -- rest blood. "Lord my" poor cry now per -- ceive That I may share your life di -- vine. }

\new Lyrics \lyricsto soprano {
 \set stanza = "3. "

T'i -- lo Chri -- sto -- ve prij -- mu, Spa -- sa i Ho -- spo -- da mo -- je -- ho. Vserdce smi -- ren -- ne voz' -- mu, Vič -- na -- ho Bo " " -- ha ži -- va -- ho. }

\new Lyrics \lyricsto soprano {
\set stanza = "4. "
Ča -- šu spa -- se -- ňa prij -- mu, T'i -- la i Kro -- vi " " svja -- to -- ho Bože  im -- ja pri -- zo vu, Da -- tel' -- a ži " " -- zni bla -- hoj.
}



\new Staff = "tb" <<
\clef bass 
\key c \major

\new Voice = "tenor" \relative c' { \voiceOne

c4 c8 b c4 b8 c g2 a4 a8 c c4 c8 a g4. a8 g2
c4. e8 f4 e8 c c2 c4 c8 d c b c d c2 c2

} \\

\new Voice = "bass" \relative c {  \voiceTwo 



c4 c8 g c4 g8 c g2 d'4 d8 c f4 c8 a c4. g8 c2
f4. e8 d4 e8 f e2 c4 c8 g g g g g c2 c2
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
\tempo 4 = 50
}

}
\header {
title= "Give Me Your Body, O Christ C-21"
arranger= "traditional"

tagline= "2/27/10"
}

