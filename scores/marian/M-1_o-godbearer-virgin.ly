\version "2.24.4"
% Converted from MusicXML: godbearervirgin - Full score - 01 Flow 1.musicxml
% Restructured for SATB choir format

\header {
    title = "O Godbearer Virgin"
    composer = "Traditional, arranged by Karl Schudt"
    poet = "English and Slavonic texts"
}

#(set-global-staff-size 18)
\paper {
    paper-width = 21.59\cm
    paper-height = 27.94\cm
    top-margin = 1.0\cm
    bottom-margin = 1.0\cm
    left-margin = 1.5\cm
    right-margin = 1.5\cm
}

global = {
    \numericTimeSignature
    \time 4/4
    \key d \major
    \partial 4
    \tempo "Andante" 4=80
}

% Music variables (using absolute pitch as converted)
sopranoMusic = {
    \acciaccatura { a'4 } a'4 |
    a'4( fis'4) g'4 a'4 |
    b'2 a'2 |
    b'4 cis''4 d''4 b'4 |
    a'1 |
    a'4 a'4 b'4 a'4 |
    g'4 fis'4 e'2( |
    e'4) fis'4 g'4 b'4 |
    a'4( g'4 ) fis'2~ |
    fis'2 s2 |
    a'4 a'4 a'4 b'4 |
    cis''4 d''2 b'4 |
    a'1 |
    a'4( fis'4) g'4 a'4 |
    b'2 a'2 |
    g'4( fis'4) g'4 a'4 |
    fis'1 |
    \repeat volta 2 {
        a'4 a'4 b'4 b'4 |
        cis''4 cis''4 d''2 |
        d''1^\fermata |
        \time 5/4
        d''4 cis''4 b'4 a'4 g'4 |
        \time 4/4
        fis'2 e'2 |
        fis'1
    }
}

altoMusic = {
    \acciaccatura { fis'4 } fis'4 |
    fis'4( d'4) e'4 fis'4 |
    g'2 fis'2 |
    g'4 a'4 b'4 g'4 |
    fis'1 |
    fis'4 fis'4 g'4 fis'4 |
    e'4 d'4 cis'2~ |
    cis'4 d'4 e'4 g'4 |
    fis'4( e'4) d'2~ |
    d'2 s2 |
    fis'4 fis'4 fis'4 g'4 |
    a'4 b'2 g'4 |
    fis'1 |
    fis'4( d') e'4 fis'4 |
    g'2 fis'2 |
    e'4( d'4) e'4 fis'4 |
    d'1 |
    \repeat volta 2 {
        fis'4 fis'4 g'4 g'4 |
        g'4 g'4 fis'2 |
        fis'1^\fermata |
        \time 5/4
        fis'4 a'4 g'4 fis'4 e'4 |
        \time 4/4
        d'2 cis'2 |
        d'1
    }
}

tenorMusic = {
    \clef bass
    \acciaccatura { d'4 } d'4 |
    d'4( d'4) d'4 d'4 |
    d'2 d'2 |
    d'2 d'4 d'4 |
    d'1 |
    d'4 d'4 d'4 d'4 |
    a4 a4 a2~ |
    a4 a4 a4 a4 |
    a2 a2( a2) s2 |
    d'4 d'4 d'4 d'4 |
    d'4 d'2 d'4 |
    d'1 |
    d'4( d'4) cis'4 d'4 |
    d'2 d'2 |
    a4( a4) a4 a4 |
    a1 |
    \repeat volta 2 {
        d'4 d'4 d'4 d'4 |
        e'4 e'8( d'8) b2 |
        b1^\fermata |
        \time 5/4
        b4 b4 b4 b4 b4 |
        \time 4/4
        a2 g2 |
        a1
    }
}

bassMusic = {
    \clef bass
    \acciaccatura { d4 } d4 |
    d2 d4 d |
    g2 d2 |
    g2 g4 g4 | d1 |
    d4 d4 g4 d4 |
    cis4 d4 a,2( |
    a,4) a,4 a,4 a,4 |
    a,2 d2~ |
    d2 s2 |
    d4 d4 d4 g4 |
    g4 g2 g,8( b,8) |
    d1 |
    d4( a,4) a,4 d4 |
    g2 d2 |
    cis4( d4) a,4 a,4 |
    d1 |
    \repeat volta 2 {
        d4 d4 g4 g8( fis8) |
        e8( d8) cis4 b,2 |
        b,1^\fermata |
        \time 5/4
        d4 <g g,>4  <g g,>4 <g g,>4 <g g,>4
        \time 4/4
        a,2  a,2 |
        d1
    }
}

englishLyrics = \lyricmode {
    O God -- bear -- er Vir -- gin, Mo -- ther now re -- 
    joice Ho -- ly Ma -- ry full of grace, the Lord is 
    with you. Bles -- sed are you a -- mong wo -- men, 
    and bles -- sed is the fruit of your womb, for you have borne 
    Christ the Sa -- vior, the De -- li -- ver -- er of our souls.
}

slavonicLyrics = \lyricmode {
    Boho -- ro di -- ce Dji -- vo, ra _ _ -- duj -- sja 
    Bla -- ho -- dat -- na -- ja Ma -- rije Ho -- spod’ -- 
    sto -- bo -- ju. Bla -- ho -- slo -- ven -- na ty vže -- nach, 
    ibla -- ho -- slo -- ven Plod čreva tvo -- je -- ho; 
    Ja -- ko je -- si ro -- di -- la Spa -- sa---- _ _ _ _ duš na -- šich
}

\score {
    \new ChoirStaff <<
        \new Staff = "sa" <<
            \new Voice = "soprano" { \voiceOne \global \sopranoMusic }
            \new Voice = "alto" { \voiceTwo \global \altoMusic }
            \new Lyrics \lyricsto "soprano" { \englishLyrics }
            \new Lyrics \lyricsto "soprano" { \slavonicLyrics }
        >>
        \new Staff = "tb" <<
            \clef bass
            \new Voice = "tenor" { \voiceOne \global \tenorMusic }
            \new Voice = "bass" { \voiceTwo \global \bassMusic }
        >>
    >>
    \layout { }
    \midi { }
}