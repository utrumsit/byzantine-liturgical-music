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
%\accidentalStyle forget
\clef treble
 \key d \major 
\new Voice = "soprano"  { \voiceOne r1\p d''2 cis''4 b' a' a' a' b'8( cis'') d''2. 
r4 

a'2 a' a' a' \breathe e''2 d'' cis'' b' a'1( a'4 gis' fis' gis' a'2.) a'4 a'2. r4
%In singing the thrice
r2^"Similarly" r4 a'4 d''( d'' cis'' b' a'2) a'4 b'8( cis''8) d''2. r4 a'1 a'1  e''2( d''2) cis''4( e''4) d''4 b' a'1( a'4 gis'4 fis') gis'4 a'2. a'4 a'2. r4
%now lay aside

r1 d''2 cis''4 b'4 a'2 a'4 b'8( cis''8) d''4. d''8 d''4 r4 b'2 b'2 a'4( c'') b' a' gis'1( g'1 fis') e'2( fis'4 g'4) fis'1 e'1( d'2.) d'4 d'1 \bar "||"
 
%amen

a'2( cis''2) d''1 \bar "||" d''4.^"Briskly" d''8 d''4 d'' e''2 cis''4 d''4 <<g''2 e''2>> <<fis''4 d''4>> e''8( d''8) d''2 cis''4 r4 \bar "||" 

<< { e''4.( d''8) cis''4 cis'' cis''2 r4 b'8( cis'') d''2. cis''4 b'2 r4 a'4 b'2. cis''4 e''2( d''4) cis''4 b'1 a'4 } \\
{ cis''4.( b'8) a'4 a'4 a'2 r4 gis'8( a') b'2. a'4 gis'2 r4 a'4 a'2. a'4 a'2. a'4 a'2( gis'2) a'4 } >>

%alleluia
a'2 a'4 cis''2. cis''4 d''2( e''4) fis''4 fis''2 e''4 r4 d''1( dis''1 e''2.) e''4 d''2( cis''2) d''1 \bar ".."
}
%Note, I can trick it to stretching that last line across the page. Perhaps if I put a pagebreak and only print the first page? Yes, that trick works.

\new Voice = "alto"  { \voiceTwo fis'2( e'4) d' g'2 g'4 g' g'4 e'4 fis' g' fis'2. r4 e'2 d'2 g' fis' e'\< e' e' fis' e'2( d'4 cis'4 d'1\! cis'2.\>) cis'4 cis'2. r4\!
%in singing the thrice

fis'4 fis' e' d' g'1( g'4 e'4) fis' g' fis'2. r4 e'2( d'2) g'2( fis'2) 
e'1 e'2 fis'2 e'2( d'4 cis' d'2.) d'4 cis'2. cis'4 cis'2. r4
%now lay aside

fis'2\pp e'4 d' g'1( g'4 e'4) fis' g' fis'4. fis'8 fis'4 r4 d'2 d'2 dis'2 dis'4 dis' e'2( d'2 cis'1 d'1) cis'2( dis'4 e'4) d'1 d'4( cis' b cis' d'2.) a4 a1 
 
a'2\f( g'2) fis'1  fis'4. fis'8 fis'4 fis' a'2 a'4 a'4 a'2 a'4 a'8( b') a'2 a'4 r4

a'2\pp a'4 a' a'2 r4 e'4 e'4( gis'2) a'4 e'2 r4 cis'4 d'2. e'4 fis'2. e'4 d'2( e'2) e'4 e'2 e'4 a'2. a'4 a'2. a'4 a'2 a'4 r4 a'1\pp\<( a' g'4 a' b') g' fis'2( e'2) fis'1\!\ff
 } >>

\new Lyrics \lyricsto soprano { " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "   the thrice ho -- ly hymn to the to to the life gi -- ving Tri -- ni -- ty, now lay a -- side e -- v'ry  earth -- ly care now lay now lay a -- side e -- v'ry earth -- ly cares.  }
\new Lyrics \lyricsto alto { Let us, Let us who here my -- sti -- ca -- lly re -- pre -- sen -- ting re -- pre -- sent the che -- ru -- bim, in sing -- ing the thrice ho -- ly hymn to the to the life gi -- ving Tri -- ni -- ty, 

now lay a -- side 

" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "  A -- men. 

For the King of all we shall wel -- come shall wel -- come,  An -- gels and saints in -- vi -- si -- bly e -- scort him down from hea -- ven,  A -- lle -- lu -- ia  A -- lle -- lu -- ia A -- lle -- lu -- ia.  }

\new Staff = "tb" <<
\clef bass 
\key d \major
\new Voice = "tenor" { \voiceOne a2\p( g4) fis b2 b4 b cis' cis' d' e' a2. r4 cis'2 d' e' d' \breathe cis' gis a b4.( d'8) cis'2( b4 a b2. b4 e2.) e4 e2. r4 
%in singing the thrice
a4 a g fis b1 cis'2 d'4 e' a2. r4 cis'2( d'2) e'2( d'2) cis'( gis) a2 b4( d'4) cis'2( b4 a4 b2.) b4 e2. e4 e2. r4 

%now lay aside
a2 g4 fis b1( cis'2) d'4 e'4 a4. a8 a4 r4 r1 r1 b2 b2 e'2 e'4 e'4 a1 b1 a2( fis4 d4) g1( fis2.) fis4 fis1

a2( a2) a1  a4. a8 a4 d' cis'2 e'4 d'4 cis'2 fis'4 fis' fis'2 e'4 r4 r1 r1 r1 r1 r1 r1 r1 

%alleluia
cis'2. cis'4 e'2. e'4 d'2( cis'4) d'4 d'2 cis'4 r4 d'1( b1 b2.) b4 a1 a1
%Angels and saints
 } \\

\new Voice = "bass"  {  \voiceTwo d1 d2 d4 d4 e e a, a, d2. r4 g2 fis cis d a, b, cis d e1( e1 a,2.) a,4 a,2. r4

%in singing the thrice 

d4 d d d d1( e2) a,4 a, d2. r4 g2( fis) cis( d) a,( b,) cis d e1( e2.) e4 a,2. a,4 a,2. r4

%now lay aside

d2\pp d4 d4 d1( e2) a,4 a, d4. d8 d4 r4 g2 g2 fis2 fis4 fis4 e1 a,2 a,4 a,4 d4( cis b, a, g,2) fis,4( e,) a,1 a,1( d2.) <<d4 d,4>> <<d1 d,1>>

%Amen

a2\f ( a,2) d1

d4. d8 d4 fis a2 g4 fis4 e2 d8( e8) fis( g) a2 a,4 r4 
r1 r1 r1 r1 r1 r1 r1 
a2. a4 g2. g4 fis2( e4) d4 a2 a,4 r4 fis1\pp\<( fis1 e4 fis4 g e a2 a,2) <<d1 d,1\!\ff>> }>>

\new Lyrics \lyricsto tenor { " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "  now lay now lay a -- side }
\new Lyrics \lyricsto bass { Let, let us who here my -- sti -- ca -- lly re -- pre -- sen -- ting re -- pre -- sent -- the -- che -- ru -- bim. " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "  " " " now lay a -- side e -- v'ry earth -- ly care. }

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
title= "Cherubic Hymn #1, L-21"
arranger= "Bortniansky"

tagline= "3/13/2008"
}

