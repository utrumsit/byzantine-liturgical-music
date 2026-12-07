\version "2.24.0"

#(set-default-paper-size "letter")
\new ChoirStaff

<<

\new Staff = "m1" <<
\clef treble
\key f \major

\new Voice = "melody" { \cadenzaOn d'4  g'( a') a'2 c''4( bes')  a'( g') g'( f') g'( a') a'2 \bar "|" g'4 bes'( a') g'2 bes'4( a') g'( f') e'2 f'2 g'4( a' bes' c'') a'4.( g'8 a'4 bes') \bar "|" c''2 bes'4( a'4) g'4( a'4 bes') c'' a'2 g' f' \bar "|" g'4( a'4) a'2 g'4 a' bes'4.( a'8 g'4) fis'4 g'2( a'1) \cadenzaOff \bar "|."
} 






\addlyrics  { Chri -- stos a -- ne -- sti ek ne -- kron, tha -- na -- to tha -- na -- ton pa -- te -- sas, kai tis en tis mne -- ma -- si, zo -- een cha -- ri -- sa -- me -- nos! }
>>

\new Staff <<
\clef bass
\key f \major

{ d1 ( d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1 d1) } >>
>>



\header {
title= "Christos Anesti"
arranger= "E-24"

tagline= "4/3/2007"
}

