\version "2.24.0"

\new ChoirStaff

<<

\new Staff = "m1" <<
\clef treble
\key d \major

\new Voice = "melody" { \repeat volta 3 {a'2 \cadenzaOn fis'4 g'2 fis'2 \bar "|" e'4 fis'4 g'2 fis'2 \bar "|" e'4 fis' g' a' b'2 a'2 g'4 g'4 fis'2^"Fine" }


\cadenzaOff

{a'2 \cadenzaOn fis'4 g'2 fis'2 \bar "|" e'4( fis'4) g'2 fis'2 \bar "|" e'4( fis') g'( a') b'2 a'2 g'2 fis'2 \bar "|"

a'4( fis'4) g'2 fis'2  e'4( fis'4) g'2 fis'2  e'4 fis' g' a' b'2 a'2  g'2 fis'2 \bar "||" }

{ e'4 fis' g' a' b'2 a'2 g'4 g'^"D.C. al Fine" fis'2 \bar "|."}
}

>>

\new Lyrics \lyricsto "melody" { Svja -- tyj Bo -- že, svja -- tyj krip -- kij, svja -- tyj bez -- smert -- nyj po -- mi -- luj -- nas

Sla -- va Ot -- cu, i Sy -- nu, i svja to -- mu Du -- chu. I ny -- ňi, i pri -- sno, i vo vi -- ki vi -- kov a -- miň.

Svja -- tyj bez -- smert -- nyj po -- mi -- luj nas. 
}

>>


