\version "2.26.0"
\language "english"

#(set-global-staff-size 30)

\header {
  title = "10. EGYPT"
  subtitle = "Haile étou"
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
  \key ef \major
  \time 4/4
  \tempo "Allegro Molto (alla breve ad lib.)" 4=160-180
  \set Score.rehearsalMarkFormatter = #format-mark-circle-barnumbers
}

% Define custom drum pitch names
drumPitchNames.tbl = #'tbl
drumPitchNames.tbml = #'tbml
drumPitchNames.tbm = #'tbm
drumPitchNames.tbmh = #'tbmh
drumPitchNames.tbh = #'tbh

% Map pitches to the 5 staff lines (bottom to top)
% Format: (name notehead-style articulation staff-position)
#(define temple-blocks-style
   '((tbl default #f -4)   ; Bottom line (E4) - Lowest
     (tbml default #f -2)   ; 2nd line (G4)
     (tbm default #f  0)   ; Middle line (B4)
     (tbmh default #f  2)   ; 4th line (D5)
     (tbh default #f  4)) ; Top line (F5) - Highest
)

% Create a visual legend/key markup
blockLegend = \markup {
  \score {
    \new DrumStaff \with {
      drumStyleTable = #(alist->hash-table temple-blocks-style)
      \remove "Time_signature_engraver"
      \remove "Bar_engraver"
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    } {
      \drummode {
        \override TextScript.font-size = #-1
        tbl^"Low" tbml tbm tbmh tbh^"High"
      }
    }
    \layout { ragged-right = ##t indent = 0 }
  }
}

partBlocks = \drummode {
  \global
  
  \bar ".|:"
  \repeat unfold 7 { \volta 1 {<> ^\markup \normal-text \small \italic "with drumsticks" \p} tbm4 tbh tbm tbh |} tbm tbh <tbm tbh> r |
  \bar ":|.|:" \mark \default
  \repeat unfold 3 { \volta 1 \mf r8 tbh4 8 tbm4 tbh |} 4 4 tbm r |
  \repeat unfold 3 { r8 tbh4 8 tbm4 tbh |} 4 tbm tbh r |
  \bar ":|." \mark \default
  <tbm tbh>4 \f r4 r2 | r1 | 4 r4 r2 | r1 | 4 r4 r2 | 4 r4 r2 | 4 r4 4 r4 |
  r8 4 8 4 r4 |
  \mark \default
  \repeat unfold 7 { \volta 1 \mf tbm tbh tbm tbh |} tbm tbh r8 <tbm tbh>4 \ff 8 | 4 r4 r2 |
  \bar "|."
}

\blockLegend
\score {
  \new DrumStaff \with {
    instrumentName = \markup { "Temple Blocks" }
    drumStyleTable = #(alist->hash-table temple-blocks-style)
  }{ \partBlocks }
  \layout {}
}