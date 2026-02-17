%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.177"
  source = "https://s9.imslp.org/files/imglnks/usimg/c/c4/IMSLP626983-PMLP482127-Sonata_K._177_(as_L._364).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . -1) (0 . -1) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . -1) (0 . -1) (0 . 0)) \etc
slurShapeE = \shape #'((0 . -1) (0 . 0.5) (0 . 0.5) (0 . -1)) \etc
slurShapeF = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeH = \shape #'((0 . -1) (0 . 0.25) (0 . 0.25) (0 . -1)) \etc

beamPositionsA = \once \override Beam.positions = #'(3 . 3.25)
beamPositionsB = \once \override Beam.positions = #'(-1 . -1.25)
beamPositionsC = \once \override Beam.positions = #'(-2 . -2.25)
beamPositionsD = \once \override Beam.positions = #'(-3 . -3.25)
beamPositionsE = \once \override Beam.positions = #'(2.25 . 2)
beamPositionsF = \once \override Beam.positions = #'(-2.25 . -2)

moveTrillA = \offset Y-offset 0.4 \etc
moveTrillB = \offset Y-offset -0.4 \etc
moveTrillC = \offset Y-offset -0.2 \etc

%
% Music
%

global = {
  \time 2/2
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r4 <d'' fs>8( <e g>  <fs a>4-.) <e g>-. |
    <d fs>4-. e8(\prall d)  e4-.( e-. |
    e4-.) <d fs>8( <e g>  <fs a>4-.) <e g>-. |
    <d fs>4-. e8(\prall d)  e4-.( e-. |
    e4-.)  d8( e  fs4 g |
    \voiceOne fs4 e8 d  cs4 d |
    \oneVoice <a e'>4) d8( e  fs4 g |
    \voiceOne fs4 e8 d  cs4 d |
    
    \barNumberCheck 9
    \oneVoice <a e'>4) <a a'>-.( <b a'>-. <cs a'>-.) |
    <d a'>4( <e g>  fs g8 e |
    d4 a')  a4.-\slurShapeA (\trill g16 a |
    b8 d, g b, \afterGrace 15/16 e2-\insideSlur \trill { d16 e } |
    d4) a'-. <gs a>-. <fs a>-. |
    \osp #'(-1 . 0.5) <e a>4( <d b'> \voiceOne cs' d) |
    \acciaccatura { d8 } \tuplet 3/2 { cs b a } \oneVoice a4-.( <gs a>-.
      <fs a>-.) |
    \osp #'(-1 . 0.5) <e a>4( <d b'> \voiceOne cs' d) |
    
    \barNumberCheck 17
    \acciaccatura { d8 } \tuplet 3/2 { cs b a } \oneVoice cs4( a fs |
    ds4 b) a4.(\trill gs16 a |
    gs4) \tuplet 3/2 { e'8( d! b } cs4-.) <d e>-- |
    cs4-- \tupletOff \tuplet 3/2 { e8( d b } cs4-.) <d e>-- |
    cs4-- \tuplet 3/2 { e8( d b } cs4-.) <d e>-- |
    cs4-- a' \appoggiatura { gs8 } fs4 \appoggiatura { e8 } d4 |
    cs16-\slurShapeB ( b a4 b8  b4.-\insideSlur \trill \beamPositionsA a16 b |
    \tuplet 3/2 { a8 gs' b } a2 cs,4) |
    
    \barNumberCheck 25
    \tuplet 3/2 { d8( gs b } a2 d,4) |
    \tuplet 3/2 { e8( gs b } a2 e4) |
    fs4.-\slurShapeC ( gs16 a  b,4. cs16 d |
    a4. b8  b4.-\insideSlur \trill \beamPositionsA a16 b |
    cs4) a' \appoggiatura { gs8 } fs4 \appoggiatura { e8 } d4 |
    cs16-\slurShapeD ( b a4 b8  b4.-\insideSlur \trill \beamPositionsA a16 b |
    cs4) a' \appoggiatura { gs8 } fs4 \appoggiatura { e8 } d4 |
    \tuplet 3/2 { cs8-\slurShapeE ( b a  gs[ fs e] } b'4.-\insideSlur \trill
      \beamPositionsA a16 b |
    
    \barNumberCheck 33
    a4) r r2 |
  }
  \repeat volta 2 {
    \osp #'(2.5 . 0) a4( cs8 d e4) e-. |
    e4-. e-. e-. e-. |
    e4 e8( fs g4) g-.( |
    g4-. g-. g-. g-.) |
    \beamPositionsB g16( fs e4.) \acciaccatura { fs8 } \beamPositionsC e16(
      d cs4. |
    d4) b'-.( <a b>-. <g b>-. |
    \addStaccato {
      <fs b>4 <e b'> <ds b'> <c b'> |
      
      \barNumberCheck 41
      <b b'>4) a'( <g a> <fs a> |
      <e a>4 <d! a'> <cs! a'> <b a'> |
      <a a'>4) g'( <fs g> <e g> |
      <d g>4 <cs g'> <b g'> <a g'>) |
    }
    \voiceOne g'16( fs e4.) \oneVoice \beamPositionsC e16( d cs4.) |
    \beamPositionsD cs16( b a4.) \acciaccatura { a8 } \beamPositionsE
      g16-\slurShapeF ( fs e4.) |
    \voiceOne a1 |
    \oneVoice \osp #'(2.5 . 0) fs4( d') \osp #'(2.5 . 0) e,( d') |
    
    \barNumberCheck 49
    \acciaccatura { d8 } \tuplet 3/2 { cs( b a } g4-.) \voiceOne a2 |
    \oneVoice \osp #'(2.5 . 0) fs4( d') \osp #'(2.5 . 0) e,( d') |
    \acciaccatura { d8 } \tuplet 3/2 { cs( b a) } <cs e>4( <d fs> <e g> |
    <fs a>4) c-. \grace{ b16( } b4)(\trill a) |
    b4( g') \osp #'(2.5 . 0) a,( g') |
    \acciaccatura { g8 } \tuplet 3/2 { fs( e d } c4-.) \voiceOne d2 |
    \oneVoice b4( g') \osp #'(2.5 . 0) a,( g') |
    \acciaccatura { g8 } \tuplet 3/2 { fs( e d) } <fs a>4( <g b> <e cs'!> |
    
    \barNumberCheck 57
    \override Parentheses.font-size = #-3
    \tuplet 3/2 { <\parenthesize d d'>8 a' fs } d2 cs4 |
    d4-.) \tuplet 3/2 { a'8( g e } fs4-.) <g a>-- |
    fs4-- \tuplet 3/2 { a,8( g e } fs4-.) <g a>-- |
    fs4-- \tuplet 3/2 { a'8( g e } fs4-.) <g a>-- |
    fs4-- \tuplet 3/2 { a,8( g e } fs4-.) <g a>-- |
    fs4-- \tuplet 3/2 { d'8( c a } b4-.) <c d>-- |
    b4-- b' \appoggiatura { a8 } g4 \appoggiatura { fs8 } e4 |
    d4. e8  e4.\trill \beamPositionsF d16 e |
    
    \barNumberCheck 65
    d4 d' \appoggiatura { cs8 } b4 \appoggiatura { a8 } g4 |
    fs16-\slurShapeG ( e d4 e8  e4.-\insideSlur \trill \beamPositionsF d16 e |
    fs4) d' \appoggiatura { cs8 } b4 \appoggiatura { a8 } g4 |
    \tuplet 3/2 { fs8-\slurShapeH ( e d  cs[ b a] } e'4.-\insideSlur \trill
      \beamPositionsF d16 e |
    d4) r r2 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*5 |
    \voiceFour a'1~ |
    \hideNoteHead a4 s2. |
    a1~ |
    
    \barNumberCheck 9
    \hideNoteHead a4 s2. |
    s1*4 |
    s2 e'2~ |
    e4 s2. |
    % bear two, tie in an urtext
    s2 e2~ |
    
    \barNumberCheck 17
    e4 s2. |
    s1*7 |
    
    \barNumberCheck 25
    s1*8 |
    
    \barNumberCheck 33
    s1 |
  }
  \repeat volta 2 {
    s1*7 |
    
    \barNumberCheck 41
    s1*4 |
    g,4 s2. |
    s1 |
    fs4( g) \grace { fs16( } fs4)(-\moveTrillB \trill e) |
    s1 |
    
    \barNumberCheck 49
    s2 \grace { fs16( } fs4)(-\moveTrillB \trill e) |
    s1*4 |
    s2 \grace { b'16( } b4)(-\moveTrillC \trill a) |
    s1*2 |
    
    \barNumberCheck 57
    s1*8 |
    
    \barNumberCheck 65
    s1*5
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1*16 |
    
    \barNumberCheck 17
    s1*3 |
    \clef treble \voiceThree a'4( gs) s2 |
    a4( gs) s2 |
    s1*3 |
    
    \barNumberCheck 25
    s1*8 |
    
    \barNumberCheck 33
    s1 |
  }
  \repeat volta 2 {
    s1*4 |
    cs2 r |
    s1*2 |
    
    \barNumberCheck 41
    s1*6 |
    \clef bass d,4( e) \grace { d16( } d4)(-\moveTrillA \trill cs) |
    d2 d |
    
    \barNumberCheck 49
    e4 e-. \grace { d16( } d4)(-\moveTrillA \trill cs) |
    d2 d |
    s1 |
    s4 \clef treble a'-. \grace { g16( } g4)(\trill fs) |
    g2 g |
    r4 a-. \grace { g16( } g4)(\trill fs) |
    g2 g |
    s1 |
    
    \barNumberCheck 57
    s1*6 |
    \clef bass d4-- s2. |
    s1 |
    
    \barNumberCheck 65
    s1*5 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    <d, d'>4 r r2 |
    \addStaccato {
      % 1st beat, quarter note rest is missing in the source, and measure 4
      r4 a''' a( a |
      a4) r r2 |
      r4 a a( a |
    }
    a4-.) fs8( e  d4 cs |
    d4) a-. a-.( a-. |
    a4-.) fs'8( e  d4 cs |
    d4) a-. a-.( a-. |
    
    \barNumberCheck 9
    a4-.) fs( g a |
    b4 cs d e |
    fs4) fs-.( fs-.) fs( |
    g4 g, a a, |
    d2) r4 \clef treble d''( |
    cs4 b a gs |
    a2) r4 d( |
    cs4 b a gs |
    
    \barNumberCheck 17
    a4) r r2 |
    r4 \clef bass <a, b ds> q q |
    <e e'>2 r4 \clef treble <e' gs>-- |
    \voiceTwo e2 \oneVoice r4 <e gs>-- |
    \voiceTwo e2 \oneVoice r4 <e gs>-- |
    a4 cs,( d fs |
    e4) e( \clef bass e,) e( |
    <a cs>4) q-.( q-. q-.) |
    
    \barNumberCheck 25
    \addStaccato {
      <b d>4( q q q) |
      <cs e>4( q q q) |
    }
    <d fs>4-.( q-. q-.) q( |
    e4) e( e,) e( |
    a4) cs( d fs |
    e4) e( e,) e( |
    a4) cs,( d fs |
    e4) \osp #'(0 . 2.5) e( e,) e |
    
    \barNumberCheck 33
    <a a'>4 r r2 |
  }
  \repeat volta 2 {
    q4 r r \clef treble <g'' b>-.( |
    <fs as>4-. <g b>-. <fs as>-. <g b>-. |
    <fs as>4-.) r r <b d>-.( |
    <as cs>4-. <b d>-. <as cs>-. <b d>-.) |
    \voiceTwo as4-.( as-. as-.) as( |
    \oneVoice b2) r4 e( |
    ds4 c b a |
    
    \barNumberCheck 41
    g4) r r d'!( |
    cs!4 b a g |
    fs4) r r cs'( |
    b4 a g fs |
    e4) <e g>-.( q-. q-.) |
    \clef bass <a, e' g>4-.( q-. <a e'>-.) a-. |
    \voiceTwo a1 |
    a4( gs) a( gs) |
    
    \barNumberCheck 49
    a2 a |
    a4( gs) a( gs) |
    \oneVoice a4-. g!( fs e |
    d4) \clef treble \voiceTwo d' d2 |
    d4( cs) d( cs) |
    d1 |
    d4( cs) d( cs) |
    \oneVoice d4-. \clef bass c( b g |
    
    \barNumberCheck 57
    fs4 g a a, |
    d4-.) \clef treble <cs' e>( d-.) <cs e>-- |
    d4-- <cs e>( d-.) <cs e>-- |
    d4-- <cs e>( d-.) <cs e>-- |
    d4-- <cs e>( d-.) <cs e>-- |
    d4-- \clef bass <fs, d'>_( <g d'>) <fs d'>-- |
    \voiceTwo g2 \oneVoice r4 g( |
    a4) \osp #'(0 . 2.5) a( a,) \osp #'(2.5 . 0) a( |
    
    \barNumberCheck 65
    d4) \clef treble fs'( g b |
    a4) a( a,) \clef bass a( |
    d4) fs,( g b |
    a4) \osp #'(0 . 2.5) a( a,) a( |
    <d, d'>4) r r2 |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1-\tweak Y-offset #-2 \f |
    s1 |
    s4 s2.-\tweak Y-offset #-2 \p |
    s1 |
    s4 s2.\< |
    s4\! s2.\> |
    s8 s\! s2.\< |
    s4\! s2.\> |
    
    \barNumberCheck 9
    s4 s2.\p |
    s1 |
    s2 s4..\< s16\! |
    s2 s\> |
    s4 s2.\p |
    s4 s2\< s4\! |
    s4\f\> s2.\p |
    s4 s2\< s4\! |
    
    \barNumberCheck 17
    s4\f\> s2.\p |
    s4 s2.\cresc |
    s4-\tweak Y-offset #0.5 \f s2.\p |
    s1*2 |
    s4 s2.\mf |
    s2 s4..\< s16\! |
    s2\f s\p |
    
    \barNumberCheck 25
    s1*4 |
    s4 s2.\mf |
    s2 s4..\< s16\! |
    s1\f |
    s1 |
    
    \barNumberCheck 33
    s1 |
  }
  \repeat volta 2 {
    s2.\f s4\p |
    s1 |
    s4 s2\mf s4\p |
    s1 |
    s1\mf |
    s4 s2.\p |
    s1\< |
    
    \barNumberCheck 41
    s4 s2.\p |
    s1\< |
    s4 s2.\p |
    s2.\< s4\! |
    s2\mf s\p |
    s2 \grace { s8\mf } s2 |
    s1-\tweak Y-offset #-1.5 \p |
    s1 |
    
    \barNumberCheck 49
    s2-\tweak Y-offset #-1.5 \mf
      \grace { s16-\tweak extra-offset #'(0 . -1) \p } s2 |
    s1 |
    s4-\tweak Y-offset #-2 \mf s2-\tweak Y-offset #-2 
      \p-\tweak Y-offset #-2 \< s4\! |
    s4 s2.\p |
    s1 |
    s2\mf \grace { s16-\tweak extra-offset #'(0 . -1) \p } s2 |
    s1 |
    s4\mf s2\p\< s4\! |
    
    \barNumberCheck 57
    s1\f |
    s4 s2.\p |
    s4 s2.\mf |
    s4 s2.\p |
    s4 s2.\mf |
    s4 s2.\p |
    s4 s2.\mf |
    s2 s\< |
    
    \barNumberCheck 65
    s4 s2.\p |
    s2 s\< |
    s4 s2.\mf |
    s1*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro mederato" 2 = 80
    s1*24 |
    
    \barNumberCheck 25
    s1*7 |
    \set Score.tempoHideNote = ##t
    s2 \tempo 2 = 72 s4 \tempo 2 = 66 s |
    
    \barNumberCheck 33
    \tempo 2 = 60 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 80
    s1*7 |
    
    \barNumberCheck 41
    s1*24 |
    
    \barNumberCheck 65
    s1*3 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s2 \tempo 2 = 72 s4 \tempo 2 = 66 s |
          \tempo 2 = 60 s1 |
        }
        {
          s4 \tempo 2 = 69 s \tempo 2 = 60 s \tempo 2 = 54 s |
          \tempo 2 = 20 s4 \tempo 2 = 80 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
