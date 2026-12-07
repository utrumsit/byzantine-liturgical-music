\version "2.24.0"
%% Men's choir (TTB) arrangement, approved Nov 1 2026. Arranger: Karl Schudt.
%% Irmos "Rejoice, O Isaiah" (Dance of Isaiah) for the Crowning Service -- TTB
%%
%% SOURCES
%%   Melody (T1) and second voice (T2): gw3 wedding booklet, PDF p.32 (printed p.31),
%%     "Irmos, Tone 5", F major with the final on D.  Melody = MCI 2018 Wedding_propers.pdf p.4.
%%   Text: MCI 2018.
%%   Bass: new (Woods' Irmos deliberately not used).  Plain functional bass:
%%     D (D minor) at "Rejoice", "Emmanuel", "He is", "extolling him", "Virgin"; A under the
%%     melody's E with T2's C-sharp (A major -> D); C / F / B-flat elsewhere.
%%
%% Text follows MCI 2018; differences from an older parish booklet (gw3):
%%   - "The (Virgin)": gw3 melody has A (T2 F); MCI 2018 has B-flat.  We follow MCI: B-flat over G.
%%   - "with child" and "his name": gw3 T2 has D-sharp under the melody's F-sharp.  Changed to
%%     D natural (F-sharp/D = a plain D-major sound over the bass D).  Restore with dis if wanted.
%%   - Kept gw3's T2 C-sharps ("Em-ma-nu-el", "ex-tol-ling", "al-so praise the Vir-gin").
%%     NB: in gw3 the C-sharps at "praise" and "the Vir-gin" are not printed again; they carry
%%     over from "al-so" because gw3's cadenza is one long measure.  Read here as C-sharp.
%%
%% Pitches are SOUNDING pitch (\fixed c: c = C3, c' = middle C).

\include "ttb-common.ily"

pieceName = "WED_irmos-rejoice-o-isaiah"

\header {
  title = "Irmos: Rejoice, O Isaiah"
  subtitle = "For the Crowning (Wedding) Service"
  subsubtitle = "Men's choir (TTB)"
  poet = "Text: MCI (2018)"
  composer = "Irmos, Tone 5"
  arranger = "arr. Karl Schudt"
  tagline = ##f
}

global = {
  \key f \major
  \chant
}

%% ------------------------------------------------------------------
%% TENOR I -- melody (gw3 / MCI 2018)
tenorOne = \fixed c {
  d2 a a4( g) a( bes) c'2( bes) a2 \bar "|"                    % Re-joice, O I-sai-ah!
  bes4 c'2( bes) a4( g) bes2( a) g4( fis) g2 \bar "|" \break    % The Vir-gin was with child
  e4 e f g2. f4 a2.( g4 f2) e2 d \bar "|" \break               % and bore a Son, Em-ma-nu-el.
  d2( a) a2( g4 a) bes2 a4( bes) c'2 \bar "|" \break            % He is God and man:
  d'2 c' bes a g4( fis) g2 \bar "|"                             % O-ri-ent is his name.
  g2 g4( f) a2.( g4 f2) e d \bar "|" \break                     % By ex-tol-ling him,
  a2( g) f4( e) d2 e4( f g) a g( f e f) d1 \bar "|."            % we al-so praise the Vir-gin.
}

%% ------------------------------------------------------------------
%% TENOR II -- gw3's second voice (mostly a third below)
tenorTwo = \fixed c {
  d2 f f4( e) f( g) a2( g) f2 \bar "|"
  g4 a2( g) f4( e) g2( f) e4( d) e2 \bar "|"                    % gw3: "The" F; "with" D-sharp
  c4 c d e2. d4 f2.( e4 d2) cis2 d \bar "|"
  d2( f) f2( e4 f) g2 f4( g) a2 \bar "|"
  bes2 a g f e4( d) e2 \bar "|"                                 % gw3: "his" D-sharp
  e2 e4( d) f2.( e4 d2) cis2 d \bar "|"
  f2( e) d4( cis) d2 cis4( d e) f e( d cis d) \unisonHead d1 \bar "|."
}

%% ------------------------------------------------------------------
%% BASS -- new, simple
bass = \fixed c {
  d2 d c f f c f \bar "|"            % Re- joice, O I- sai- -ah!
  c4 f2 c c c f c4 d c2 \bar "|"     % The Vir- -gin was- with- child  (C, not low G: Karl)
  c4 a, d c2. d4 d1. a,2 d \bar "|"      % and bore a Son, Em- ma- nu- el.
  d1 d bes,2 f f \bar "|"            % He is God and man:
  bes,2 f g, f c4 d c2 \bar "|"      % O- ri- ent is his name.
  c2 c4 d d1. a,2 d \bar "|"         % By ex- tol- ling him,
  d1 d4 a, d2 a,4 d c f c d a, d d1 \bar "|."   % we al- so praise the Vir- gin.
}

%% ------------------------------------------------------------------
%% WORDS (MCI 2018), aligned to Tenor I
words = \lyricmode {
  Re -- joice, O __ I -- sai -- ah!
  The Vir -- gin __ was __ with __ child
  and bore a Son, Em -- ma -- nu -- el.
  He __ is __ God and __ man:
  O -- ri -- ent is his __ name.
  By ex -- tol -- ling him,
  we __ al -- so praise __ the Vir -- gin.
}

\include "ttb-books.ily"
