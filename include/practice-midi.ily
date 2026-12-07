%% practice-midi.ily -- helpers for part-predominant practice MIDIs (LilyPond 2.24)
%% (from the approved ttb-common.ily)
%%
%% \midiStaff instrument volume pan music
%%   volume 0..1 (min and max are both set, so the balance is fixed)
%%   pan    -1 (left) .. 1 (right)

midiStaff =
#(define-music-function (instr vol pan music) (string? number? number? ly:music?)
   #{
     \new Staff \with {
       midiInstrument = #instr
       midiMinimumVolume = #vol
       midiMaximumVolume = #vol
       midiPanPosition = #pan
     } { #music }
   #})

%% choir sound used for everything
choirInstrument = "choir aahs"
loudVol  = #1.0
quietVol = #0.32
fullVol  = #0.8
