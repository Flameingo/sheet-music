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
}

partFour = \relative c' {
  \global
  
  c4
}

\score {
  \new Staff \with {
    instrumentName = \markup { "4. in B" \flat }
    midiInstrument = "trumpet"
  }{ \transposition bf \transpose bf c' \partFour }
  \layout {}
}