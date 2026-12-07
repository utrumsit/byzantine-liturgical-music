\version "2.24.0"
%% Men's choir (TTB) arrangement, approved Nov 1 2026. Arranger: Karl Schudt.
%% Troparia 1-3 for the Byzantine Catholic Wedding (Crowning) -- TTB
%%
%% SOURCES
%%   Melody (T1) and second voice (T2): gw3 wedding booklet, PDF p.32 (printed p.31), F major,
%%     "Resurrection Tone 7".  gw3's melody = MCI 2018 "Propers for the Wedding Service"
%%     (D major there) transposed up a minor third.
%%   Text: MCI 2018 ("perfect this vine"; "suffered ... reward; ... on our souls";
%%     "the joy of the Martyrs").
%%   Bass: after Deacon Woods, "Troparia for Weddings" (Rusyn Chant, 2008, F major, SATB):
%%     unison/octave intonation on "O Lord, O Lord", F pedal on the recitation, G (ii) under
%%     the half-cadence on B-flat, C pedal under the final cadence (6-4 -> V), F at the end.
%%     Woods' B-flat pedal under "look down from heaven" is replaced by an F pedal: without
%%     Woods' tenor D, the A against B-flat is too exposed in three voices.
%%   Cross-checked against MCI 2010 Wedding_propers_SATB.pdf (D major), whose harmony is the
%%     same I-IV-V frame in a fuller texture.
%%
%% Text follows MCI 2018; differences from an older parish booklet (gw3):
%%   - Trop. 2 text: "struggled" -> "suffered", "rewards" -> "reward".
%%   - Trop. 3: gw3's slurs on "con-sub-stan-tial" removed (one note per syllable, as MCI).
%%   - Trop. 1 and 2 end on F (all three voices on F3, in unison).
%%   - Trop. 3 (the last troparion) ends on D MINOR (T1 F, T2 D as in gw3, B D), leading
%%     straight into the Irmos ("Rejoice, O Isaiah", which starts on D).
%%     Cadence bass: Trin-(C) i-(A) ty(D).
%%
%% BASS REVOICING (Nov 2026, for K. Schudt's range, about A2-D4): the whole bass line was moved
%%   up from the F2/G2 octave.  F2 -> F3 throughout.  C3, A2 and B-flat 2 stay.  Where F3 or G3
%%   would now clash with or double T2, the bass was re-harmonized:
%%     - E under "look"/"pray"/"the (glory)", where T2 has G
%%     - C (V7) under single-note B-flat/G neighbours
%%     - G3 (ii) at the B-flat half-cadences
%%   "O Lord, O Lord" is now sung by all three voices in unison (it was T1=T2 with the bass an
%%   octave below, which went down to G2).
%%
%% Pitches are SOUNDING pitch (\fixed c: c = C3, c' = middle C).

\include "ttb-common.ily"

pieceName = "WED_troparia"

\header {
  title = "Troparia"
  subtitle = "For the Crowning (Wedding) Service"
  subsubtitle = "Men's choir (TTB)"
  poet = "Text: MCI (2018)"
  composer = "Tone 7"
  arranger = "arr. Karl Schudt"
  tagline = ##f
}

global = {
  \key f \major
  \chant
}

tropMark = #(define-music-function (n) (string?)
  #{ \mark \markup \bold { #n } #})

%% ==================================================================
%% TROPARION 1  "O Lord, O Lord, look down from heaven"
tropOneTenorOne = \fixed c {
  \tropMark "1"
  a4 bes( a) g( a) bes2 \bar "|"
  bes4( c') d' c' bes g c'( bes) a2 \bar "|" \break
  a4 c'2 c'4 c' c'\breve c'4 d' bes2 \bar "|"
  bes4 bes a( g) a bes a2( g) f1 \bar "||" \break
}
tropOneTenorTwo = \fixed c {
  a4 bes( a) g( a) bes2 \bar "|"            % unison with T1 (as gw3)
  g4( a) bes a g e a( g) f2 \bar "|"
  f4 a2 a4 a a\breve a4 bes g2 \bar "|"
  g4 g f( e) f g f2( e) \unisonHead f1 \bar "||"
}
tropOneBass = \fixed c {
  a4 bes( a) g( a) bes2 \bar "|"           % all three in unison (was: octave below, down to G2)
  e2 d4 f c c c2 f \bar "|"                % look(E) down(D) from(F) heav-en and(C) see(F)
  f4 f2 f4 f f\breve f4 f g2 \bar "|"     % F pedal; vine on G (ii), as Woods
  g4 c c2 c4 c c1 f \bar "||"               % which (G) | your right hand has plant- (C pedal) ed (F)
}
tropOneWords = \lyricmode {
  O Lord, __ O __ Lord,
  look __ down from heav -- en and __ see,
  and vis -- it this
  \once \override LyricText.self-alignment-X = #LEFT
  "vineyard and per" -- fect this vine
  which your right __ hand has plant -- ed.
}

%% ==================================================================
%% TROPARION 2  "O holy Martyrs"
tropTwoTenorOne = \fixed c {
  \tropMark "2"
  a4 bes( a) g( a) bes2 bes \bar "|"
  bes4 c' d'( c') bes g c' bes a2 \bar "|" \break
  a4 bes c'2 c'4 d' bes2 \bar "|"
  bes4( c') d' c' bes( g) c'( bes) a2 \bar "|" \break
  bes4 bes a( g) a( bes) a2 g f1 \bar "||" \break
}
tropTwoTenorTwo = \fixed c {
  f4 g( f) e( f) g2 g \bar "|"
  g4 a bes( a) g e a g f2 \bar "|"
  f4 g a2 a4 bes g2 \bar "|"
  g4( a) bes a g( e) a( g) f2 \bar "|"
  g4 g f( e) f( g) f2 e \unisonHead f1 \bar "||"
}
tropTwoBass = \fixed c {
  f4 c2 c c c \bar "|"                      % Woods: F, then C pedal
  e4 e f2 c4 c c c f2 \bar "|"              % you have(E) suf-(F) fered ... ly(F)
  f4 c f2 f4 f g2 \bar "|"                  % re-(C) ceived; re-ward(G, unison with T2)
  e2 d4 f c2 c f \bar "|"                   % pray(E) to(D) the(F) Lord our(C) God(F) -- as Trop. 1
  c4 c c2 c c c f1 \bar "||"                % C pedal; souls: unison F
}
tropTwoWords = \lyricmode {
  O ho -- ly __ Mar -- tyrs,
  you have suf -- fered cou -- ra -- geous -- ly
  and re -- ceived your re -- ward;
  pray __ to the Lord __ our __ God,
  to have mer -- cy __ on our souls.
}

%% ==================================================================
%% TROPARION 3  "Glory to you, O Christ our God"
tropThreeTenorOne = \fixed c {
  \tropMark "3"
  a4 a bes a g g a bes2 \bar "|"
  bes4( c') d' c' bes bes g c'( bes) a2 \bar "|" \break
  a4 c'2 c'4 d' bes2 bes \bar "|"
  bes4 bes bes bes a g a bes a2 g f1 \bar "|."
}
tropThreeTenorTwo = \fixed c {
  f4 f g f e e f g2 \bar "|"
  g4( a) bes a g g e a( g) f2 \bar "|"
  f4 a2 a4 bes g2 g \bar "|"
  g4 g g g f e f g f2 e d1 \bar "|."      % gw3: final d1 -- D-minor close into the Irmos
}
tropThreeBass = \fixed c {
  f4 f c f c c c g2 \bar "|"                % to(C); God(G, unison with T2)
  e2 d4 f c c c c2 f \bar "|"               % the(E) glo(D) ry(F) ... -- as Trop. 1
  f4 f2 f4 f g2 g \bar "|"                  % Mar-tyrs on G
  g4 g g g c c c c c2 a, d1 \bar "|."     % who pro-claimed the (G), C pedal, Trin-(C) i-(A) ty(D minor)
}
tropThreeWords = \lyricmode {
  Glo -- ry to you, O Christ our God;
  the __ glo -- ry of the A -- pos -- tles,
  the joy of the Mar -- tyrs,
  who pro -- claimed the con -- sub -- stan -- tial Trin -- i -- ty.
}

%% ==================================================================
%% whole-piece variables used by ttb-books.ily
tenorOne = { \tropOneTenorOne \tropTwoTenorOne \tropThreeTenorOne }
tenorTwo = { \tropOneTenorTwo \tropTwoTenorTwo \tropThreeTenorTwo }
bass     = { \tropOneBass  \tropTwoBass  \tropThreeBass }
words    = { \tropOneWords \tropTwoWords \tropThreeWords }

\include "ttb-books.ily"
