\version "2.24.0"
%\include "english.ly"
%\include "gregorian.ly"
% << and >> surround musical expressions that are to play at the same time. So, the following will be the soprano and alto parts.
%Let's try this from scratch. I need a four stave vocal score for Hymn of the Incarnation, but I have been working from examples so much that I have forgotten how to do this.


\paper {
  #(set-paper-size "letter")
  left-margin = 1\in
  line-width = 7\in
  top-margin = 0\in
}

\score
{

\new ChoirStaff
<<





\new Voice = "soprano" {\relative c'' { c4 c c b8 b8 c4 c c c8 c c4. c8 b4 c c4. c8 b2 c4 r4 c4 d4 c c c c b2 c4 c8 c8 c4 c b2 c2 r2 c4 c8 c8 e4 c4 

%2nd page
b4 b b b a a b8 b8 b4 c2( b) a1
r2 e'2 b2 c4 d c2( b2) a4 a8 a a a a4 a2 a4 a a2 a2 a2 a4 a gis4 r4 r2 r1 
%third page
r4 a4 d c b1( c2) d2 c2( b2) c4 r4 g4 a f e4 e2 a2 g4 f e2 d4 d e2 r4 c'4 c2 c4 c d2 d4 d e4( d8 c) b2 a2 g4 r4

%fourth page

c4 c c c c c c c8 c c4 c8 c c4 c c2 b2 c4 c2 c4 c4 c8 c c2 d4 d2 d4 d2 d4 d4 c4 c b b c2 d2 c2( b2) c1 b1\pp\< c2( d2) c2( b2) c1\ff\!

\bar "|."



}
}

\new Lyrics \lyricsto "soprano" {
 Glo -- ry  be to the Fa -- ther and to the Son and to the Ho -- ly Spi -- rit, now and e -- ver now and e -- ver and for -- e -- ver A -- men. On -- ly be -- go -- ten
Son and word of God who be -- ing im -- mor -- tal deigned for our sal -- va -- tion to be -- come in -- car -- nate of the ho -- ly Mo -- ther of God
and e -- ver vir -- gin Ma -- ry 
and be -- came and be -- came be -- came man with -- out change
you were al -- so cru -- ci -- fied O Christ our God 
and by death have tram -- pled death be -- ing one of the Ho -- ly Tr -- ni -- ty
glo -- ri -- fied with the Fa -- ther glo -- ri -- fied with the Fa -- ther and the Ho -- ly Spi -- rit, save us save us!

}

\new Voice = "alto" {\relative c'' { g4 g4 g4 g8 g8 g4 g g g8 g8 g4. g8 g4 g a4. a8 g4( f) e4 r4 g4 g g g g g g2 g4 g8 g8 g4 g f2 e2 r2 a4 a8 a8 a4 a4

%2nd page
gis4 gis gis gis a a a8 a a4 a2( gis) a1 r2 <<c2 a2>> <<gis2 e2>> e4 e a2( gis) e4 e8 e e e e4 e2 e4 e d2 e2 f2 f4 f e4 r4 r2 r4 e4 a4 g4 
%3rd page
fis1( g1)~g2 a2 g2( f2) e4 r4 e4 f d c c2 f e4 d c2 b4 b c2 r4 e4 e2 f4 f fis2 g4 b c( b8 a) g2 g4( fis) g4 r4 

%page 4
g4 g g g g g g g8 g8 a4 a8 a8 a4 a g2 f2 e4 e2 g4 a4 a8 a a4( g) fis4 fis2 fis4 g2 g4 g4 g4 g4 g4 g4 e2 a2 g2( f2) e1 
f1\pp\< e2( a2) g2( f2) e1\ff\! 
 }
}
\new Lyrics \lyricsto "alto" { 
Glo -- ry  be to the Fa -- ther and to the Son and to the Ho -- ly Spi -- rit, now and e -- ver now and e -- ver and for -- e -- ver A -- men. On -- ly be -- go -- ten

Son and Word of God who be -- ing i -- mor -- tal, deigned for our sal -- va -- tion to be -- come in -- car -- nate of the ho -- ly Mo -- ther of God and e -- ver Vi -- gin Ma -- ry 
and be -- came and be -- came be -- came man with -- out chane you were al -- so cru -- ci -- fied O Christ our God
and by death have tram -- pled death be -- ing one of the Ho -- ly Tri -- ni -- ty
glo -- ri -- fied with the Fa -- ther glo -- ri -- fied with the Fa -- ther and the Ho -- ly Spi -- rit, save us, save us!

}

 
\new Staff { \clef "treble_8" 
\new Voice = "tenor" {\relative c' { e4 e4 e4 d8 d8  e4 e e e8 e8 e4. e8 f4 e4 d4. d8 d2 c4 r4 e4 f4 e4 e c4 e d2 e4 e8 e8 e4 e d2 c2 r2 e4 e8 e8 e4 e4

%2nd page
e4 e e e c c f8 f f4 e2( d) c1

r1 r1 r1 r4 c8 c c c c4 cis2 cis4 cis d2 c2 b2 b4 b4 b4 b4 e d  c1( d1)~ d1( c2) f2 e2( d2) c4 r4 r2
r1 r1 r1 r2 r4 
g4 g2 a4 a4 a2 g4 g g( e') d2 c2 b4 r4 

e4 e e e e e e e8 e8 f4 f8 f f4 f e2 d c4 r4 r2 
r4 e2 e4 fis2. r4 r4 g2 f4 e2 d4 d c8 c c c f4 f e2( d) c1
d1\pp\< c2( f2) e2( d2) c1\ff\!

 }
}
}

\new Lyrics \lyricsto "tenor" {
Glo -- ry  be to the Fa -- ther and to the Son and to the Ho -- ly Spi -- rit, now and e -- ver now and e -- ver and for -- e -- ver A -- men. On -- ly be -- go -- ten

Son and Word of God who be -- ing im -- mor -- tal 
to be -- come  in -- car -- nate of the Ho -- ly Mo -- ther of God and e -- ver Vir -- gin Ma -- ry
you were al -- so cru -- ci -- fied O Christ our God

and by death have tram -- pled death be -- ing one of the Ho -- ly Tri -- ni -- ty
glo -- ri -- fied
glo -- ri -- fied with the Fa -- ther and the Ho -- ly Spi -- rit,
save us, save us!


}


\new Staff { \clef bass 

\new Voice = "bass" {c'4 c g g8 g8 c'4 c'4 g e8 e8 c4. c8 d4 e f4. f8 g2 c4 r4 c'4 b4 c' c e c g2 e4 c8 c g4 g << g2 g,2 >> c2 r2
a4 a8 a c'4 a e4 e e e f f d8 d d4 e1 a,1
%2nd page+
r1 r1 r1 r4 a8 a a a a4 g2 g4 g f2 e2 d2 d4 d e2. e4 a2 a, d2 d2 r4 d4 g f e2 f2 g2( g,) c4 r4 r2

r1 f4( d) e4 f g2 g,4 g, c2 r4 c4
bes,2 a,4 d c2 b,?4 g,4 c2 d2 d2 <<g4 g,4>> r4

%page 4

c' c c g c' c' bes bes8 bes8 a4 a8 g8 f4 f g2 g, c4 c'2 bes4 a4 a8 a a2 
d4 d'2 c'4 b2 b4 b c' c' g g a2 f2 
%last page
g2( g,) c1 g1\pp\< c'2( f2) g2( g,2) c1\ff\!

 }
}
\new Lyrics \lyricsto "bass" { 
Glo -- ry  be to the Fa -- ther and to the Son and to the Ho -- ly Spi -- rit, now and e -- ver now and e -- ver and for -- e -- ver A -- men. On -- ly be -- go -- ten
Son and Word of God who be -- ing im -- mor -- tal
to be -- come in -- car -- nate of the Ho -- ly Mo -- ther of God 

and e -- ver Vir -- gin 
and e -- ver Vi -- gin Ma -- ry

came be -- came man with -- out change 
you were al -- so cru -- ci -- fied O Christ our God,
and by death have tram -- pled death be -- ing one of the Ho -- ly Tri -- ni -- ty 
glo -- ri -- fied with the Fa -- ther
glo -- ri -- fied with the Fa -- ther and the Ho -- ly Spi -- rit,
save us, save us!

}


>>






\layout{}

\midi {
\tempo 4 = 110
}
}

\header {
title= "Only Begotten Son, L-5"
arranger= "Unknown, typeset by Schudt"

tagline= "3/14/2008"
}

