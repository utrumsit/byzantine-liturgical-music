%% ttb-common.ily -- shared settings for K. Schudt's TTB arrangements (LilyPond 2.24)
%% Approved Nov 1 2026 for the wedding pieces; now assembled from the shared includes,
%% with identical settings.  \include this from each TTB piece file.
%%
%% Each piece file defines:
%%   pieceName     output base name
%%   global        key etc. (use \chant for unmetered pieces)
%%   tenorOne      T1 = melody            (sounding pitch; shown on treble_8 staff)
%%   tenorTwo      T2 = second voice
%%   bass          B  = bass
%%   words         lyrics, aligned to T1
%% and then \include "ttb-books.ily" at the end.

\include "house.ily"
\include "chant.ily"
\include "practice-midi.ily"
