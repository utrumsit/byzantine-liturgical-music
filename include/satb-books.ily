%% satb-books.ily -- output books for an SATB piece on two staves (SA / TB), LilyPond 2.24.
%% \include at the END of a piece file (after house.ily [+ chant.ily] and practice-midi.ily),
%% once these are defined:
%%   pieceName   output base name, e.g. "C-12_communion-pentecost"
%%   global      key, \chant or \time, etc.
%%   soprano alto tenor bass   the four voices (any pitch entry mode)
%%   words       lyrics aligned to the soprano
%% Optional:
%%   wordsTwo    a second lyric line under the soprano (e.g. Slavonic, or verse 2)
%%   wordsThree  a third lyric line under the soprano
%%   lowerWords  lyrics aligned to the bass, printed under the TB staff
%%   midiTempo   e.g.  midiTempo = { \tempo 4 = 80 }   (default 4 = 84)
%%
%% Outputs (pieceName = P):
%%   P.pdf  P.mid                  full score and full-choir MIDI
%%   P_S.mid P_A.mid P_T.mid P_B.mid
%%                                 part-learning MIDIs: target part loud and centred,
%%                                 the other three quiet and panned
%%   P_S_solo.mid ... P_B_solo.mid one part alone

#(define (satb-optional-lyrics sym voice)
   (if (defined? sym)
       #{ \new Lyrics \lyricsto #voice { $(eval sym (current-module)) } #}
       (make-music 'SequentialMusic 'elements '())))

satbTempo = #(if (defined? 'midiTempo) midiTempo #{ \tempo 4 = 84 #})
satbWordsTwo = #(satb-optional-lyrics 'wordsTwo "soprano")
satbWordsThree = #(satb-optional-lyrics 'wordsThree "soprano")
satbLowerWords = #(satb-optional-lyrics 'lowerWords "bass")

satbS = { \global \soprano }
satbA = { \global \alto }
satbT = { \global \tenor }
satbB = { \global \bass }

%% ---------------- full score + full MIDI ----------------
\book {
  \bookOutputName #pieceName
  \score {
    \new ChoirStaff <<
      \new Staff = "sa" <<
        \clef treble
        \new Voice = "soprano" { \voiceOne \satbS }
        \new Voice = "alto" { \voiceTwo \satbA }
      >>
      \new Lyrics \lyricsto "soprano" \words
      \satbWordsTwo
      \satbWordsThree
      \new Staff = "tb" <<
        \clef bass
        \new Voice = "tenor" { \voiceOne \satbT }
        \new Voice = "bass" { \voiceTwo \satbB }
      >>
      \satbLowerWords
    >>
    \layout { }
  }
  \score {
    <<
      \midiStaff \choirInstrument \fullVol #-0.5 << \satbTempo \satbS >>
      \midiStaff \choirInstrument \fullVol #-0.2 \satbA
      \midiStaff \choirInstrument \fullVol #0.2  \satbT
      \midiStaff \choirInstrument \fullVol #0.5  \satbB
    >>
    \midi { }
  }
}

%% ---------------- part-learning MIDIs ----------------
\book {
  \bookOutputName #(string-append pieceName "_S")
  \score {
    <<
      \midiStaff \choirInstrument \loudVol  #0    << \satbTempo \satbS >>
      \midiStaff \choirInstrument \quietVol #-0.2 \satbA
      \midiStaff \choirInstrument \quietVol #0.2 \satbT
      \midiStaff \choirInstrument \quietVol #0.6 \satbB
    >>
    \midi { }
  }
}
\book {
  \bookOutputName #(string-append pieceName "_A")
  \score {
    <<
      \midiStaff \choirInstrument \quietVol #-0.6 << \satbTempo \satbS >>
      \midiStaff \choirInstrument \loudVol  #0    \satbA
      \midiStaff \choirInstrument \quietVol #0.2 \satbT
      \midiStaff \choirInstrument \quietVol #0.6 \satbB
    >>
    \midi { }
  }
}
\book {
  \bookOutputName #(string-append pieceName "_T")
  \score {
    <<
      \midiStaff \choirInstrument \quietVol #-0.6 << \satbTempo \satbS >>
      \midiStaff \choirInstrument \quietVol #-0.2 \satbA
      \midiStaff \choirInstrument \loudVol  #0    \satbT
      \midiStaff \choirInstrument \quietVol #0.6 \satbB
    >>
    \midi { }
  }
}
\book {
  \bookOutputName #(string-append pieceName "_B")
  \score {
    <<
      \midiStaff \choirInstrument \quietVol #-0.6 << \satbTempo \satbS >>
      \midiStaff \choirInstrument \quietVol #-0.2 \satbA
      \midiStaff \choirInstrument \quietVol #0.2 \satbT
      \midiStaff \choirInstrument \loudVol  #0    \satbB
    >>
    \midi { }
  }
}

%% ---------------- solo-part MIDIs ----------------
\book {
  \bookOutputName #(string-append pieceName "_S_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \satbTempo \satbS >> \midi { } }
}
\book {
  \bookOutputName #(string-append pieceName "_A_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \satbTempo \satbA >> \midi { } }
}
\book {
  \bookOutputName #(string-append pieceName "_T_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \satbTempo \satbT >> \midi { } }
}
\book {
  \bookOutputName #(string-append pieceName "_B_solo")
  \score { \midiStaff \choirInstrument \loudVol #0 << \satbTempo \satbB >> \midi { } }
}
