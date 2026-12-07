\version "2.24.0"
%\include "english.ly"
%\include "gregorian-init.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.

#(set-default-paper-size "letter")
\paper {

  left-margin = .5\in   
     #(set-paper-size "letter")
}

\score {




\new ChoirStaff
<< 

\time 4/4

\new Staff = "sa" <<
\clef treble
\key f \major  
\new Voice = "soprano" { \voiceOne \relative c'' { c2( a4) r4 d2( c4) r4 bes2 a2 g2. r4 

a4. a8 f8. f16 f4 bes4. bes8 g8. g16 g4 c4. cis8 d4 g4 f2 e4. e8 f2. \repeat volta 2 {r4

r1 r2 r8 a,8 a a bes4. bes8 a4 a8 a g8.( a16 bes8. a16) g4 }

c4 c2 d4 ees4 d2 d4 d d2 e4 f e2 e2 
r1 r1
bes4. bes8 a4 g (a8 f) d'8.( c16) c2 
c2 c4 f d2 d4 g f2 e f1 

\bar "|." 
}
}


\new Voice = "alto" { \voiceTwo \relative c'' { a2( f4) r4 bes2( a4) r4 g2 f2 e2. r4 

f4. f8 f8. f16 f4 e4. e8 e8. e16 e4 a4. g8 f8.( bes16) bes4  a2 g4. g8 a2. r4

r1 r2 r8 f8 f f g4. g8 f4 f8 f e8.( f16 g8. f16) e4 

a4 a2 bes4 c4 bes2 f4 bes4 b2 c4 d c2 c2 
r1 r1
g4. g8 f4 e f4  bes8.( a16) a2 
f2 f4 f f2 f4 bes a2 g a1 
}
}

\new Lyrics \lyricsto soprano { Svjat! Svjat Svjat ho -- spod' 

ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot sa -- va -- ot. 
sla -- vy Tvo -- je -- ja sla -- vy Tvo -- je -- ja

o -- san -- na vo vyš -- nich. o -- san -- na vo vyš -- nich.
vo Im -- ja Ho -- spo -- dne
o -- san -- na o -- san -- na vo vyš -- nich.
 } 

% (Nov 2026) orphaned lyric line copied from L-40A (Dostojno), whose alto1/alto3 voices do not exist in L-36C; it never printed, now disabled
%\new Lyrics \lyricsto "alto1" { Ĉest -- ňij -- šu -- ju Che -- ru -- vim 
%" " " " " " " " " "  " " bez srav -- ne -- n'ja Se -- ra -- fim }

% (Nov 2026) orphaned lyric line copied from L-40A (Dostojno), whose alto1/alto3 voices do not exist in L-36C; it never printed, now disabled
%\new Lyrics \lyricsto "alto3" { li -- ĉa -- jem. }
>>





\new Staff = "tenor" <<
\clef "G_8" 
\key f \major
 \new Voice = "tenor"  { \relative c' { c2. r4 f2. r4 c2 c2 c2. r4 

c4. c8 c8. c16 c4 c4. c8 c8. c16 c4 c4. a8 bes4 d4 c2 c4. c8 c2. r4

r1 r2 r8 c8 c c c4. c8 c4 c8 c c2 c4 

c4 c2 bes4 c bes2 bes4 d4 d2 c4 b c2 c2 
c2 bes4 a bes4. bes8 g2 c4. c8 c4 c4 f2 f2 
c2 c4 c4 bes2 bes4 d4 c2 c2 c1





}

 }
 
 \\
 
 
 >>
 \new Lyrics \lyricsto tenor {  Svjat! Svjat Svjat ho -- spod' 

 ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot sa -- va -- ot.
 
 sla -- vy Tvo -- je -- ja sla -- vy Tvo -- je -- ja
 
 o -- san -- na vo vyš -- nich. o -- san -- na vo vyš -- nich. Bla -- ho -- slo -- ven hrja -- dyj, vo Im -- ja Ho -- spo -- dne, o -- san -- na o -- san -- na vo vyš -- nich. 


 
 }

\new Staff = "bass" <<
\clef bass \key f \major \new Voice = "bassfirst"  { \relative c { f2. r4 f4( bes4 f4) r4 e2 f2 c2. r4 

f,4. a8 a8. a16 a4 g4. g8 c8. c16 c4 f4. e8 d4 bes'4 c2 c,4. c8 f2. 

f8 a c4 a f( \grace {g16 f e f} a8.) f16 c4. d8 c4 r4 r1 r2. 

f4 f2 bes4 a4 bes2 bes,4 bes'4 g2 g4 g c2 c,2 a'2 g4 f4 g4. g8 c,2 
r1 r1 
a'2 a4 a bes2 bes4 g4 c2 c,2 f1

}
}

 >>

\new Lyrics \lyricsto bassfirst { Svjat! Svjat Svjat ho -- spod' 

 ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot, ho -- spod' sa -- va -- ot sa -- va -- ot. 
 
I -- spolň Ne -- bo Ne -- bo i zem -- l'a o -- san -- na vo vyš -- nich. o -- san -- na vo vyš -- nich. Bla -- ho -- slo -- ven hrja -- dyj, o -- san -- na o -- san -- na vo vyš -- nich. 



}

>>

%This works, putting four voices on two staves. If I can get lyrics to work, this will be fine.
 \layout {
         \context {
           \Staff
         %  \remove "Time_signature_engraver"
         %  \remove "Bar_engraver"
         %  \override Stem.transparent = ##t
         }
         \context {
           \Voice
         %  \override Stem.length = #0
         }
         \context {
           \Score
        %   forbidBreakBetweenBarLines = ##f
         }

       }






\midi {
\tempo 4 = 90
 }

}






\header {
title= "Svjat Svjat Sjat L-36C"


composer= "typeset by Schudt 12/3/2015"}


