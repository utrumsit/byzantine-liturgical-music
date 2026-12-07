%% melody-common.ily -- shared settings for the wedding-book melody-only engravings
%% (Tenor I = melody, single treble_8 staff, sounding pitch, no title/tagline).
%% Used by the wedding-book melody files (copied from book/ly/melody-common.ily, Nov 2026).
%% Standalone: do not combine with house.ily / chant.ily (it defines its own \chant).
%% Output is SVG for placing into the Inkscape book (WeddingBook.svg).

%% (cropping is done afterwards with Inkscape --export-area-drawing)
#(ly:set-option 'svg-woff #f)

%% book text column = 433.3 px at 96 px/in = 4.514 in (half-letter page, 5.5 x 8.5 in)

\paper {
  paper-width = 4.514\in
  paper-height = 11\in
  left-margin = 0\mm
  right-margin = 0\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0
  short-indent = 0
  line-width = 4.514\in
  ragged-right = ##f
  ragged-last = ##t
  ragged-bottom = ##t
  print-page-number = ##f
  tagline = ##f
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1.0) (stretchability . 0))
  #(define fonts
    (set-global-fonts
      #:roman "Times New Roman"
      #:factor (/ staff-height pt 20)))
}

\header { tagline = ##f }

\layout {
  \context {
    \Score
    \omit BarNumber
  }
  \context {
    \Staff
    \remove Time_signature_engraver
  }
  \context {
    \Lyrics
    \override LyricText.font-size = #1.0
    \override LyricHyphen.minimum-distance = #1.0
    \override LyricSpace.minimum-distance = #1.6
  }
}

%% unmetered chant, as in the TTB sources
chant = {
  \cadenzaOn
  \accidentalStyle forget
}

%% layout-only helper used by the TTB Tenor II parts (not needed for a single voice)
unisonHead = {}

%% melodyScore music words
melodyScore =
#(define-scheme-function (glob music words) (ly:music? ly:music? ly:music?)
   #{
     \score {
       <<
         \new Staff \with { \clef "treble_8" } {
           \new Voice = "mel" { << #glob #music >> }
         }
         \new Lyrics \lyricsto "mel" { #words }
       >>
       \layout { }
     }
   #})
