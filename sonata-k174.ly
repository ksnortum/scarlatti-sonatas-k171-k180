%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in C minor"
  opus   = "K.174"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/c/c5/IMSLP626980-PMLP481204-Sonata_K._174_(as_L._410).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . 0.5)) \etc
slurShapeB = \shape #'((0 . -1.5) (0 . 1) (0 . 2) (0 . -1.5)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 1) (0 . 1.5) (0 . -1.5)) \etc
slurShapeD = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -0.5)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -1) (0 . -1) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . -1.5))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc

tieShapeA = \shape #'((0 . 1.5) (0 . 1.5) (0 . 1.5) (0 . 1.5)) \etc
tieShapeB = \shape #'((0 . -0.5) (0 . -0.5) (0 . -0.5) (0 . -0.5)) \etc

%
% Music
%

global = {
  \time 6/8
  \key c \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    ef''8( f g) \acciaccatura { g } f-\slurShapeA ( ef d |
    c4.~ c4) b8-\slurShapeB ( |
    c8 b c  d\prall c d |
    ef8 d ef  f\prall ef f |
    g8 f g  af f d |
    % First beat, appoggiatura according to an urtext
    \appoggiatura { c8 } b4.)  c8(\prall b c |
    d8 g g,) \osp #'(0 . -1) af(\prall ^\trillFlat g af |
    g8 g' b,)  c-\slurShapeC (\prall b c |
    
    \barNumberCheck 9
    b8 g' g,)  af(\prall ^\trillFlat g af |
    g4.) g8( e c |
    af'8 f c  bf'!-> g c, |
    af'8 f c)  g'( e c |
    af'8 f c  bf'-> g c, |
    af'8 f c)  f( d bf |
    g'8 ef bf  af'-> f bf, |
    g'8 ef bf)  f'( d bf |
    
    \barNumberCheck 17
    g'8 ef bf  af'-> f bf, |
    g'8 ef) c'(  fs, d a' |
    g8 d bf'  a d, c' |
    bf8 d, d')  fs,( d a' |
    g8 d bf'  a d, c' |
    bf8 a g)  d'-\slurShapeD ( g f |
    ef8 d c  bf a g |
    fs8 g a  d,)\noBeam g'( f! |
    
    \barNumberCheck 25
    ef8 d c  bf a g |
    fs8) d( fs  a fs d |
    bf'8 g d  c' g ef |
    d'8 a fs)  a( fs d |
    bf'8 g d  c' g ef |
    d'8 a fs)  fs( a d |
    \stemUp
    g,8 bf d)  c,( g' c |
    d,8 fs a)  fs( a d |
    
    \barNumberCheck 33
    g,8 bf d)  c,( g' c |
    d,8 fs a)  \stemNeutral \osp #'(-1 . 0) a'( d c |
    bf8 a g  fs g a |
    d,8 g f!  ef d c |
    \stemDown
    bf a bf) \acciaccatura { d } c( bf a |
    g8) d'-. b-.  \stemNeutral <g b>4.^~ |
    b8 e-. c-.  <a c>4.~ |
    c8 d-. b-.  <g b>4.^~ |
    
    \barNumberCheck 41
    b8 e-. c-.  <a c>4. |
    r8 d-\slurShapeE ( c  b c d |
    e8 fs g  a g fs |
    g8) d-. b-.  <g b>4.^~ |
    b8 e-. c-.  <a c>4.~ |
    c8 d-. b-.  <g b>4.^~ |
    b8 e-. c-.  <a c>4. |
    r8 d-\slurShapeE ( c  b c d |
    
    \barNumberCheck 49
    e8 fs g  a g fs |
    g8) d( cs  d e ds |
    e8 c! a  g a fs |
    g) d( cs  d e ds |
    e8 c! a  g a fs) |
    \alternative {
      { \appoggiatura { fs8 } g4. r4 r8 | }
      { \appoggiatura { fs8 } g4. r4 r8 | }
    }
  }
  \section
  \repeat volta 2 {
    g''8( af! bf) \acciaccatura { bf } af( g f |
    
    \barNumberCheck 57
    ef4.~ ef4) d8( |
    ef8 f g  f g af |
    g8 af bf) bf( af g) |
    g8( f ef) \voiceOne bf'4. |
    af8( bf c) \acciaccatura { \once \slurDown c } bf-\slurShapeF ( af g |
    \oneVoice f4.~ f4) e8( |
    f8 g af  g af bf) |
    \acciaccatura { bf8 } af( g) af-. \acciaccatura { g } f( ef!) f-. |
    
    \barNumberCheck 65
    \acciaccatura { ef8 } df c df-. \acciaccatura { c } bf af bf-. |
    g8( af bf)  bf( c df) |
    df8( ef f) \acciaccatura { ef } df( c bf |
    c8 af ef)  bf'( g ef |
    c'8 af ef  df'-> bf ef, |
    c'8 af ef)  bf'-\slurShapeG ( g ef |
    c'8 af ef  df'-> bf ef, |
    c'8 af ef)  ef'( bf gf |
    
    \barNumberCheck 73
    df'8 bf f  c' a f |
    df'8 bf f)  ef'( bf gf |
    df'8 bf f  c' a f |
    df'8 bf f)  f'( b, g |
    ef'8 c g  d' b g |
    ef'8 c g)  f'( b, g |
    ef'8 c g  d' b g |
    e'8) g( f  e d c) |
    
    \barNumberCheck 81
    \acciaccatura { ef!8 } df( c df) \voiceOne bf'4.(~ |
    bf8 af g) \oneVoice \acciaccatura { g } f( e f |
    df8 c df) \voiceOne bf'4.~ |
    bf8 \osp #'(0 . -1) c( bf \oneVoice a gf f |
    ef8 d! ef) \voiceOne c'4.~ |
    c8 \osp #'(0 . -1) c( bf \oneVoice a gf f) |
    \acciaccatura { f8 } ef8( d ef) \voiceOne c'4.~ |
    % Second beat, gf according to an urtext
    c8 \osp #'(0 . -1) c( bf \oneVoice a gf e |
    
    \barNumberCheck 89
    f8 e f) \voiceOne d'4.~ |
    d8 \osp #'(0 . -1) d( c \oneVoice b af g |
    f8 e f) \voiceFour f(\prall e f) |
    f8-. \oneVoice af-\slurShapeH ( g  f ef d |
    ef8 g f  ef f g |
    af8 g f  ef d c |
    b8 c d  g, c bf |
    \acciaccatura { bf8 } af g f \acciaccatura { f } ef d c) |
    
    \barNumberCheck 97
    r4 r8 <g'' b>4.( |
    <af c>4.) \clef bass <f,,, af>( |
    g4.) \clef treble <g''' b>4.( |
    <af c>4.) \clef bass <f,,, af>( |
    g4.) \clef treble \osp #'(-1 . -1) d'''8( g f |
    ef8 d c  b c d |
    g,8) c'( bf!) \acciaccatura { bf } af( g f) |
    \acciaccatura { f8 } ef( d ef) \acciaccatura { g } f( ef d |
    
    \barNumberCheck 105
    c4.) c' |
    \clef bass <d,,, f>4. \clef treble c''' |
    \clef bass <ef,,, g>4. \clef treble c''' |
    \clef bass <f,,, af>4. \clef treble c'''( |
    b8 g f) \acciaccatura { f } ef( d ef |
    af8 g f  ef f d |
    c4.) c' |
    \clef bass <d,,, f>4. \clef treble c''' |
    
    \barNumberCheck 113
    \clef bass <ef,,, g>4. \clef treble c''' |
    \clef bass <f,,, af>4. \clef treble c'''( |
    b8 g f) \acciaccatura { f } ef( d ef |
    af8 g f  ef f d |
    c8) g'-. <c, e>-. q4.~ |
    q8\noBeam \voiceOne <d f>-. <b d>-. q4.->~ |
    q8\noBeam <e g>-. <c e>-. q4.->~ |
    q8 
    << 
      { \voiceOne f4-\tieShapeA ~  } 
      \new Voice { \voiceThree d8_( b) } 
    >>
    <b f'>4. |
    
    \barNumberCheck 121
    \oneVoice r8 g'( f  e f g |
    a8 b c  c d b |
    c8) g-. e-. e4.->~ |
    e8\noBeam \voiceOne <d f>-. <b d>-. q4.->~ |
    q8\noBeam <e g>-. <c e>-. q4.->~ |
    q8 
    << 
      { \voiceOne f4-\tieShapeA ~  } 
      \new Voice { \voiceThree d8_( b) } 
    >>
    <b f'>4. |
    \oneVoice r8 g'-\slurShapeK ( f  e f g |
    a8 b c  c d b |
    
    \barNumberCheck 129
    c8 g fs  g a gs |
    a8 f! d  c d b |
    c8) g( fs  g a gs |
    a8 f! d  c d b) |
    \appoggiatura { b8 } c4 r8 r4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*48 |
    
    \barNumberCheck 49
    s2.*5 |
    \alternative {
      { s2. | }
      { \grace { s8 } s2. | }
    }
  }
  \repeat volta 2 {
    s2. |
    
    \barNumberCheck 57
    s2.*3 |
    s4. \voiceFour df''8(\prall c df |
    c2.) |
    s2.*3 |
    
    \barNumberCheck 65
    s2.*16 |
    
    \barNumberCheck 81
    s4. df8(\prall c df |
    c4.) s |
    s4. df8(\prall c df |
    c4.) s |
    s4. ef8(\prall d ef) |
    ef4. s |
    s4. ef8(\prall d ef) |
    ef4. s |
    
    \barNumberCheck 89
    s4. f8(\prall e f) |
    f4. s |
    s4. \voiceOne d'4.~ |
    d8 s4 s4. |
    s2.*4 |
    
    \barNumberCheck 97
    s2.*16 |
    
    \barNumberCheck 113
    s2.*5 |
    s8 \voiceFour g,,4 g4.~ |
    g8 g4 g4.~ |
    g8 g4-\tieShapeB ~ g4. |
    
    \barNumberCheck 121
    s2.*3 |
    s8 g4 g4.~ |
    g8 g4 g4.~ |
    g8 g4-\tieShapeB ~ g4. |
    s2.*2 |
    
    \barNumberCheck 129
    s2.*5 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \override Parentheses.font-size = #-2
    % Source is missing the last eighth note rest
    \parenthesize c,4 r8 r4 r8 |
    ef''8( f g) \acciaccatura { g } f( ef d |
    ef4.) b( |
    c4. af |
    ef4. f |
    g4. af |
    g4. f |
    ef4. f |
    
    \barNumberCheck 9
    g4. f |
    g4.) \clef treble <g'' bf>( |
    <f af>4.) \clef bass <c,,, c'>( |
    <f f'>4.) \clef treble <g''' bf>( |
    <f af>4.) \clef bass <c,,, c'>( |
    <f f'>4.) \clef treble <f''' af>( |
    <ef g>4.) \clef bass <bf,,, bf'>( |
    <ef ef'>4.) \clef treble <f''' af>( |
    
    \barNumberCheck 17
    <ef g>4.) \clef bass <bf,,, bf'>( |
    <ef ef'>4.) \clef treble <a''' c>( |
    <g bf>4.) \clef bass <d,,, d'>( |
    <g g'>4.) \clef treble <a''' c>( |
    <g bf>4.) \clef bass <d,,, d'>( |
    <g g'>4.) <bf g'>( |
    <c g'a>4. <ef g c> |
    <d a'>4.) <bf g'>( |
    
    \barNumberCheck 25
    <c g'a>4. <ef g c> |
    <d a' d>4.) \clef treble <fs'' a>( |
    <g bf>4.) \clef bass <ef,,, ef'>( |
    <d d'>4.) \clef treble <fs''' a>( |
    <g bf>4.) \clef bass <ef,,, ef'>( |
    <d d'>4.) \clef treble <fs''' a>( |
    <g bf>4.) \clef bass <c,,, ef>( |
    d4.) \clef treble <fs'' a>( |
    
    \barNumberCheck 33
    <g bf>4.) \clef bass <c,,, ef>( |
    d4.) \clef treble <fs' a d>( |
    <g bf d>4. <a c>) |
    <bf, d g>4.( <c g' a> |
    d4.) \clef bass d,( |
    g,4.~ g8)\noBeam d''-. g,-. |
    d,4.~ d8\noBeam d''-. a-. |
    g,4.~ g8\noBeam d''-. g,-. |
    
    \barNumberCheck 41
    d,4.~ d8\noBeam d''-. a-. |
    g,4.-> <b d g>( |
    <c g' a>4.) <d g a c> |
    g,4.~-> g8\noBeam d''-. g,-. |
    d,4.~-> d8\noBeam d''-. a-. |
    g,4.~-> g8\noBeam d''-. g,-. |
    d,4.~-> d8\noBeam d''-. a-. |
    g,4. <b d g>( |
    
    \barNumberCheck 49
    <c g' a>4. <d g a> |
    <g, g'>4.) <b d g>( |
    <c g' a>4.) <d a' c> |
    <g, g'>4. <b, b'>( |
    <c c'>4. <d d'>) |
    \alternative {
      { g8( af! g  f ef! d) | }
      { \grace { s8 } g4. r4 r8 | }
    }
  }
  \section
  \repeat volta 2 {
    R2. |
    
    \barNumberCheck 57
    \clef treble g''8( af bf) \acciaccatura { bf } af( g f |
    g4. d |
    ef4.) r4 r8 |
    r4 r8 e4.( |
    f4. g |
    \stemUp
    af8 bf c) \acciaccatura { c } bf( af g |
    af4.) e_( |
    f4. df |
    
    \barNumberCheck 65
    \stemNeutral
    \clef bass \grace { s8 } bf4. g |
    ef4.) \osp #'(1 . 0) ef,( |
    ef'4. g |
    af4.) \clef treble g''( |
    af4.) \clef bass <ef,,, ef'>-.( |
    <af af'>4.-.) \clef treble g'''( |
    af4.) \clef bass <ef,,, ef'>-.( |
    <af af'>4.-.) \clef treble c'''( |
    
    \barNumberCheck 73
    bf4.) \clef bass <f,,, f'>-.( |
    <bf bf'>-.)  \clef treble c'''( |
    bf4.) \clef bass <f,,, f'>-.( |
    <bf bf'>-.)  \clef treble d'''!( |
    c4.) \clef bass <g,,, g'>-.( |
    <c c'>4.-.)  \clef treble d'''( |
    c4.) \clef bass <g,,, g'>-.( |
    <c, c'>4.-.) r4 r8 |
    
    \barNumberCheck 81
    r4 r8 f''4.( |
    e4. f) |
    r4 r8 f4.( |
    e4. f) |
    r4 r8 gf4.( |
    f4.) f |
    r4 r8 gf4.( |
    f4.) f |
    
    \barNumberCheck 89
    r4 \clef treble r8 af4.( |
    g4.) g |
    r4 r8 af4.-\slurShapeI _( |
    g4. b |
    c4. ef, |
    f4. af |
    g4. ef |
    \clef bass \grace { s8 } f,4. af |
    
    \barNumberCheck 97
    g8)( b d  b d g) |
    f,8( af c  af c f) |
    g,8( b d  b d g) |
    f,8( af c  af c f) |
    g,8( b d) <b d g>4.( |
    <c ef g>4. <d f> |
    ef4.) <f, f'>( |
    <g c ef>4.) <g c d f> |
    
    \barNumberCheck 105
    \clef treble c8-\slurShapeJ ( ef g  ef g c |
    d,8 f b  d, f b |
    ef,8 g c  ef, g c |
    f,8 af c  f, af c |
    <g b d>4.) <c, c'> |
    \clef bass <f, f'>4. <g c d f g> |
    \clef treble c8( ef g  ef g c |
    d,8 f b  d, f b |
    
    \barNumberCheck 113
    ef,8 g c  ef, g c |
    f,8 af c  f, af c |
    <g b d>4.) <c, c'> |
    \clef bass <f, f'>4. <g c d f g> |
    <c, c'>4. r8 e'-. c-. |
    g,4.->~ g8\noBeam d''-. g,-. |
    c,,4.->~ c8\noBeam e''-. g,-. |
    g,4.->~ g8\noBeam d''-. g,-. |
    
    \barNumberCheck 121
    c,,4.-> <e' c'>( |
    <f c'>4. <g c d>) |
    <c, c'>4. r8 e'-. c-. |
    g,4.->~ g8\noBeam d''-. g,-. |
    c,,4.->~ c8\noBeam e''-. g,-. |
    g,4.->~ g8\noBeam d''-. g,-. |
    c,,4.-> <e' c'>( |
    <f c'>4. <g c d> |
    
    \barNumberCheck 129
    c4.) e( |
    f4. g |
    c,4.) \osp #'(0 . 1.5) e,( |
    f4. g |
    c,4) r8 r4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\p |
    s2. |
    s2.\cresc |
    s2. |
    s4. s\mf |
    \grace { s8\> } s4.\! s-\tweak X-offset #-0.5 \p\cresc |
    s2.*2 |
    
    \barNumberCheck 9
    s2. |
    s4.\f s\p |
    s2.*6 |
    
    \barNumberCheck 17
    s2. |
    s4 s8\cresc s4. |
    s2. |
    s4.\mf s-\tweak Y-offset #0.5 \p-\tweak Y-offset #1 \cresc |
    s2. |
    s4.\mf s\f |
    s2. |
    s4. s8 s4-\tweak Y-offset #0.5 \p |
    
    \barNumberCheck 25
    s2. |
    s2.\cresc |
    s2. |
    s4.\mf\> s\p |
    s2.\cresc |
    s4.\mf\> s\mf |
    s2. |
    s4. s-\tweak Y-offset #0.5 \p |
    
    \barNumberCheck 33
    s2. |
    s4. s\f |
    s2.*3 |
    s2.-\tweak Y-offset #-1.5 \f |
    s2.*2 |
    
    \barNumberCheck 41
    s2.*3 |
    s8 s4\p s4. |
    s2.*3 |
    s2.\cresc |
    
    \barNumberCheck 49
    s2. |
    s4-\tweak Y-offset #0 \mf s8\cresc s4. |
    s2. |
    s2.\f |
    s2. |
    \alternative {
      { s4.\> s4 s8\! | }
      { \grace { s8 } s2. | }
    }
  }
  \repeat volta 2 {
    s2.-\tweak Y-offset #0.5 \p |
    
    \barNumberCheck 57
    s2. |
    s2.-\tweak Y-offset #1 \cresc |
    s4. s\mf\> |
    s4. s\mf |
    s2. |
    s4. s4 s8\p |
    s2.\cresc |
    s2.\f |
    
    \barNumberCheck 65
    s2. |
    s4. s\p\< |
    s2.\f |
    s4.\> s\p |
    s2.*3 |
    s4. s\mf |
    
    \barNumberCheck 73
    s2. |
    s4. s\p |
    s2. |
    s4. s\f |
    s2. |
    s4. s\p |
    s2.*2 |
    
    \barNumberCheck 81
    s4. s-\tweak X-offset #-2 -\tweak Y-offset #-3 \f |
    s4. s\p |
    s4. s-\tweak X-offset #-2 -\tweak Y-offset #-3 \f |
    s8 s4\p s4. |
    s4. s-\tweak X-offset #-2.25 -\tweak Y-offset #0 \f |
    s8 s4\p s4. |
    s4. s-\tweak X-offset #-2.25 -\tweak Y-offset #0 \f |
    s8 s4\p s4. |
    
    \barNumberCheck 89
    s4. s-\tweak Y-offset #-3 \f |
    s8 s4\p s4. |
    s4. s\f |
    s8 s4\p s4. |
    s2.*2 |
    s4. s\cresc |
    s2. |
    
    \barNumberCheck 97
    s2.\f |
    s2. |
    s8 s4\p s4. |
    s2. |
    s4. s\cresc |
    s2.*3 |
    
    \barNumberCheck 105
    s2.-\tweak Y-offset #-2.5 \f |
    s2.*5 |
    s2.\p |
    s2. |
    
    \barNumberCheck 113
    s2.*2 |
    s4. s\cresc |
    s2. |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 121
    s2.*2 |
    s8 s4\p s4. |
    s2.*3 |
    s8 s4\cresc s4. |
    s2. |
    
    \barNumberCheck 129
    s2.\mf\cresc |
    s2. |
    s8 s4\f s4. |
    s2.*2 |
  }
}

pedal = {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2.*2 |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    
    \barNumberCheck 17
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    % No sustain up in the source
    s2.\su |
    s4. s\sd |
    s2.\su |
    s2.*2 |
    
    \barNumberCheck 25
    s2.*2 |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    s2.*2 |
    
    \barNumberCheck 33
    s2.*5 |
    s4.\sd s\su |
    s4.\sd s\su |
    s4.\sd s\su |
    
    \barNumberCheck 41
    s4.\sd s\su |
    s2.*7 |
    
    \barNumberCheck 49
    s2.*5 |
    \alternative {
      { s2. | }
      { \grace { s8 } s2. | }
    }
  }
  \repeat volta 2 {
    s2. |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.*4 |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    
    \barNumberCheck 73
    % No pedal markings this measue or next in source, but implied by other
    % measures.
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.\su |
    s4. s\sd |
    s2.-\tweak Y-offset #-1.5 \su |
    
    \barNumberCheck 81
    s2.*16 |
    
    \barNumberCheck 97
    s2.\sd |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    s2.\su |
    s2.*3 |
    
    \barNumberCheck 105
    s2.-\tweak Y-offset #-1 \sd |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    s2.\su |
    s2. |
    s2.\sd |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    
    \barNumberCheck 113
    \tag layout { s2.\sd } \tag midi { s\sud } |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    s2.\su |
    s2. |
    s4.\sd s\su |
    s4.\sd s\su |
    s4.-\tweak Y-offset #-1.5 \sd s-\tweak Y-offset #-0.5 \su |
    s4.\sd s\su |
    
    \barNumberCheck 121
    s2.*8 |
    
    \barNumberCheck 129
    s2.*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 152
    s2.*48 |
    
    \barNumberCheck 49
    s2.*4 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 138 s4. \tempo 4. = 126 s |
    \alternative {
      { \tempo 4. = 116 s4. \tempo 4. = 108 s | }
      { \tempo 4. = 116 \grace { s8 } s2. | }
    }
  }
  \repeat volta 2 {
    \tempo 4. = 152
    s2. |
    
    \barNumberCheck 57
    s2.*72 |
    
    \barNumberCheck 129
    s2.*2 |
    \tag layout { s2.*3 | }
    \tag midi {
      \alternative {
        {
          s2. |
          \tempo 4. = 138 s4. \tempo 4. = 126 s |
          \tempo 4. = 116 s2. |
        }
        {
          s4. \tempo 4. = 132 s |
          \tempo 4. = 116 s4. \tempo 4. = 104 s |
          \tempo 4. = 60 s8 \tempo 4. = 20 s4 \tempo 4. = 152 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  \grace { s8 } s2.*5 \pageBreak
  
  % page 4
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*6 \break
  s2.*6 \break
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
