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
drumPitchNames.jbl = #'jbl
drumPitchNames.jbml = #'jbml
drumPitchNames.jbm = #'jbm
drumPitchNames.jbmh = #'jbmh
drumPitchNames.jbh = #'jbh

% Map pitches to the 5 staff lines (bottom to top)
% Format: (name notehead-style articulation staff-position)
#(define jungle-blocks-style
   '((jbl default #f -4)   ; Bottom line (E4) - Lowest
     (jbml default #f -2)   ; 2nd line (G4)
     (jbm default #f  0)   ; Middle line (B4)
     (jbmh default #f  2)   ; 4th line (D5)
     (jbh default #f  4)) ; Top line (F5) - Highest
)

% Create a visual legend/key markup
blockLegend = \markup {
  \score {
    \new DrumStaff \with {
      drumStyleTable = #(alist->hash-table jungle-blocks-style)
      \remove "Time_signature_engraver"
      \remove "Bar_engraver"
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    } {
      \drummode {
        \override TextScript.font-size = #-1
        jbl^"Low" jbml jbm jbmh jbh^"High"
      }
    }
    \layout { ragged-right = ##t indent = 0 }
  }
}

partBlocks = \drummode {
  \global
  
  \bar ".|:"
  \repeat unfold 7 { \volta 1 {<> ^\markup \normal-text \small \italic "with drumsticks" \p} jbm4 jbh jbm jbh |} jbm jbh <jbm jbh> r |
  \bar ":|.|:" \mark \default
  \repeat unfold 3 { \volta 1 \mf r8 jbh4 8 jbm4 jbh |} 4 4 jbm r |
  \repeat unfold 3 { r8 jbh4 8 jbm4 jbh |} 4 jbm jbh r |
  \bar ":|." \mark \default
  <jbm jbh>4 \f r4 r2 | r1 | 4 r4 r2 | r1 | 4 r4 r2 | 4 r4 r2 | 4 r4 4 r4 |
  r8 4 8 4 r4 |
  \mark \default
  \repeat unfold 7 { \volta 1 \mf jbm jbh jbm jbh |} jbm jbh r8 <jbm jbh>4 \ff 8 | 4 r4 r2 |
  \bar "|."
}

\blockLegend
\score {
  \new DrumStaff \with {
    instrumentName = \markup { "Jungle Blocks" }
    drumStyleTable = #(alist->hash-table jungle-blocks-style)
  }{ \partBlocks }
  \layout {}
}