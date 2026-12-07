\version "2.24.0"
%% Men's choir (TTB) arrangement, approved Nov 1 2026. Arranger: Karl Schudt.
%% Psalm 127 for the Byzantine Catholic Wedding (Crowning) -- TTB
%%
%% SOURCES
%%   Melody (T1) and second voice (T2): gw3 wedding booklet (11 January 2025),
%%     PDF p.4 (printed p.3), "Resurrection Tone 7".  gw3 = MCI 2004 WeddingService.pdf
%%     melody & pointing, with a second voice in diatonic thirds below.
%%   Text: MCI "Propers for the Wedding Service" (rev. 06/03/2018).  The words are the same as
%%     gw3; only punctuation differs (e.g. "life." for gw3 "life!").
%%   "On Israel, peace" is sung ONCE, using gw3's second (final) phrase, which is also
%%     the MCI 2018 ending: bes a(g) a(bes) a2(g) f1.
%%   NOTE: MCI 2018 points the psalm differently (longer recitations, e.g. "your wife, like a
%%     fruitful vine in the heart of | your house"); we keep gw3's pointing, as the parish sings it.
%%   No refrains between verses (parish practice).
%%   Bass: raised an octave (F3 pedal, C3 under the dominant, G3 under the mid-cadence) so it sits
%%     in the A2-D4 range, tight under the tenors.  Final chord is a unison F (as in Troparion 1).
%%   Bass (orig): new, K. Schudt style -- F pedal on the recitation, C under the cadential
%%     6-4 / dominant, G (ii) under the mid-cadence on B-flat.  Same formula every verse.
%%
%% Pitches are SOUNDING pitch (\fixed c: c = C3, c' = middle C).  Tenors on a treble_8 staff.

\include "ttb-common.ily"

pieceName = "WED_psalm-127"

\header {
  title = "Psalm 127"
  subtitle = "For the Crowning (Wedding) Service"
  subsubtitle = "Men's choir (TTB)"
  poet = "Text: MCI (2018)"
  composer = "Tone 7 troparion melody"
  arranger = "arr. Karl Schudt"
  tagline = ##f
}

global = {
  \key f \major
  \chant
}

%% ------------------------------------------------------------------
%% TENOR I -- melody (gw3 / MCI)
tenorOne = \fixed c {
  % v1
  a4 bes a g g g g a bes2 \bar "|"
  bes4( c') d'( c') bes( g) c'( bes) a2 \bar "|" \break
  % v2  (breve = "of your hands")
  a4 bes c'2 c'4 c'\breve c'4 d' bes2 \bar "|"
  bes4 bes c' d'( c') bes g c'( bes) a2 \bar "|" \break
  % v3
  a4 c'2 c'4 c' c' d' bes2 \bar "|"
  bes4 c' d'( c') bes( g) c'( bes) a2 \bar "|" \break
  % v4
  a4 c'2 c'4 c' c' c' d' bes2 bes \bar "|"
  bes4( c') d'( c') bes( g) c'( bes) a2 \bar "|" \break
  % v5
  a4 c'2 c'4 c' d' bes2 \bar "|"
  bes4( c') d'( c') bes( g) c' bes a2 \bar "|" \break
  % v6
  a4 bes c'2 c'4 c' d' bes2 bes \bar "|"
  bes4 c' d'( c') bes( g) c'( bes) a2 \bar "|" \break
  % v7
  a4 bes c'2 c'4 c' d' bes2 bes \bar "|"
  bes4 c' d'( c') bes g c' bes a2 \bar "|" \break
  % ending, sung once
  bes4 a( g) a( bes) a2( g) f1 \bar "|."
}

%% ------------------------------------------------------------------
%% TENOR II -- gw3's second voice (thirds below; ends on C under the final F)
tenorTwo = \fixed c {
  % v1
  f4 g f e e e e f g2 \bar "|"
  g4( a) bes( a) g( e) a( g) f2 \bar "|"
  % v2
  f4 g a2 a4 a\breve a4 bes g2 \bar "|"
  g4 g a bes( a) g e a( g) f2 \bar "|"
  % v3
  f4 a2 a4 a a bes g2 \bar "|"
  g4 a bes( a) g( e) a( g) f2 \bar "|"
  % v4
  f4 a2 a4 a a a bes g2 g \bar "|"
  g4( a) bes( a) g( e) a( g) f2 \bar "|"
  % v5
  f4 a2 a4 a bes g2 \bar "|"
  g4( a) bes( a) g( e) a g f2 \bar "|"
  % v6
  f4 g a2 a4 a bes g2 g \bar "|"
  g4 a bes( a) g( e) a( g) f2 \bar "|"
  % v7
  f4 g a2 a4 a bes g2 g \bar "|"
  g4 a bes( a) g e a g f2 \bar "|"
  % ending
  g4 f( e) f( g) f2( e) f1 \bar "|."
}

%% ------------------------------------------------------------------
%% BASS -- Tone 7 psalm formula
%%   Phrase A (intonation + recitation, ends on B-flat):  F pedal ... G under the final B-flat
%%            (v1 only: C under the recitation on G "are those who fear the")
%%   Phrase B (cadence to A):  F pedal; C from the first B-flat after the high D
%%            (cadential 6-4 -> V7), F on the final.
bass = \fixed c {
  % v1  O bless-ed are those who fear the Lord, | and walk in his ways.
  f4 g4 f4 c4 c4 c4 c4 c4 g2 \bar "|"
  g4 f4 f2 c2 c2 f2 \bar "|"
  % v2  By the la-bor [of your hands] you shall eat. | You will be hap-py and pros-per;
  f4 g4 f2 f4 f\breve f4 f4 g2 \bar "|"
  g4 g4 f4 f2 c4 c4 c2 f2 \bar "|"
  % v3  your wife, like a fruit-ful vine | in the heart of your house;
  f4 f2 f4 f4 f4 f4 g2 \bar "|"
  g4 f4 f2 c2 c2 f2 \bar "|"
  % v4  your chil-dren, like shoots of the ol-ive | a-round your ta-ble.
  f4 f2 f4 f4 f4 f4 f4 g2 g2 \bar "|"
  g4 f4 f2 c2 c2 f2 \bar "|"
  % v5  In-deed, thus shall be blessed | the man who serves the Lord.
  f4 f2 f4 f4 f4 g2 \bar "|"
  g4 f4 f2 c2 c4 c4 f2 \bar "|"
  % v6  May the Lord bless you from Zi-on | all the days of your life.
  f4 g4 f2 f4 f4 f4 g2 g2 \bar "|"
  g4 f4 f2 c2 c2 f2 \bar "|"
  % v7  May you see your chil-dren's chil-dren | in a hap-py Je-ru-sa-lem.
  f4 g4 f2 f4 f4 f4 g2 g2 \bar "|"
  g4 f4 f2 c4 c4 c4 c4 f2 \bar "|"
  % On Is-ra-el, peace.
  c4 f4 c4 f4 g4 c2 c2 f1 \bar "|."
}

%% ------------------------------------------------------------------
%% WORDS (MCI 2018), aligned to Tenor I
words = \lyricmode {
  O bless -- ed are those who fear the Lord,
  and __ walk __ in __ his __ ways.

  By the la -- bor
  \once \override LyricText.self-alignment-X = #LEFT
  "of your hands" you shall eat.
  You will be hap -- py and pros -- per;

  your wife, like a fruit -- ful vine
  in the heart __ of __ your __ house;

  your chil -- dren, like shoots of the ol -- ive
  a -- round __ your __ ta -- ble.

  In -- deed, thus shall be blessed
  the __ man __ who __ serves the Lord.

  May the Lord bless you from Zi -- on
  all the days __ of __ your __ life.

  May you see your chil -- dren's chil -- dren
  in a hap -- py Je -- ru -- sa -- lem.

  On Is -- ra -- el, __ peace.
}

\include "ttb-books.ily"
