%% ttb-books.ily -- output books for a TTB piece.  \include at the END of a piece file,
%% after pieceName, global, tenorOne, tenorTwo, bass, words are defined.
%%
%% MIDI tempo: quarter = 84 (change in each \midi block).
%% Outputs (pieceName = e.g. "psalm127"):
%%   <pieceName>_ttb.pdf      full score
%%   <pieceName>_ttb.mid      full choir MIDI
%%   <pieceName>_T1.mid  _T2.mid  _B.mid          part-learning: target loud & centred, others quiet & panned
%%   <pieceName>_T1_solo.mid  _T2_solo.mid  _B_solo.mid   one voice alone


%% ---------------- full score + full MIDI ----------------
\book {
  \bookOutputName #(string-append pieceName "_ttb")
  \score {
    \new ChoirStaff <<
      \new Staff = "tenors" \with {
        instrumentName = \markup \center-column { "Tenor I" "Tenor II" }
        shortInstrumentName = \markup \center-column { "T I" "T II" }
      } <<
        \clef "treble_8"
        \new Voice = "t1" { \voiceOne << \global \tenorOne >> }
        \new Voice = "t2" { \voiceTwo << \global \tenorTwo >> }
      >>
      \new Lyrics \lyricsto "t1" \words
      \new Staff = "bass" \with {
        instrumentName = "Bass"
        shortInstrumentName = "B"
      } <<
        \clef bass
        \new Voice = "b" << \global \bass >>
      >>
    >>
    \layout { }
  }
  \score {
    <<
      \midiStaff \choirInstrument \fullVol #-0.4 << \global \tenorOne >>
      \midiStaff \choirInstrument \fullVol #0.4  << \global \tenorTwo >>
      \midiStaff \choirInstrument \fullVol #0    << \global \bass >>
    >>
    \midi { \tempo 4 = 84 }
  }
}

%% ---------------- part-learning MIDIs ----------------
\book {
  \bookOutputName #(string-append pieceName "_T1")
  \score {
    <<
      \midiStaff \choirInstrument \loudVol  #0    << \global \tenorOne >>
      \midiStaff \choirInstrument \quietVol #0.6  << \global \tenorTwo >>
      \midiStaff \choirInstrument \quietVol #-0.6 << \global \bass >>
    >>
    \midi { \tempo 4 = 84 }
  }
}
\book {
  \bookOutputName #(string-append pieceName "_T2")
  \score {
    <<
      \midiStaff \choirInstrument \quietVol #-0.6 << \global \tenorOne >>
      \midiStaff \choirInstrument \loudVol  #0    << \global \tenorTwo >>
      \midiStaff \choirInstrument \quietVol #0.6  << \global \bass >>
    >>
    \midi { \tempo 4 = 84 }
  }
}
\book {
  \bookOutputName #(string-append pieceName "_B")
  \score {
    <<
      \midiStaff \choirInstrument \quietVol #-0.6 << \global \tenorOne >>
      \midiStaff \choirInstrument \quietVol #0.6  << \global \tenorTwo >>
      \midiStaff \choirInstrument \loudVol  #0    << \global \bass >>
    >>
    \midi { \tempo 4 = 84 }
  }
}

%% ---------------- solo-part MIDIs ----------------
\book {
  \bookOutputName #(string-append pieceName "_T1_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \global \tenorOne >> \midi { \tempo 4 = 84 } }
}
\book {
  \bookOutputName #(string-append pieceName "_T2_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \global \tenorTwo >> \midi { \tempo 4 = 84 } }
}
\book {
  \bookOutputName #(string-append pieceName "_B_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \global \bass >> \midi { \tempo 4 = 84 } }
}
