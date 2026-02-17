%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in B♭ major"
  opus   = "K.172"
  source = "https://ks15.imslp.org/files/imglnks/usimg/8/81/IMSLP626978-PMLP480861-Sonata_K._172_(as_L._S40).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -0.5) (0 . 0.75) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . -0.5) (-1 . 1.25) (0 . 0.5) (0 . 0)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 1) (0 . 0.5) (0 . 0)) \etc
slurShapeD = \shape #'((0 . -0.5) (0 . 1) (0 . 0.5) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 0) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'((0 . 1.5) (-1 . -2) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . -1) (0 . -0.25) (0 . -0.75))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc
slurShapeI = \shape #'((0 . 0.5) (0 . -0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeJ = \shape #'((-0.5 . -1) (-1 . 1.5) (0 . 1.5) (0 . 0)) \etc
slurShapeK = \shape #'((0 . -1) (0 . 1.5) (0 . 1) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'((0 . -1.25) (0 . 2) (0 . 1) (0 . 0)) \etc
slurShapeN = \shape #'((0 . -1.25) (0 . 2) (0 . 1) (0 . 0)) \etc
slurShapeO = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.25 . 0)) \etc
slurShapeP = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeQ = 
  \shape #'((-0.4 . 0.1) (-0.4 . -0.2) (-0.4 . -0.2) (-0.4 . -0.5)) \etc
slurShapeR = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -0.5)) \etc
slurShapeS = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0))
                      ) \etc
slurShapeT = 
  \shape #'((-0.4 . 0.1) (-0.6 . -0.2) (-0.9 . -0.2) (-1 . -0.5)) \etc
slurShapeU = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . -1))
                      ) \etc
slurShapeV = \shape #'((0 . 0) (0 . 0) (1 . 0.5) (0 . -0.75)) \etc
slurShapeW = \shape #'(
                        ((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0.75))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeX = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0) (-0.25 . 0)) \etc
slurShapeY = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0)) \etc
slurShapeZ = \shape #'(
                        ((0 . 2.5) (0 . 1.25) (0 . -0.5) (0 . 0))
                        ((0.5 . -1) (0.5 . -1.5) (0 . 0.5) (0 . 1))
                      ) \etc
slurShapeAA = \shape #'((0 . -1) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeAB = \shape #'((-0.25 . -0.5) (-0.5 . 1) (0 . 0) (0 . 0)) \etc
slurShapeAC = \shape #'(
                         ((0 . -1) (-1 . 0.5) (0 . 0) (0 . 0.4))
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ) \etc
slurShapeAD = \shape #'((0 . -1) (0 . -0.25) (0 . -0.25) (0 . 0)) \etc
slurShapeAE = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . -0.5)) \etc
slurShapeAF = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeAG = \shape #'((0 . 0) (0 . 0) (0 . -0.25) (0 . -0.75)) \etc
slurShapeAH = \shape #'(
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                         ((0.5 . 0.25) (0.5 . 0) (0 . 0) (0 . 0))
                       ) \etc
slurShapeAI = \shape #'(
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                         ((0 . 0) (0 . 0) (0 . -0.5) (0 . 1))
                       ) \etc
slurShapeAJ = \shape #'((0 . 0) (0 . 0) (0 . -0.5) (0 . -0.5)) \etc
slurShapeAK = \shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . -1)) \etc
slurShapeAL = \shape #'((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0)) \etc
slurShapeAM = \shape #'((0 . -2) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeAN = \shape #'((0 . 1) (0 . -1) (0 . -1) (0 . 1)) \etc
slurShapeAO = \shape #'(
                         ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                         ((0 . 0) (0 . 0.5) (0 . 1) (0 . 1.5))
                       ) \etc
slurShapeAP = \shape #'(
                         ((0 . 0.25) (0 . 0.5) (0 . 0.5) (0 . 0.75))
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ) \etc
slurShapeAQ = \shape #'((0 . -1) (0 . 0) (0 . 0) (-0.25 . 0.25)) \etc
slurShapeAR = \shape #'((0.1 . 0.2) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeAS = \shape #'(
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                         ((0 . 0) (0 . 0) (0 . -0.5) (0 . -1))
                       ) \etc

tieShapeA = \shape #'((0 . 0) (0 . 0.1) (0 . 0.1) (0 . 0)) \etc

%
% Music
%

global = {
  \time 6/8
  \key bf \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \stemUp
    r8 f'( bf~  bf c a |
    \stemNeutral
    bf8 f) d'(~  d ef c |
    d8 bf) bf'(~  bf c a |
    bf8 f d  bf f fs |
    g8 ef' d  c bf a) |
    bf'8( f d  bf f fs |
    g8) <ef' g>( <d f>  <c ef> <bf d> <a c> |
    \tag layout { bf4.)\prallprall } \tag midi { bf)\prall } r8 r c( |
    
    \barNumberCheck 9
    d4) d8-\slurShapeA (  ef-\insideSlur \prall d ef |
    e8 g f)  r r c( |
    d4) d8-\slurShapeB (  ef!-\insideSlur \prall d ef |
    e8 g f)  r r d( |
    ef!4) ef8-\slurShapeC (  f-\insideSlur \prall ef f |
    fs8 a g)  r r d( |
    ef4) ef8-\slurShapeD (  f!-\insideSlur \prall ef f |
    fs8 g) f-.  f( ef) d-. |
    
    \barNumberCheck 17
    d8( c) bf-.  bf( a) g-. |
    g8( f) ef-.  ef( d) c-. |
    c4. \grace { a16( bf c } <bf e>4.) |
    \grace { q8( } <a f'>4.)\fermata r8 ef'!16(\prall d ef f |
    g8 ef bf  af) f'( d |
    ef8 bf g  ef) bf''( df, |
    c8 af' c,  bf) bf'( g |
    af8 ef c  af) \osp #'(0.5 . 0) f'16(\prall e f g |
    
    \barNumberCheck 25
    a!8 f c  bf) g'-\slurShapeE ( e |
    f8 c a  f) c''-\slurShapeF ( ef,! |
    d8 bf' d,  c) c'( a |
    bf8 f d  bf8) \osp #'(0.5 . 0) g'16(\prall fs g a |
    bf8 g d  c) \osp #'(0.5 . 0) a'( fs |
    g8 d b  g) d''-\slurShapeG ( f,! |
    ef8 c' ef,  d) d'-\slurShapeH ( b) |
    \appoggiatura { b8 } c4. r8 r g( 
    
    \barNumberCheck 33
    a4) a8-\slurShapeJ (  bf-\insideSlur \prall a bf |
    b8 d c) r8 r g( 
    a4) a8-\slurShapeK (  bf!-\insideSlur \prall a bf |
    b8 d c)  r r a-\slurShapeL ( |
    bf4) bf8-\slurShapeM (  c-\insideSlur \prall bf c |
    cs8 e d)  r r a( |
    bf4) bf8-\slurShapeN (  c!-\insideSlur \prall bf c |
    cs8 d c-.)  c( bf) a-. |
    
    \barNumberCheck 41
    g8( g') f-.  f( e) d-. |
    d8( c) bf-.  bf( a) g-. |
    g8( f) e-.  \grace { f16-\slurShapeO ( } \afterGrace 15/16 f4.)(\trill
      { e16 f } |
    g4.) \grace { c16-\slurShapeQ ( } <a c)>4.\trill |
    \grace { c16-\slurShapeQ ( } <a c)>4.\trill \grace { c16-\slurShapeQ ( }
      <a c)>4.\trill |
    \grace { c16-\slurShapeQ ( } <a c)>4.\trill  q8-. <a f'>-. <g e'>-. |
    <f d'>8( <e c'>) <d bf'>-.  q( <c a'>) <bf g'>-. |
    <a f'>4. \grace { c'16-\slurShapeQ ( } <a c)>4.\trill |
    
    \barNumberCheck 49
    \grace { c16-\slurShapeQ ( } <a c)>4.\trill \grace { c16-\slurShapeQ ( }
      <a c)>4.\trill |
    \grace { c16-\slurShapeQ ( } <a c)>4.\trill  q8-. <a f'>-. <g e'>-. |
    <f d'>8( <e c'>) <d bf'>-.  q( <c a'>) <bf g'>-. |
    <a f'>4. af''8(\prall g af |
    bf c df)  df-\slurShapeR ( c g |
    af8-\insideSlur \prall g) f-.  af(\prall g af |
    bf c df)  df( c g |
    af8 c) e,-.  f( af) c,-. |
    
    \barNumberCheck 57
    df8( g f  e-.) \grace { f16( } f8.)(\trill e32 f |
    g8 c) e,-.  f( af) c,-. |
    df8( g f  e-.) \grace { f16( } f8.)(\trill e32 f |
    g4.) \grace { c,16-\slurShapeQ ( } <a c)>4.\trill |
    \grace { c16-\slurShapeT ( } <a c)>4.\trill \grace { c16-\slurShapeT ( }
      <a c)>4.\trill |
    \grace { c16-\slurShapeT ( } <a c)>4.\trill  q8-. <a f'>-. <g e'>-. |
    <f d'>8( <e c'>) <d bf'>-.  q( <c a'>) <bf g'>-. |
    <a f'>4. \grace { c'16-\slurShapeT ( } <a c)>4.\trill |
    
    \barNumberCheck 65
    \grace { c16-\slurShapeT ( } <a c)>4.\trill \grace { c16-\slurShapeT ( }
      <a c)>4.\trill |
    \grace { c16-\slurShapeT ( } <a c)>4.\trill  q8-. <a f'>-. <g e'>-. |
    <f d'>8( <e c'>) <d bf'>-.  q( <c a'>) <bf g'>-. |
    <a f'>4. f''8( g) d-. |
    e8( f) c-.  d( e) bf-. |
    \stemDown
    c8( d) a-.  bf( c) g-. |
    \stemNeutral
    a8(\prall g) f-.  f'8( g) d-. |
    e8( f) c-.  d( e) bf-. |
    
    \barNumberCheck 73
    \stemDown
    c8( d) a-.  bf( c) g-. |
    \stemNeutral
    a8(\prall g) f-.  c''4.->-\slurShapeW (~ |
    c8 cs) d-.  f,( g) e-. |
    f16-\slurShapeX ( a g f e d  c4.)-\slurShapeY ( -\tieShapeA ~ |
    c8 cs) d-.  f,( g) e-. |
    f16( a g f e d  c4.)(~ |
    c8 cs) d-.  a( bf) e,-. |
    f4. r4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    r8 c''( f~  f g e |
    f8 c) a'(~  a bf g |
    a8 c,) f(~  f g e |
    f8 c) a'~  a4 g8-. |
    fs8( d) g(~  g a fs |
    g8 d) g(~  g a fs |
    g8 d) bf'(~  bf c a |
    bf8 d,) g(~  g a fs |
    
    \barNumberCheck 89
    g8 d) bf'~   bf4 a8-. |
    gs8( e) a(~  a b gs |
    a8) e( f g!4.~ |
    g8) e( f g4.~ |
    g8) e( f g4.~ |
    g8) e( f  g e f |
    g4) a8-. bf4 cs,8-. |
    d4 a'8-.  g( f e) |
    
    \barNumberCheck 97
    f8(\prall e d) f4.->~ |
    f8 d-\slurShapeAC ( ef! f4.~ |
    f8) d( ef f4.~ |
    f8) d( ef  f d ef |
    f4) g8-. af4 b,8-. |
    c4 g'8-.  f( ef d) |
    ef8(\prall d c)  ef-\slurShapeAG (\prall d ef |
    f8 g af)  af( g f |
    
    \barNumberCheck 105
    ef8 d c)  ef-\slurShapeAG (\prall d ef |
    f8 g af)  af( g f) |
    f8( ef) d-.  d( c) bf!-. |
    bf8( a!) bf-.  c8( d) ef-. |
    ef8( d) c-.  d-. \grace { e16( } e8.)(\trill d32 e |
    f4.) d8-\slurShapeAH ( bf' d |
    d,8 bf' d  d, bf' d |
    d,8 bf' d  d,) <bf' d>-. <a c>-. |
    
    \barNumberCheck 113
    <g bf>8( <f a>) <ef g>-.  q( <d f>) <c ef>-. |
    \tag layout { d4.\prallprall } \tag midi { d\prall } d8( bf' d |
    d,8 bf' d  d, bf' d |
    d,8 bf' d  d,) <d bf'>-. <c a'>-. |
    <bf g'>8( <a f'>) <g ef'>-.  q( <f d'>) <ef c'>-. |
    <d bf'>4. df'8-\slurShapeAJ (\prall c df |
    ef8 f gf)  gf-\slurShapeAK ( f c |
    df8-\insideSlur \prall c) bf-.  df8-\slurShapeAJ (\prall c df |
    
    \barNumberCheck 121
    ef8 f gf)  gf( f c |
    df8 f) a,-.  bf( df) f,-. |
    gf8( c bf  a) \grace { bf16( } bf8.)(\trill a32 bf |
    c8 f) a,-.  bf( df) f,-. |
    gf8( c bf  a) \grace { bf16-\slurShapeAL ( } bf8.)(\trill a32 bf) |
    \appoggiatura { bf8 } c4. d!8-\slurShapeAM ( bf' d |
    d,8 bf' d  d, bf' d |
    d,8 bf' d  d,) <bf' d>-. <a c>-. |
    
    \barNumberCheck 129
    <g bf>8( <f a>) <ef g>-.  q( <d f>) <c ef>-. |
    d4.\prall d8-\slurShapeAM ( bf' d |
    d,8 bf' d  d, bf' d |
    d,8 bf' d  d,) <d bf'>-. <c a'>-. |
    <bf g'>8( <a f'>) <g ef'>-.  q( <f d'>) <ef c'>-. |
    <d bf'>4. bf''8( c) g-. |
    a8( bf) f-.  g( a) ef-. |
    f8( g) d-.  ef( f) c-. |
    
    \barNumberCheck 137
    d8(\prall c) bf-.  bf'8( c) g-. |
    a8( bf) f-.  g( a) ef-. |
    f8( g) d-.  ef( f) c-. |
    d8(\prall c) bf-. f'4.->-\slurShapeAP (~ |
    f8 fs) g-.  bf,( c) a-. |
    bf16( d c bf a g f!4.)(~ |
    f8 fs) g-.  bf,( c) a-. |
    \clef bass bf16-\slurShapeAQ ( d c bf a g f!4.)-\slurShapeAR (~ |
    
    \barNumberCheck 145
    f8 fs) g-.  bf,( c) a-. |
    bf4. r4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    <bf d>4.( <f c'> |
    <bf d>4. <f c'> |
    <bf d>4. <f c'> |
    <bf d>4.) <d, bf'>( |
    <ef bf'>4. f |
    bf4.) <d, bf'>( |
    <ef bf'>4. f |
    <bf, bf'>4.) \clef treble a''8( f a |
    
    \barNumberCheck 9
    bf8 f bf  c f, c' |
    <f, d'>4.)  a8( f a |
    bf8 f bf  c f, c' |
    <f, d'>4.)  b8_( g b |
    \stemUp
    c8 g c  d g, d' |
    \stemNeutral
    <g, ef'>4.)  b8 g b |
    \stemUp
    c8 g c  d g, d' |
    \stemNeutral
    ef4 d8-. c4 bf8-. |
    
    \barNumberCheck 17
    a4 g8-. f4 ef8-. |
    d4 c8-. \clef bass bf4 a8-. |
    g4. g,( |
    <f f'>4.)-\offset Y-offset #-1 _\fermata r4 r8 |
    \osp #'(-0.5 . 0) ef'!4.( bf |
    <ef, ef'>2.) |
    af'4.( ef |
    <af, af'>4.) r4 r8 |
    
    \barNumberCheck 25
    <f f'>4.( <c c'> |
    <f f'>2.) |
    <bf bf'>4.( <f f'> |
    <bf bf'>4.) r4 r8 |
    <g g'>4.( <d d'> |
    <g g'>2.) |
    <c c'>4.( <g g'> |
    <c c'>4.) \clef treble e'8-\slurShapeI ( c e |
    
    \barNumberCheck 33
    f8 c f  g c, g' |
    <c, a'>4.)  e8-\slurShapeI ( c e |
    f8 c f  g c, g' |
    <c, a'>4.)  fs8( d fs |
    g8 d g  a d, a' |
    <d, bf'>4.)  \osp #'(0.5 . -1.5) fs8_( d fs |
    g8 d g  a d, a' |
    bf4) a8-. g4 f!8-. |
    
    \barNumberCheck 41
    e4 d8-. c4 bf'8-. |
    a4 g8-. f4 e8-. |
    d4. d( |
    c4.) \clef bass f8-\slurShapeP ( c a |
    f8 a f  c f c |
    a8 c a f4.)( |
    bf4. c |
    f,4.) f''8( c a |
    
    \barNumberCheck 49
    f8 a f  c f c |
    a8 c a f4.)( |
    bf4. c |
    f,4.) \clef treble <f'' c'>( |
    <f df'>4. <f e'> |
    <f f'>4.) <f c'>-\slurShapeS ( |
    <f df'>4. <f e'> |
    << 
      { \voiceThree f'8) s } 
      \new Voice { \voiceTwo f,4 } 
    >> 
    \oneVoice g8-. af4 f8-. |
    
    \barNumberCheck 57
    bf4 af8-. g4 f8-. |
    c4. af'4 f8-. |
    bf4 af8-. g4 f8-. |
    c4. \clef bass f8-\slurShapeU ( c a |
    f8 a f  c f c |
    a8 c a f4.)( |
    bf4. c |
    f,4.) f''8-\slurShapeV ( c a |
    
    \barNumberCheck 65
    f8 a f  c f c |
    a8 c a f4.)( |
    bf4. c |
    f,4.) \clef treble d'''8-. r r |
    \addStaccato {
      c8 r r bf r r |
      a8 r r g r r |
      f8 r r d' r r |
      c8 r r bf r r |
      
      \barNumberCheck 73
      a8 r r g r r |
    }
    f4.->~ f8 a-. bf-. |
    c2.( |
    f,4.~  f8) \clef bass a,-. bf-. |
    c2.( |
    f,4.~  f8) a,-. bf-. |
    c2.( |
    f,4.) r4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    \clefAfterBarLine
    \clef treble 
    \osp #'(0.5 . -1) <f'' a>4._( <c g'> |
    <f a>4. <c g'> |
    <f a>4. <c g'> |
    << 
      { 
        \voiceTwo f4.)( ef! |
        d4.) d |
      } 
      \new Voice { 
        \voiceThree \osp #'(2 . 2) a'4.(~ a8 bf c~ |
        c4 bf8) a4. |
      } 
    >>
    \oneVoice <g, g'>4.-\slurShapeAS _( <d' a'> |
    <g bf>4. <d a'>|
    <g bf>4. <d a'>|
    
    \barNumberCheck 89
    << 
      { 
        \voiceTwo g4.)( f! |
        e4.) e |
      } 
      \new Voice {
        \voiceThree bf'4.(~  bf8 c d~ |
        d4 c8 b4.) |
      } 
    >>
    \oneVoice <a, a'>4. bf'!8( g e |
    cs4.) g'8( e cs |
    bf4.) g'8( e cs |
    a8 g' e  bf g' e |
    a,8 a' f)  g,( g' e) |
    \clef bass f,8-\slurShapeAA ( f' d)  e,-\slurShapeAB ( e' cs) |
    
    \barNumberCheck 97
    <d, d'>4.\clef treble af''8( f d |
    b4.) f'8( d b |
    af4.) f'8( d b |
    \clef bass g8 f' d  af f' d |
    g,8 g' ef)  f,-\slurShapeAD ( f' d) |
    ef,8-\slurShapeAE ( ef' c)  d,-\slurShapeAF ( d' b) |
    <c, c'>4. \clef treble <c' g'>( |
    <c af'>4. <c b'> |
    
    \barNumberCheck 105
    <c c'>4.)  <c g'>( |
    <c af'>4. <c b'> |
    <c c'>4) d8-. ef4 c8-. |
    f4 g8-. a!4 f8-. |
    bf4 a8-. g4.( |
    f4.) bf8-\slurShapeAI _( f d |
    \clef bass bf8 d bf  f bf f |
    d8 f d \osp #'(1.5 . 1.5) bf4.)( |
    
    \barNumberCheck 113
    ef4. f |
    bf,4.) \clef treble bf''8_( f d |
    \clef bass bf8 d bf  f bf f |
    d8 f d bf4.)( |
    ef4. f |
    <bf, bf'>4.) \clef treble <bf' f'>( |
    <bf gf'>4. <bf a'> |
    <bf bf'>4.) <bf f'>^( |
    
    \barNumberCheck 121
    <bf gf'>4. <bf a'> |
    << 
      { \voiceThree bf'8) s } 
      \new Voice { \voiceTwo bf,4 } 
    >>
    \clef bass \oneVoice c8-. df4 bf8-. |
    ef4 df8-. c4 bf8-. |
    f4. df'4 bf8-. |
    ef4 df8-. c4 bf8-. |
    f4. \clef treble bf'8-\slurShapeAN _( f d |
    \clef bass bf8 d bf  f bf f |
    d8 f d bf4.)-\slurShapeAO ( |
    
    \barNumberCheck 129
    ef4. f |
    bf,4.) \clef treble bf''8_( f d |
    \clef bass bf8 d bf  f bf f |
    d8 f d \osp #'(1.5 . 1.5) bf4.)( |
    ef4. f |
    bf,4.) \clef treble g'''8-. r r |
    \addStaccato {
      f8-. r r ef-. r r |
      d8-. r r c-. r r |
      
      \barNumberCheck 137
      bf8-. r r g'-. r r |
      f8-. r r ef-. r r |
      d8-. r r c-. r r |
    }
    bf4.~ bf8 d,-. ef-. |
    f2._( |
    \clef bass bf,4.)~ bf8 d,-. ef-. |
    \osp #'(0 . 2.5) f2.( |
    bf,4.)~ bf8 d,-. ef-. |
    
    \barNumberCheck 145
    f2.( |
    bf,4.) r4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\p |
    s4 s8-\tweak Y-offset #0.5 \mf s4. |
    s4 s8-\tweak Y-offset #0.4 \f s4. |
    s4.\> s\p |
    s2. |
    s2.\f |
    s2. |
    s4. s\p\< |
    
    \barNumberCheck 9
    s4. s4 s8\! |
    s4\> s8\! s4.\< |
    s4. s4 s8\! |
    s4\> s8\! s4.-\alterBroken Y-offset #'(0 0.5) \< |
    s4. s4 s8\! |
    s4-\tweak Y-offset #0.5 \> s8\! s4.-\tweak Y-offset #0.5 \< |
    s4. s4 s8\! |
    s2.\mf |
    
    \barNumberCheck 17
    s2.*3 |
    s4. s8 s4-\tweak Y-offset #-1 \f |
    s2. |
    s4. s8 s4\p |
    s2. |
    s4. s8 s4-\tweak Y-offset #-1 \f |
    
    \barNumberCheck 25
    s2. |
    s4. s8 s4\p |
    s2. |
    s4. s8 s4\f |
    s2. |
    s4. s8 s4\p |
    s2.\cresc |
    s4.\f s\p\< |
    
    \barNumberCheck 33
    s4. s4 s8\! |
    s4\> s8\! s4.\< |
    s4. s4 s8\! |
    s4\> s8\! s4.\< |
    s4. s4 s8\! |
    s4\> s8\! s4.\< |
    s4. s4 s8\! |
    s2.\mf |
    
    \barNumberCheck 41
    s2.*3 |
    s4. s\p |
    s2.\cresc |
    s4. s-\tweak Y-offset #-2.25 \f |
    s2. |
    s4. s\p |
    
    \barNumberCheck 49
    s2. |
    s4. s-\tweak Y-offset #-1.5 \f |
    s2. |
    s4. s\mf |
    s2. |
    s4. s\p |
    s2. |
    s2.\cresc |
    
    \barNumberCheck 57
    s2. |
    s2.-\tweak Y-offset #-1 \f |
    s2. |
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    s2. |
    s4. s-\tweak Y-offset #1 \p |
    
    \barNumberCheck 65
    s2.-\tweak Y-offset #1.5 \cresc |
    s4. s\f |
    s2. |
    s4. s\f |
    s2.*2 |
    s4.\> s\p |
    s2. |
    
    \barNumberCheck 73
    s2. |
    s4. s\f |
    s2.*6 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s2.\p |
    s4 s8\mf s4. |
    s4 s8\p s4. |
    s4 s8-\tweak Y-offset #0.5 \mf s4. |
    s4 s8-\tweak Y-offset #0.5 \p s4. |
    s2. |
    s4 s8\mf s4. |
    s4 s8\p s4. |
    
    \barNumberCheck 89
    s4 s8-\tweak Y-offset #0.5 \mf s4. |
    s2. |
    s8 s4\p s4. |
    s2. |
    s8 s4\cresc s4. |
    s2. |
    s4. s\f |
    s2. |
    
    \barNumberCheck 97
    s4. s4\> s8\! |
    s8 s4\p s4. |
    s8 s4\cresc s4. |
    s2. |
    s4. s\f |
    s2. |
    s4.\> s\p\< |
    s4. s\f\> |
    
    \barNumberCheck 105
    s4. s\p\< |
    s4. s4\mf\> s8\! |
    s2.\f |
    s2.*2 |
    s4. s\p |
    s2.\cresc |
    s2.\f |
    
    \barNumberCheck 113
    s2. |
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    s2. |
    s4. s\mf |
    s2. |
    s4. s\p |
    
    \barNumberCheck 121
    s2. |
    s2.\cresc |
    s2. |
    s2.\f |
    s2. |
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    
    \barNumberCheck 129
    s2. |
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    s2. |
    s4. s\f |
    s2.*2 |
    
    \barNumberCheck 137
    s4.\> s\p |
    s2.*2 |
    s4. s\f |
    s2.*4 |
    
    \barNumberCheck 145
    s2.*2 |
  }
}

pedal = {
  \repeat volta 2 {
    s2.*40 |
    
    \barNumberCheck 41
    s2.*3 |
    s4. s\sd |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } s\su |
    s2. |
    s4. s\sd |
    
    \barNumberCheck 49
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } s\su |
    s2.*6 |
    
    \barNumberCheck 57
    s2.*3 |
    s4. s\sd |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } s\su |
    s2. |
    s4. s\sd |
    
    \barNumberCheck 65
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } s\su |
    s2.*6 |
    
    \barNumberCheck 73
    s2.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s2.*24 |
    
    \barNumberCheck 105
    s2.*5 |
    s4. s\sd |
    s2. |
    s4. s\su |
    
    \barNumberCheck 113
    s2. |
    s4. s\sd |
    s2. |
    s4. s\su |
    s2.*4 |
    
    \barNumberCheck 121
    s2.*5 |
    s4. s\sd |
    s2. |
    s4. s\su |
    
    \barNumberCheck 129
    s2. |
    s4. s\sd |
    s2. |
    s4. s\su |
    s2.*4 |
    
    \barNumberCheck 137
    s2.*8 |
    
    \barNumberCheck 145
    s2.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 126
    s2.*16 |
    
    \barNumberCheck 17
    s2.*3 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 60 s4. \tempo 4. = 126 s |
    s2.*4 |
    
    \barNumberCheck 25
    s2.*48 |
    
    \barNumberCheck 73
    s2.*6 |
    \tempo 4. = 112 s4. \tempo 4. = 100 s | 
    \tempo 4. = 88 s2. |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    \tempo 4. = 126
    s2.*64 |
    
    \barNumberCheck 145
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 112 s4. \tempo 4. = 100 s | 
          \tempo 4. = 88 s2. |
        }
        {
          \tempo 4. = 104 s4. \tempo 4. = 88 s | 
          \tempo 4. = 40 s2. |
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
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*6 \break
  \grace { s16 } s2.*6 \break
  s2.*6 \break
  \grace { s16 } s2.*7 \break
  s2.*7 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 4
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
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
