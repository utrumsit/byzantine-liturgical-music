%% chant.ily -- unmetered chant / prostopinije conventions (LilyPond 2.24)
%%   * no time signature; bar lines placed by hand only
%%       \phraseBar  = \bar "|"   at phrase ends
%%       \sectionBar = \bar "||"  at section ends;  \bar "|." at the very end
%%   * \chant = \cadenzaOn + \accidentalStyle forget  (Karl's accidental style:
%%     accidentals never carry across a long cadenza "measure")
%%   * reciting tone = plain repeated notes, one syllable each (no breves) for new work
%%   * melody = top voice; in TTB the melody is Tenor I at sounding pitch on treble_8

\layout {
  \context {
    \Staff
    \remove Time_signature_engraver
  }
}

chant = {
  \cadenzaOn
  \accidentalStyle forget
}

phraseBar = \bar "|"
sectionBar = \bar "||"

%% put before a lower-voice note that is in unison with the upper voice and would
%% otherwise print as two heads side by side (whole notes); layout only
unisonHead = \once \override NoteColumn.ignore-collision = ##t
