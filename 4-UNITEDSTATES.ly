\version "2.26.0"
\language "english"

#(set-global-staff-size 30)

\header {
  title = "4. UNITED STATES"
  subtitle = "Aunt Rhody"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  indent = 31\mm
  ragged-last-bottom = ##f
}

\layout {
  \context {
    \Score
    \remove "Bar_number_engraver"
  }
  \context {
    \Voice
    \consists "Melody_engraver"
    \override Stem.neutral-direction = #'()
  }
}

global = {
  \key bf \major
  \time 4/4
  \tempo "Andante" 4=84
  \set Score.rehearsalMarkFormatter = #format-mark-circle-barnumbers
  \compressEmptyMeasures
}

partFour = \relative c' {
  \global
  
  R1*4 |
  bf4 \mf f' g f | ef( f) bf,2 | 4 f' g f |
  \tempo \markup { \italic "Rall." }
  ef2 f |
  \mark \default
  \tempo \markup { \italic "A Tempo" }
  bf, f' | g d | ef bf | c f |
  bf, f' | g d | ef bf | f' bf,4( \< c8 d) |
  \mark \default
  ef4 \f d c bf | af bf ef2 | ef4 bf c bf | af bf ef2 |
  ef4 d c bf | af bf ef2 | ef4 bf c bf | af2 bf |
  \mark \default
  c2. \breathe bf4 |
  \tempo \markup { \italic "Rall." }
  af2 bf | ef1\fermata
}

\score {
  \new Staff \with {
    instrumentName = \markup { "4. in B" \flat }
    midiInstrument = "trumpet"
  }{ \transposition bf \transpose bf c' \partFour }
  \layout {}
}