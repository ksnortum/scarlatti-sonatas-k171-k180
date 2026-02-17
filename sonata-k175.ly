%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in A minor"
  opus   = "K.175"
  source = "https://ks15.imslp.org/files/imglnks/usimg/5/57/IMSLP626981-PMLP481618-Sonata_K._175_(as_L._429).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -19) (4 . -9) (0 . 2.5))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.5 . 0) (-0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (2 . 0) (2 . 0)) \etc
slurShapeF = \shape #'((-2.5 . -2.5) (0 . 0) (-4 . 0) (-1 . 0)) \etc
slurShapeG = \shape #'((0.5 . 3.5) (0 . 4) (0 . 2) (0 . -0.5)) \etc
slurShapeH = \shape #'(
                        ((-1 . 2.25) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 0.75))
                      ) \etc
slurShapeI = \shape #'(
                        ((0.25 . 3.25) (0 . 3) (0 . 4) (0 . 3.25))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0.25) (0 . 0.5) (0 . -0.5)) \etc
slurShapeK = \shape #'(
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 3) (0 . 3) (0 . 3) (0 . 3))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . -1) (-1 . 2.5) (0 . 1.5) (0 . -1))
                        ((0 . 2.25) (0 . 2.25) (0 . 2.25) (0 . 2.25))
                      ) \etc

moveAccidentalA = \tweak Accidental.X-offset #-1.75 \etc

%
% Music
%

global = {
  \time 2/4
  \key a \minor
  \beamEighthNotes.24
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    a'16( e c' a  e' c a' f |
    e8-.) e->(~  e16 d c b |
    a e c' a  e' c a' f |
    e8-.) e->-\slurShapeA (~  e16 d c b |
    c16 a c e  a b c b |
    a16 g f e  d c b a |
    gs16 f e d  c b a g! |
    \clef bass f16 e d c  b a g f |
    
    \barNumberCheck 9
    \staffDown \hideNoteHead e''4) s |
    \staffUp \clef treble e16( b gs' e  b' gs e' cs |
    b8-.) b->(~  b16 a gs fs |
    gs16 e gs b  e b e gs |
    b,8-.) b->(~  b16 a gs fs |
    gs16 e gs b  e b e gs |
    b,8-.) b->_(~  b16 a gs fs) |
    \appoggiatura { fs8 } gs4. e'8-. |
    
    \barNumberCheck 17
    \tuplet 3/2 { e16( f! g! } f4) d8-. |
    gs,8( a) r e'-. |
    \tupletOff \tuplet 3/2 { e16( f g } f4) d8-. |
    gs,8( a) r e'-. |
    \tuplet 3/2 { f16( g a } \voiceOne g4.~ |
    g2) |
    \oneVoice \tuplet 3/2 { f16-\slurShapeB ( g a } \voiceOne g4.~ |
    g2) |
    
    \barNumberCheck 25
    e8->( f) r d-. |
    d8->( e) r e-. |
    e8->( f) r ds-. |
    ds->( e) r fs-. |
    fs8->( g) r <c, e>-. |
    e8->( fs) r fs-. |
    fs8->( g) r <c, e>-. |
    e8->( fs) r fs( |
    
    \barNumberCheck 33
    \revertBeaming
    gs8 b) b( a |
    gs8 b) b( a |
    \override Parentheses.font-size = #-3
    <\parenthesize e \moveAccidentalA gs>16 fs e ds  e b)
      \osp #'(1.5 . 0) fs'8( |
    gs8 b) b( a |
    gs8 b) b( a |
    \oneVoice gs16 a b a  gs fs e ds |
    e16 fs gs fs  e ds cs b |
    cs16 e ds cs  b a gs fs |
    
    \barNumberCheck 41
    e4) r |
    r8 e'-.  b16( a gs fs |
    e4) r |
    r8 e'-.  b16( a gs fs |
    e4) r |
    r8 b''-.  b,16( a gs fs |
    gs16 b cs a  gs fs e ds |
    e16)\noBeam b''-\slurShapeC ( cs a  gs fs e ds |
    
    \barNumberCheck 49
    e16 b cs a  gs fs e ds |
    e16)\noBeam \clef bass b-\slurShapeD ( cs a  gs fs e ds) |
    \alternative {
      { \appoggiatura { ds8 } e4 r | }
      { \appoggiatura { ds8 } e4 r8 }
    }
  }
  \section
  \repeat volta 2 {
    \clef treble 
    s8 |
    s4. \voiceOne g''8-. |
    \appoggiatura { fs16 } e4 e |
    <cs e>4 q |
    q4 q |
    
    \barNumberCheck 57
    e4( cs8)\noBeam \oneVoice g'-. |
    \beamEighthNotes.24
    es8( fs) e(\prall d) |
    \voiceOne e4. e8-. |
    \oneVoice <fs, d'>8( <e cs'>) <d b'>-.( <cs as'>-.) |
    <d b'>4 d16 fs b d |
    <d b'>8( <c! a'>) \slashedGrace { a'( } <b, g')>-.( <a fs'>-.) |
    <b g'>8( <a fs'>) <g e'>-.( <fs! ds'?>-.) |
    <c' e>8( <b d!>) <a c>-.( <gs b>-.) |
    
    \barNumberCheck 65
    <a c>8( <g b>) <fs a>-.( <e g>-.) |
    q8( <ds fs>) r <b ds fs> |
    \voiceOne fs'16( g a8~  a16 g fs e) |
    e8( fs) b\rest \oneVoice <b, ds fs> |
    \voiceOne fs'16( g a8~  a16 g fs e
    fs8-.)\noBeam gs( a b) |
    b16( c d8~  d16 c b a) |
    a8( b) b\rest \oneVoice <e, gs b>-. |
    
    \barNumberCheck 73
    \voiceOne b'16( c d8~  d16 c b a |
    b8-.)\noBeam cs( d e) |
    e16( f g8~  g16 f e d) |
    d8( e) f\rest e-. |
    e16( f g8~  g16 f e d
    \oneVoice cs16-.) a( cs e  a gs) gs( fs) |
    fs16( e) e( d)  e( cs) cs( b) |
    b16( a) a( gs)  gs( fs) fs( e) |
    
    \barNumberCheck 81
    \voiceOne e'16( d) d( cs) \oneVoice \stemUp cs( b) b( a) |
    a16( gs) gs( fs)  fs( e) e( d) |
    d16( cs) cs( b)  b( a) \voiceOne a( ds) |
    \oneVoice \appoggiatura { <a ds>8 } <gs e'>4 r8 \voiceOne b' |
    \revertBeaming
    cs8 e d b |
    s4. b8-\slurShapeH ( |
    cs8 e d b |
    s2 |
    
    \barNumberCheck 89
    s4 e8 d |
    cs8 b cs) b |
    cs8 e d b |
    s4. b8-\slurShapeK ( |
    cs8 e d b |
    \oneVoice cs16 d e gs,  a b cs e, |
    fs16 gs a b,  cs d e gs, |
    a4) r |
    
    \barNumberCheck 97
    r8 a'-.  e16( d cs b |
    cs4) r |
    r8 a''-.  e16( d cs b |
    cs16 e fs d  cs b a gs |
    a16 e fs d  cs b a gs |
    \clef bass a16 e fs d \voiceOne cs a' b, gs') |
    \oneVoice \appoggiatura { gs8 } a4 r8 \clef treble
  } 
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2*8 |
    
    \barNumberCheck 9
    R2 |
    s2*7 |
    
    \barNumberCheck 17
    s2*4 |
    s8 \voiceFour g''4 e8-. |
    g,8( bf cs e) |
    s8 g4 e8 |
    g,8( bf cs e) |
    
    \barNumberCheck 25
    <a, d>8 r r <g bf>-. |
    <a g>8( a) r <g a cs> |
    <a d>8 r r <g bf>-. |
    <a g>8( a) r <a b ds> |
    <b e>8 r r ds-. |
    <a b>4 r8 <a b ds> |
    <b e>4 r8 ds-. |
    <a b>4 r8 ds16 b |
    
    \barNumberCheck 33
    e16 b gs' b,  gs' b, fs' b, |
    e16 b gs' b,  gs' b, fs' b,~ |
    b4 s8 ds16 b |
    e16 b gs' b,  gs' b, fs' b, |
    e16 b gs' b,  gs' b, fs' b, |
    s2*3 |
    
    \barNumberCheck 41
    s2*8 |
    
    \barNumberCheck 49
    s2*2 |
    \alternative {
      { s2 | }
      { \grace { s8 } s4. }
    }
  }
  \repeat volta 2 {
    \oneVoice b'8-. |
    g!8-.[ e-. \voiceFour cs(\prall b)] |
    as8( b) cs( b) |
    as8(\prall b) as(\prall b) |
    as8(\prall b) as(\prall b) |
    
    \barNumberCheck 57
    b8.( cs16 as8-.) s |
    s2 |
    c!8(\prall b) as-. g-. |
    s2 |
    \voiceDown \hideNotes b,,16-\slurShapeF ( d fs b \staffUp d fs b d)
      \unHideNotes |
    s2*3 |
    
    \barNumberCheck 65
    s2*2 |
    \voiceFour <b, e>8 <c e>4. |
    b4. s8 |
    <b e>8 <c e>4. |
    b8-. <d f>4. |
    <e a>8 <f a>4. |
    e4. s8 |
    
    \barNumberCheck 73
    <e a>8 <f a>4. |
    e8-. <g bf>4. |
    <a d>8 <bf d>4. |
    a4. <a cs>8-. |
    <a d>8 <bf d>4. |
    s2*3 |
    
    \barNumberCheck 81
    e,4 s |
    s2 |
    s4. a,8 |
    s4. gs'16-\slurShapeG ^( e |
    a16 e cs' e,  b' e, gs e |
    cs'16 b a gs  a e) gs e |
    a16 e cs' e,  b' e, gs e |
    \oneVoice cs'16 d e gs,  a b cs e, |
    
    \barNumberCheck 89
    \voiceFour fs16 d' cs b  cs( a b gs |
    a16 e gs e  a e) gs-\slurShapeI ^( e |
    a16 e cs' e,  b' e, gs e |
    cs'16 b a gs  a e) gs e |
    a16 e cs' e,  b' e, gs e |
    s2*3 |
    
    \barNumberCheck 97
    s2*5 |
    s4 \clef bass cs,8 b |
    s4.
  } 
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s2*24 |
    
    \barNumberCheck 25
    s8 \voiceThree d( g) <bf d e>-. |
    s8 cs,( <g' a>) <d' e>-. |
    s8 d,( g) <bf d e>-. |
    s2*5 |
    
    \barNumberCheck 33
    s2*16 |
    
    \barNumberCheck 49
    s2*2 |
    \alternative {
      { s2 | }
      { \grace { s8 } s4. }
    }
  }
  \repeat volta 2 {
    s8 |
    s2*4 |
    
    \barNumberCheck 57
    s2*4 |
    b,16 d fs b~ b4 |
    s2*3 |
    
    \barNumberCheck 65
    a2 |
    s2*4 |
    <fs a>8-.\noBeam b( a gs) |
    s2*2 |
    
    \barNumberCheck 73
    s2 |
    <b d>8-.\noBeam e( d cs) |
    \clef treble g'2 |
    s2 |
    g2 |
    s2 |
    s4 \clef bass b,4->~ |
    b4. d8( |
    
    \barNumberCheck 81
    cs8 b a gs |
    \oneVoice fs e d cs |
    b8 a gs fs |
    e4) s |
    s2*4 |
    
    \barNumberCheck 89
    s2*8 |
    
    \barNumberCheck 97
    s2*6 |
    s4.
  } 
}

leftHandLower = \relative {
  \repeat volta 2 {
    <a, c e a>4 r |
    <a' c e>4 <gs b d e> |
    <a c e>4 r |
    <a c e>4 <gs b d e> |
    <a c e>4 r |
    <a c e>4 <d, d'>_( |
    e4 a, |
    d,2 |
    
    \barNumberCheck 9
    \tag layout { e4)\prallprall } \tag midi { e)\prall } r |
    <e b' e>4\arpeggio r |
    <e b' e>4\arpeggio <b' e fs>\arpeggio |
    <e, b' e>4\arpeggio r |
    <e b' e>4\arpeggio <b' e fs>\arpeggio |
    <e, b' e>4\arpeggio r |
    <e b' e>4\arpeggio <b' e fs>\arpeggio |
    <e, b' e>4\arpeggio r |
    
    \barNumberCheck 17
    \addStaccato {
      r8 <d' a' b> q q |
      <c e a>8 q q q |
      <d a' b>8 q q q |
      <c e a>8 q q q |
      r8 <d g bf d> q q |
      <e g a cs e>8 q q q |
      <d g bf d>8 q q q |
      <e g a cs e>8 q q q |
    }
    
    \barNumberCheck 25
    r8 \voiceTwo d4. |
    d8\rest cs4. |
    d8\rest d4. |
    \oneVoice r8 cs-. <ds fs a b>4-> |
    <e g b>4-> <c e fs a b>-> |
    <b e fs a b>4-> q-> |
    q4-> q-> |
    q4-> r8 ds'( |
    
    \barNumberCheck 33
    \revertBeaming
    e8 gs) b,,,-. ds''( |
    e8 gs) b,,,-. ds''( |
    e8 e,) r ds'( |
    e8 gs) b,,,-. ds''( |
    e8 gs) b,,,-. ds''( |
    e8) a,-. b-. b,-. |
    e4 r8 gs( |
    a8) a,-. b'-. b,-. |
    
    \barNumberCheck 41
    e16( b gs' e  b' gs e' b |
    gs'4~ gs16 fs e ds) |
    e,16( b gs' e  b' gs e' b |
    gs'4~ gs16 fs e ds) |
    e,16( b gs' e  b' gs e' b |
    gs'4~ gs16 fs e ds |
    e8) a,( b) b,-. |
    e8-. a( b) b,-. |
    
    \barNumberCheck 49
    e8-. a( b) b,-. |
    e8-. a,( b) b,-. |
    \alternative {
      { e8.-> f'!16-\slurShapeE ( e d! c! b) | }
      { \grace { s8 } e,4-> r8 }
    }
  }
  \section
  \repeat volta 2 {
    r8 |
    R2 |
    \beamEighthNotes.24
    r8 <g' b cs e> <fs b cs e> <g b cs e> |
    <fs cs' e> <g cs e> <fs cs' e> <g cs e> |
    <fs cs' e> <g cs e> <fs cs' e> <g cs e> |
    
    \barNumberCheck 57
    <fs b cs e>4 r |
    R2*2 |
    \osp #'(0 . 2.5) fs4( fs,) |
    \voiceTwo b2 |
    \oneVoice b'8( c!) d-. d,-. |
    g8( a) b-. b,-. |
    c8( d) e-. e,-. |
    
    \barNumberCheck 65
    \voiceTwo a8( b) c4 |
    \oneVoice <b fs' a>8 q q q |
    <c e fs a>8 q q q |
    <b fs' a>8 q q q |
    <c e fs a>8 q q q |
    \voiceTwo b2-> |
    \oneVoice a'8-.\noBeam <f! a b d> q q |
    <e b' d>8 q q q |
    
    \barNumberCheck 73
    <f a b d>8 q q q |
    \voiceTwo e2 |
    \clef treble d'8-.\noBeam <bf d e> q q |
    \oneVoice <a e' g>8 q q q |
    \voiceTwo \clef treble d8-.\noBeam <bf d e> q q |
    \oneVoice \clef bass <a, a'>4. cs'8_( |
    d8 cs \voiceTwo b[ a] |
    gs8 fs e4) |
    
    \barNumberCheck 81
    e2 |
    s2*2 |
    s4 \oneVoice r8 \clef treble gs''( |
    a8 cs b) \clef bass e,,,,-.\noBeam |
    <a, a'>4.-> \clef treble gs''''8( |
    a8 cs b) \clef bass e,,,,-.\noBeam |
    <a, a'>4.-> cs'8( |
    
    \barNumberCheck 89
    d8-.) d,-. e'-.[ e,-.] |
    a4.-> \clef treble gs'''8-\slurShapeJ ( |
    a8 cs b) \clef bass e,,,,-.\noBeam |
    <a, a'>4.-> \clef treble gs''''8-\slurShapeJ ( |
    a8 cs b) \clef bass e,,,,-.\noBeam |
    <a, a'>4.-> cs'8( |
    d8-.) d,-. e'-.[ e,-.] |
    a16( e cs' a  e' cs a' e |
    
    \barNumberCheck 97
    cs'4~ cs16 b a gs |
    a16) e-\slurShapeL ( cs' a \clef treble e' cs a' e |
    cs'4~ cs16 b a gs |
    a8) d,( e) \clef bass e,-.\noBeam |
    a8-. d,( e)[ e,-.] |
    a8-. d,( e4 |
    <a, a'>4) r8
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\f |
    s2*7 |
    
    \barNumberCheck 9
    s2 |
    s2\mf |
    s2*5 |
    s4. s8\mf |
    
    \barNumberCheck 17
    s4. s8\p |
    s8\> s4\! s8\mf |
    \override DynamicLineSpanner.Y-offset = #-4.5
    s4. s8\p |
    s8\> s4\! s8\f |
    s2*4 |
    
    \barNumberCheck 25
    s2 |
    s4. s8\p |
    s2 |
    s4. s8-\tweak Y-offset #-2 \f |
    s2 |
    s4. s8\p |
    s2 |
    s4. s8\p |
    
    \barNumberCheck 33
    s4 s-\tweak Y-offset #-1 \cresc |
    s2 |
    s4\f s8\> s\p |
    s2*3 |
    s4. s8-\tweak Y-offset #-1 \cresc |
    s2 |
    
    \barNumberCheck 41
    s2\f |
    s2 |
    s2\p |
    s2 |
    s2-\tweak Y-offset #-1 \f |
    s2*3 |
    
    \barNumberCheck 49
    s2*2 |
    \alternative {
      { s2 | }
      { \grace { s8 } s4. }
    }
  }
  \repeat volta 2 {
    s8-\tweak Y-offset #0.5 \f |
    s2 |
    s8 s4.-\tweak Y-offset #0.5 \p |
    s4 s\cresc |
    s2 |
    
    \barNumberCheck 57
    s4.\f s8-\tweak Y-offset #0.5 \mf |
    s8\> s4.\! |
    s2*2 |
    s4..\< s16\! |
    s8\> s\! s4\p |
    s8\> s4.\! |
    s8-\tweak Y-offset #1 \> s4.\! |
    
    \barNumberCheck 65
    s8-\tweak Y-offset #1.5 \> s4.\! |
    s8\> s4\! s8\p |
    s8-\tweak Y-offset #-1 \< s4.\! |
    s8\> s4.\! |
    s8\< s4.\! |
    s8 s4.-\tweak X-offset #-2 -\tweak Y-offset #0  \mf |
    s8-\tweak Y-offset #1 \< s4.\! |
    s8\> s4.\! |
    
    \barNumberCheck 73
    s8\< s4.\! |
    s8 s4.-\tweak X-offset #-1 -\tweak Y-offset #0.5 \f |
    s8\< s4.\! |
    s8\> s4.\! |
    s8\< s4.\! |
    s4. s8-\tweak Y-offset #0.5 \p |
    s2\cresc |
    s2 |
    
    \barNumberCheck 81
    s2-\tweak X-offset #0.5 \f |
    s2*2 |
    \grace { s8\> } s4.\! s8-\tweak Y-offset #0.5 \p |
    s2*3 |
    s4. s8-\tweak Y-offset #0.5 \cresc |
    
    \barNumberCheck 89
    s2 |
    s4.-\tweak Y-offset #-2 \f s8\p |
    s2*3 |
    s4. s8-\tweak Y-offset #-1 \cresc |
    s2 |
    s2-\tweak X-offset #-0.5 \f |
    
    \barNumberCheck 97
    s2*6 |
    s4.
  }
}

pedal = {
  \repeat volta 2 {
    s2*32 |
    
    \barNumberCheck 33
    s4.\sd s8\su |
    s4.\sd s8\su |
    s2 |
    s4.\sd s8\su |
    s4.\sd s8\su |
    s2*3 |
    
    \barNumberCheck 41
    s2*8 |
    
    \barNumberCheck 49
    s2*2 |
    \alternative {
      { s2 | }
      { \grace { s8 } s4. }
    }
  }
  \repeat volta 2 {
    s8 |
    s2*4 |
    
    \barNumberCheck 57
    s2*24 |
    
    \barNumberCheck 81
    s2*4 |
    s4\sd s\su |
    s2 |
    s4\sd s\su |
    s2 |
    
    \barNumberCheck 89
    s2*2 |
    s4\sd s\su |
    s2 |
    s4\sd s\su |
    s2*3 |
    
    \barNumberCheck 97
    s2*6 |
    s4.
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 108
    s2*48 |
    
    \barNumberCheck 49
    s2 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 100 s4 \tempo 4 = 92 s |
    \alternative {
      { \tempo 4 = 84 s2 | }
      { \tempo 4 = 84 \grace { s8 } s4. }
    }
  }
  \repeat volta 2 {
    \tempo 4 = 108
    s8 |
    s2*4 |
    
    \barNumberCheck 57
    s2*40 |
    
    \barNumberCheck 97
    s2*5 |
    \tag layout { s2 | s4. }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 100 s4 \tempo 4 = 92 s |
          \tempo 4 = 84 s4.
        }
        {
          \tempo 4 = 96 s4 \tempo 4 = 84 s |
          \tempo 4 = 60 s8 \tempo 4 = 30 s4
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2*4 \break
  s2*5 \break
  s2*4 \break
  s2*5 \break
  s2*5 \break
  s2*5 \pageBreak
  
  % page 2
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*3 s4. \pageBreak
  
  % page 3
  s8 s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*4 \break
  s2*4 \break
  s2*4 \pageBreak
  
  % page 4
  s2*4 \break
  \grace { s8 } s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
