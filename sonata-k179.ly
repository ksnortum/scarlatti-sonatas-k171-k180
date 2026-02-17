%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in G minor"
  opus   = "K.179"
  source = "https://s9.imslp.org/files/imglnks/usimg/a/a8/IMSLP626985-PMLP482386-Sonata_K._179_(as_L._177).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (1 . -4) (0 . 11) (0 . 3.5)) \etc
slurShapeB = \shape #'((0 . -0.5) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . -1) (-1.5 . 1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . -0.5) (0 . -0.5)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0 . 1) (0 . 0) (0 . -1))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

rotateHairpinA = \once \override Hairpin.rotation = #'(5 0 0)

beamPositionsA = \once \override Beam.positions = #'(1 . 1)

%
% Music
%

global = {
  \time 3/8
  \key g \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''16-\slurShapeA _( bf g d bf g |
    d16 bf r8 
    << 
      { \staffDown \hideNoteHead g,8) | } 
      \new Voice { r8 | } 
    >>
    \staffUp bf'''16.( c32 g8 fs)\prall |
    a16.( bf 32 a8 g)\prall |
    \tuplet 3/2 { g16( ef c) } c8( d) |
    \tupletOff \tuplet 3/2 { g16( c, a) } a8( bf) |
    \tuplet 3/2 { ef16( c fs,) } fs8( g) |
    r16 ef( d fs a c) |
    
    \barNumberCheck 9
    c8( bf16\prall a) bf8-. |
    r16 g( fs a c ef) |
    ef8-\slurShapeB ( d16-\insideSlur \prall c) d8 |
    r16 bf( a c ef g) |
    g8-\slurShapeC ( fs16-\insideSlur \prall e) d8-. |
    ef!16-\slurShapeD ( a d, g c, fs |
    g16 d g bf d d, |
    ef16 a d, g c, fs |
    
    \barNumberCheck 17
    g16 d g bf d d, |
    ef16 a d, g c, fs |
    g16 d g bf d d, |
    e16 g a, f'! g, e' |
    d16 a d f a a, |
    e'16 g a, f' g, e' |
    d16 a d f a a, |
    e'16 g a, f' g, e' |
    
    \barNumberCheck 25
    d16-.) f8( e d16) |
    \tag layout { cs4\prallprall } \tag midi { cs\prall } r8 |
    a'16-. r g-. r f(\prall e32 f) |
    \appoggiatura { f16 } e4.( | 
    a,16-.) r g-. r f(\prall e32 f |
    e4) r8 |
    a'16-. r g-. r f(\prall e32 f |
    e16) g( f e d bf' |
    
    \barNumberCheck 33
    a16 g f e d cs |
    d16 e f fs g gs) |
    \appoggiatura { gs16 } a4. |
    a16-. r g!-. r f(\prall e32 f) |
    \appoggiatura { f16 } e4.( |
    a,16-.) r g-. r f(\prall e32 f |
    e8) r r |
    a'16-. r g-. r f(\prall e32 f |
    
    \barNumberCheck 41
    e16) g( f e d bf' |
    a16 g f e d cs |
    d16) g,( f e d bf' |
    a16 g f e d cs) |
    \appoggiatura { cs16 } d4 r8 |
  }
  \repeat volta 2 {
    d16-\slurShapeF _( f a d f d |
    \appoggiatura { c16 } b4.)~ |
    b16 d-\slurShapeG ( c b c d |
    
    \barNumberCheck 49
    ef16 d g f ef d |
    c16 b g' f ef d |
    c16 b g' f ef d |
    \mergeDifferentlyDottedOn
    \tupletOn
    << 
      { \voiceOne \tuplet 3/2 { ef16)( g fs) } fs4 | } 
      \new Voice { \voiceFour ef4. | } 
    >>
    \tupletOff
    <<
      { \tuplet 3/2 { d16( g fs) } fs4 | }
      \new Voice { \voiceFour d4. | }
    >> 
    << 
      { \tuplet 3/2 { c16( g' fs) } fs4 | } 
      \new Voice { \voiceFour c4. | } 
    >>
    \oneVoice \tuplet 3/2 { bf16( g' fs) } fs8-\slurShapeH ( g~ |
    g16 ef c a fs ef) |
    
    \barNumberCheck 57
    d8\prall r r |
    d'16-. r c-. r bf(\prall a32 bf) |
    \appoggiatura { bf16 } a4.( |
    g16-.) r fs-. r g(\prall fs32 g) |
    \appoggiatura { g16 } a4.( |
    d16-.) r c-. r bf(\prall a32 bf |
    a16) c( bf a g ef' |
    \stemDown
    d16 c bf a g fs |
    
    \barNumberCheck 65
    g16 a bf b c cs) |
    \appoggiatura { cs16 } d4. |
    \stemNeutral
    d16-. r c!-. r bf(\prall a32 bf) |
    \appoggiatura { bf16 } a4.( |
    g16-.) r fs-. r g(\prall fs32 g) |
    \appoggiatura { g16 } a4.( |
    d16-.) r c-. r bf(\prall a32 bf |
    a16) c( bf a g ef' |
    
    \barNumberCheck 73
    \stemDown
    d16 c bf a g fs |
    g16) g'( fs ef d c |
    bf16 a d c bf a |
    g16) g'( fs ef d c |
    bf16 a d c bf a |
    \stemNeutral
    g16) g( fs ef d c |
    \beamPositionsA bf16 a d c bf a) |
    \appoggiatura { a16 } g4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    <g, g'>4\sd r8 |
    r8 \stemDown g'16 d g,8-.\su |
    \clef treble \stemNeutral <g'' bf>8( <a c>) q-. |
    q8( <bf d>) q-. |
    g8( <fs a>) q-. |
    <ef g>8( <d g>) q-. |
    \clef bass <c d>8( <bf d>) q-. |
    <fs a c>8-. q-. q-. |
    
    \barNumberCheck 9
    <g c ef>8( <g d'>) q-. |
    <a c ef>8-. q-. q-. |
    \addStaccato {
      \clef treble <bf d g>8 q q |
      <c ef g>8 q q |
    }
    \clef bass d8( d,) r |
    \clef treble <d' c'>8-. <d bf'>-. <d a'>-. |
    <d bf'>4 r8 |
    <d c'>8-. <d bf'>-. <d a'>-. |
    
    \barNumberCheck 17
    <d bf'>4 r8 |
    <d c'>8-. <d bf'>-. <d a'>-. |
    <d bf'>4 r8 |
    <cs e>8-. <d f>-. e-. |
    <a, d f>4 r8 |
    <cs e>8-. <d f>-. e-. |
    <a, d f>4 r8 |
    <cs e>8-. <d f>-. e-. |
    
    \barNumberCheck 25
    << { <f a>4 g8-. } \\ { a,8( bf) g-. } >> |
    a16( cs e a g a, |
    f'16 a, e' a, d a) |
    \stemUp
    \clef bass a,16-\slurShapeE _( cs e a g a, |
    f'16 a, e' a, d a |
    \clef treble a'16)( cs e a g a, |
    f'16 a, e' a, d a) |
    \stemNeutral
    \clef bass <a cs>8-. q-. <bf d>-. |
    
    \barNumberCheck 33
    <g g'>8( <a f'>) <a e'>-. |
    \clef treble d16( e f fs g gs) |
    a,16( cs e a g a, |
    f'16 a, e' a, d a) |
    \stemUp
    \clef bass a,16-\slurShapeE _( cs e a g a, |
    f'16 a, e' a, d a |
    \clef treble a'16)( cs e a g a, |
    f'16 a, e' a, d a) |
    
    \barNumberCheck 41
    \stemNeutral
    \clef bass <a cs>4 <bf d>8-. |
    <g g'>8( <a f'>) <a e'>-. |
    d,8( e f |
    g8 a) a,-. |
    <d, d'>4 r8 |
  }
  \repeat volta 2 {
    q4 r8 |
    g'16( b d f af g |
    \addStaccato {
      f8) <df g> <df f> |
      
      \barNumberCheck 49
      <c g'>8 <g g'> q |
    }
    <af f'>8( <g g'>) q-. |
    <af f'>8( <g g'>) q-. |
    \addStaccato {
      \clef treble <c ef g>8 q q |
      <bf d g>8 q q |
      <a c d fs>8 q q |
      <g g'>8 q q |
    }
    \clef bass c,4.-> |
    
    \barNumberCheck 57
    d16( fs a d c d, |
    bf'16 d, a' d, g d) |
    d,16_( fs a d c d, |
    bf'16 d, a' d, g d |
    d'16)( fs a d c d, |
    bf'16 d, a' d, g d) |
    <d fs>4 <ef g>8-. |
    <c c'>8( <d g bf>) <d g a c>-.\arpeggio |
    
    \barNumberCheck 65
    g16( a bf b c cs) |
    d,16( fs a d c! d, |
    bf'16 d, a' d, g d) |
    d,16_( fs a d c d, |
    bf'16 d, a' d, g d |
    d'16)( fs a d c d, |
    bf'16 d, a' d, g d) |
    <d fs>4 <ef g>8-. |
    
    \barNumberCheck 73
    <c c'>8( <d g bf>) <d g a c>-.\arpeggio |
    <g, g'>4-> a'8( |
    bf8) c-. d-. |
    g,4-> a8( |
    bf8) c-. d-. |
    <g,, g'>4-> a8( |
    bf8) c-. d-. |
    g,4-> r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. |
    s4.-\tweak Y-offset #0.5 \p |
    s4. |
    s4.-\tweak Y-offset #-1 \cresc |
    s4.*2 |
    s4.-\tweak Y-offset #0.5 \f |
    
    \barNumberCheck 9
    s4. |
    s4.-\tweak Y-offset #1 \p |
    s4. |
    s4.\f |
    s4. |
    \override DynamicLineSpanner.Y-offset = #1
    s4.\p |
    s4. |
    s4.\cresc |
    
    \barNumberCheck 17
    s4.*3 |
    \override DynamicLineSpanner.Y-offset = #-0.5
    s4.\f |
    s4\> s16 s\! |
    s4.\p |
    s4. |
    s4.\cresc |
    
    \barNumberCheck 25
    s4. |
    s4.-\tweak Y-offset #0 \f |
    s4. |
    s4-\tweak Y-offset #1.5 \> s16 s\! |
    s4.-\tweak Y-offset #1 \p |
    s4\< s16 s\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s4.*4 |
    s4-\tweak Y-offset #1.5 \> s16 s\! |
    s4.-\tweak Y-offset #1 \p |
    s4\< s16 s\! |
    s4.\f |
    
    \barNumberCheck 41
    s4.*5 |
  }
  \repeat volta 2 {
    \rotateHairpinA s4.-\tweak Y-offset #-2 \p-\tweak Y-offset #-1 \< |
    \rotateHairpinA s4-\tweak Y-offset #-1 \mf-\tweak Y-offset #1 \> s16 s\! |
    s16 s\p s4 |
    
    \barNumberCheck 49
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4.\p |
    s4.\cresc |
    s4. |
    s4.\f |
    
    \barNumberCheck 57
    s4\> s16 s\! |
    s4.\p |
    s4-\tweak Y-offset #-1 \< s16 s\! |
    s4.-\tweak Y-offset #-1 \f |
    s4\> s16 s\! |
    s4.\p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4. |
    
    \barNumberCheck 65
    s4.-\tweak Y-offset #-1.5 \f |
    s4\> s16 s\! |
    s4.\p |
    s4\< s16 s\! |
    s4.\f |
    s4\> s16 s\! |
    s4.-\tweak Y-offset #1 \p |
    s4.\cresc |
    
    \barNumberCheck 73
    s4. |
    s4.\f |
    s4. |
    s16 s\p s16 s8.\cresc |
    s4. |
    s4.\f |
    s4.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 80
    s4.*40 |
    
    \barNumberCheck 41
    s4.*3 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
    \tempo 4. = 56 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4.*3 |
    
    \barNumberCheck 49
    s4.*24 |
    
    \barNumberCheck 73
    s4.*6 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
          \tempo 4. = 56 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 40 s8 \tempo 4. = 20 s4 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*5 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \pageBreak
  
  % page 3
  s4.*5 \break
  \grace { s16 } s4.*5 \break
  \grace { s16 } s4.*5 \break
  s4.*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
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
