%% house.ily -- K. Schudt house style (LilyPond 2.24)
%% Paper and layout settings shared by every score in this repo.
%% Values match the approved wedding TTB include (ttb/ttb-common.ily, Nov 2026):
%%   US letter, 0.6in top/bottom, 0.7in sides, no bar numbers, Merge_rests_engraver.
%% Unmetered chant settings live in chant.ily; practice-MIDI helpers in practice-midi.ily.

#(ly:set-option 'midi-extension "mid")

\paper {
  #(set-paper-size "letter")
  top-margin = 0.6\in
  bottom-margin = 0.6\in
  left-margin = 0.7\in
  right-margin = 0.7\in
  ragged-last-bottom = ##t
  system-system-spacing.basic-distance = #14
}

\layout {
  \context {
    \Score
    \omit BarNumber
  }
  \context {
    \Voice
    \consists Merge_rests_engraver
  }
}
