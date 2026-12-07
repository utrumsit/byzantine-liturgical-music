%% lyrics-tight.ily -- optional lyric spacing for long recitatives
%% (same values as the wedding-book melody include). \include after house.ily.
\layout {
  \context {
    \Lyrics
    \override LyricHyphen.minimum-distance = #1.0
    \override LyricSpace.minimum-distance = #1.6
  }
}
