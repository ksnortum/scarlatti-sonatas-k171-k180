%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in D minor"
  opus   = "K.176"
  source = "https://s9.imslp.org/files/imglnks/usimg/4/45/IMSLP626982-PMLP481881-Sonata_K._176_(as_L._163).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (-0.5 . 0) (-0.5 . 0))
                        ((0 . 1.25) (0 . 0.75) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 1) (0 . 2) (0 . 2.75))
                      ) \etc
slurShapeC = \shape #'(
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0.5) (0 . 1) (0 . -1))
                      ) \etc
slurShapeD = \shape #'(
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 1) (0 . -0.5))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeI = \shape #'((0 . 0) (0 . -0.75) (0 . -1) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . -0.75) (0 . -1) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . -0.5) (-0.5 . -1) (-0.5 . 0))
                        ((0 . 1.25) (0 . 1) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeM = \shape #'((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0)) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc
slurShapeR = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'((-0.5 . 0.5) (-0.5 . 0.75) (1 . 0.75) (1 . 0.5)) \etc
tieShapeB = \shape #'((-0.25 . 0.5) (-0.25 . 0.75) (1 . 0.75) (1 . 0.5)) \etc

towardBarLineA = \once {
  \override Score.NoteColumn.X-offset = -1
  \override Staff.Stem.X-extent = #'(0 . 1)
}

%
% Music
%

global = {
  \time 4/4
  \key d \minor
  \set Staff.printKeyCancellation = ##f
  \override Timing.TimeSignature.style = #'numbered
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r4 a''( d, a |
    d2) e16( f g4.) |
    f16( e d4.)  e16( d cs4.) |
    d4( a)  g16( a bf4.) |
    a16( g f4.)  e16( d cs4. |
    d4) f( e32 f g8. f4) |
    r4 a(  g32 a bf8. a4) |
    r4 c(  b32 c d8. c4) |
    
    \barNumberCheck 9
    r4 e(  d32 e f8. e4~ |
    e4 d c b |
    c4) a'( b,4. c16 d |
    c4) a'( b,4. c16 d |
    c4) a'( c16 b a4.) |
    \acciaccatura { g8 } f16( e d4.) \acciaccatura { d8 } c16( b a4.) |
    gs16( fs e8) e'4-. b2~ |
    b4 \appoggiatura { d16 } c8( b16 a  gs4 a |
    
    \barNumberCheck 17
    b4) e-. b2~ |
    b4 \appoggiatura { d16 } c8( b16 a  gs4 a |
    b4) c16( d e8  d4 c |
    b4) c16-\slurShapeA ( d e8  d4 c |
    \section
    \key a \major
    \time 3/8 |
    b8 e) e-. |
    e8( fs) d( |
    cs8 e) e-. |
    e8( fs) d( |
    
    \barNumberCheck 25
    cs8) cs-. cs-. |
    cs8( e cs |
    b8) b-. b-. |
    b8( d b |
    a8) cs-. cs-. |
    cs8( e cs |
    b8) b-. b-. |
    b8( d b |
    
    \barNumberCheck 33
    a8) a'( gs |
    fs8 e d |
    cs8 e d |
    cs8 b a) |
    ds8->( e) r |
    R4. |
    ds8->( e) r |
    R4. |
    
    \barNumberCheck 41
    ds8->( e) r |
    cs8( d! e  |
    fs8 gs a) |
    b,8( cs d |
    cs8 e d |
    cs8 b a) |
    ds8->( e) r |
    R4. |
    
    \barNumberCheck 49
    ds8->( e) r |
    R4. |
    ds8->( e) r |
    cs8( d! e  |
    fs8 gs a) |
    b,8( cs d |
    cs8) fs( e~ |
    e8 cs a |
    
    \barNumberCheck 57
    b8) e( d~ |
    d8 b gs |
    a8) fs'( e~ |
    e8 cs a |
    b8) e-\slurShapeE ( d~ |
    d8 b gs |
    a8 e') e( |
    cs8 a') a( |
    
    \barNumberCheck 65
    fs8 d b |
    a8-.)\noBeam \grace { gs16( } \afterGrace 15/16 gs4)(\trill { fs32 gs } |
    a8 e') e( |
    cs8 a') a( |
    fs8 d b |
    a8-.)\noBeam \grace { gs16( } \afterGrace gs4)-\slurShapeF (\trill
      { fs32 gs } |
    \section
    \key d \minor
    \time 4/4
    a4) a'( b,4. c16 d |
    c4) a'( b,4. c16 d |
    
    \barNumberCheck 73
    c4) a'( c16 b a4.) |
    \acciaccatura { g8 } f16( e d4.) \appoggiatura { d16 } \osp #'(0 . 2)
      c16( b a8 gs4 |
    a4) f'(~ f4. e16 d |
    c4) \osp #'(0 . 2.5) d4(~ d4. c16 b |
    a4) f'(~ f4. e16 d |
    c4) \osp #'(0 . 2.5) d4(~ d4. c16 b |
    a4) b32( c d8.  \stemDown c8 a b gs) |
    a'8( e f d  <c e a>4-. <b d e gs>-. |
    
    \barNumberCheck 81
    \override Parentheses.font-size = #-2
    \alternative {
      { <a a'>2) r | }
      { 
        \set Score.voltaSpannerDuration = #(ly:make-moment 4/4)
        \repeat volta 2 {
          \timeSigBeginOfBarOnly
          \time 4/4
          \stemNeutral
          <a \parenthesize a'-\tieShapeA \repeatTie>4 a'( e a, |
          e'2) cs16( d e4.) |
          d16( e f4.)  e16( f g4.) |
          f16( e d8) a'4-\slurShapeG \( \appoggiatura { g16 } f4 e |
          d4 c \grace { b16( } \afterGrace 15/16 b2)\trill { a16 b } |
          c16 d e4.\)  d16( e f4.) |
          e16( d c8) g'4-\slurShapeH \( \appoggiatura { f16 } e4 d |
          
          \barNumberCheck 89
          c2 \grace { bf!16( } \afterGrace 15/16 bf2)\trill { a16 bf } |
          a4\) \osp #'(-0.5 . 0) f'( g,4. a16 bf |
          a4) \osp #'(-0.5 . 0) f'( g,4. a16 bf |
          a4) f' \acciaccatura { f8 } ef16( d cs4.) |
          d16( c! bf4.)  a16( g f8  g16 f e!8 |
          f4) f' \acciaccatura { f8 } ef16( d cs4. |
          d4) bf'( a16 g f8  g16 f e!8 |
          f4) e( d c |
          
          \barNumberCheck 97
          d16 c b8) a4( gs2 |
          a4) g'!( f16 e d8) a4~ |
          a4 g'( f16 e d8) a'4(~ |
          a8 g) g( f)  f( e) e( d) |
          cs16( d e8) e4.-\slurShapeI ( b'8 f d |
          cs16 d e8) e4.-\slurShapeJ ( b'8 f d |
          e16 f g8) f-. e4( d8 cs d |
          e16 f g8) f-. e4( d8 cs d~ |
          
          \barNumberCheck 105
          d8 d') d( c)  c( b) b( a) |
          a8( gs) gs( f)  f( e) e( d |
          cs16 d e8) e4.-\slurShapeI ( b'8 f d |
          cs16 d e8) e4.-\slurShapeK ( b'8 f d |
          \section
          \key d \major
          \time 3/8
          cs8 a') a-. |
          a8( b) g( |
          fs8 a) a-. |
          a8( b) g( |
          
          \barNumberCheck 113
          fs8) fs-. fs-. |
          fs8( a fs |
          e8) e-. e-. |
          e8( g e |
          d8 fs) fs-. |
          fs8( a fs |
          e8) e-. e-. |
          e8( g e |
          
          \barNumberCheck 121
          d8) d'( cs |
          b8 a g |
          fs8 a g |
          fs8 e d) |
          gs8( a) r |
          R4. |
          gs8( a) r |
          R4. |
          
          \barNumberCheck 129
          gs8( a) r |
          fs8( g! a |
          b8 cs d) |
          e,8( fs g |
          fs8 e d |
          c8 b a) |
          fs'8( e d |
          c8 b a) |
          
          \barNumberCheck 137
          gs'8( fs e |
          d8 cs! b) |
          gs'8( fs e |
          d8  cs b) |
          cs'8( b a |
          g!8 fs e) |
          cs'8( b a |
          g8 fs e |
          
          \barNumberCheck 145
          fs8 e d |
          cs8 b a |
          b8 a g |
          fs8 e d) |
          gs8->( a) r |
          R4. |
          gs8->( a) r |
          R4. |
          
          \barNumberCheck 153
          gs8->( a) r |
          fs8( g! a |
          b8 cs d |
          e,8 fs g |
          fs8) b( a~ |
          a8 e' d~ |
          d8 g fs |
          e8 d cs) |
          
          \barNumberCheck 161
          fs,8-\slurShapeN ( b a~ |
          a8 e' d~ |
          d8 g fs |
          e8 d cs |
          d8) d'( cs |
          b8 a g |
          fs8 e d |
          cs8 b a |
          
          \barNumberCheck 169
          g8-.) d'-\slurShapeO ( cs~ |
          cs8 fs e~ |
          e8 a g~ |
          g8 fs e |
          g,8) d'( cs~ |
          cs8) fs( e~ |
          e8 a g~ |
          g8 fs e |
          
          \barNumberCheck 177
          fs8 a d |
          a8 fs d |
          e8 fs g |
          \acciaccatura { fs8 } e d e |
          fs8) a-\slurShapeP ( d |
          a8 fs d |
          e8 fs g |
          \acciaccatura { fs8 } e d cs |
          
          \barNumberCheck 185
          d8 a') a( |
          fs d') d( |
          b8 g e |
          d8-.) \grace { cs16( } \afterGrace 15/16 cs4)-\slurShapeQ (\trill
            { b16 cs } |
          d8 a) a( |
          \stemDown
          fs d') \osp #'(0 . 2.5) d( |
          \stemNeutral
          b8 g e |
          d8-.) \grace { cs16( } \afterGrace 15/16 cs4)-\slurShapeR (\trill
            { b16 cs } |
          
          \barNumberCheck 193
          \towardBarLineA d4.) |
          \keyAndTimeBeforeBarLine
          \time 4/4
          \key d \minor
        }
      }
    }
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \override Parentheses.font-size = #-2
    \parenthesize d4 r r2 |
    r4 f'( g a |
    d,4 bf g a |
    d,2.) g4( |
    f4 bf g a |
    d,4) d'( cs d) |
    f2( e4 f) |
    \clef treble a2( gs4 a) |
    
    \barNumberCheck 9
    c2_( b4 c |
    << 
      { \voiceTwo f,2 e | } 
      \new Voice { \voiceThree r4 a2( gs4) | } 
    >>
    \oneVoice a,4) a2( gs4 |
    a4) a'2( gs4 |
    a2.) c,4_(~ |
    c4 d2 \clef bass f,4 |
    e2.) ds'4( |
    e2. f4 |
    
    \barNumberCheck 17
    e2.) ds4( |
    e2. f4 |
    e4) c( b a |
    e4) c( b a |
    \section
    \key a \major
    \time 3/8 
    e4.) |
    gs'4.-\slurShapeB ( |
    a4. |
    gs4. |
    
    \barNumberCheck 25
    a4. |
    cs,4. |
    d4. |
    e4. |
    fs4. |
    cs4. |
    d4. |
    e4. |
    
    \barNumberCheck 33
    a,4.) |
    d'8( cs b |
    a4.) |
    a'8( gs fs) |
    \osp #'(1 . 0) e,8( e' d! |
    cs8\prall b a |
    \osp #'(1 . 0) e8)( e' d! |
    cs8\prall b a |
    
    \barNumberCheck 41
    e8)-\slurShapeC ( fs gs |
    a8 b cs |
    d4. |
    e4. |
    a,4.) |
    a'8( gs fs) |
    \osp #'(1 . 0) e,8( e' d! |
    cs8\prall b a |
    
    \barNumberCheck 49
    \osp #'(1 . 0) e8)( e' d! |
    cs8\prall b a |
    e8)-\slurShapeD ( fs gs |
    a8 b cs |
    d4. |
    e4. |
    a,4.) |
    \osp #'(0 . -1) cs4.( |
    
    \barNumberCheck 57
    d4. |
    e4. |
    a,4.) |
    cs4.( |
    d4. |
    e4. |
    a,4.) |
    \osp #'(0 . 2.5) a4.( |
    
    \barNumberCheck 65
    d,4. |
    e4. |
    a,4.) |
    a'4.( |
    d,4.) |
    <e e'>4. |
    \section
    \key d\minor 
    \time 4/4
    a,4 a'2( gs4 |
    a4) a'2( gs4 |
    
    \barNumberCheck 73
    a2.) c,4( |
    d4 f e d |
    c4) d( c b |
    a4) d,( e e,) |
    r4 d''( c b |
    a4) d,( e e,) |
    r4 f'( e d |
    c4 d e-. e,-. |

    \barNumberCheck 81
    \alternative {
      { 
        << 
          { \voiceTwo a2) r | } 
          \new Voice { \voiceThree a'4( g f e) | } 
        >> 
      }
      {
        \repeat volta 2 {
          \oneVoice <\parenthesize a, a'-\tieShapeB \repeatTie>4 r r2 |
          r4 a''( g e |
          f4 d cs a |
          d4) d2( e4 |
          f4 a g f |
          e4) c4( b g |
          c4) c2( d4 |
          
          \barNumberCheck 89
          e4 f g e |
          f4) f,2( e4 |
          f4) f'2( e4 |
          f2.) a,4( |
          bf4 d c bf |
          a2.) a4( |
          bf4 d c c, |
          f2) f'~ |
          
          \barNumberCheck 97
          f4 f( e d |
          cs2 d |
          cs2 d |
          bf2 g |
          <a e'>2) <gs d' e>_( |
          <a e'>2) <gs d' e>_( |
          <g! e'>2) <f a d>_( |
          <g e'>2) <f a d>_( |
          
          \barNumberCheck 105
          <e d'>2) q |
          q2 q_( |
          <a e'>2) <gs d' e>_( |
          <a e'>2) <gs d' e>_( |
          \section
          \key d \major
          \time 3/8
          <a e'>4.) |
          <cs e>4.( |
          <d fs>4. |
          <cs e>4. |
          
          \barNumberCheck 113
          d4. |
          fs,4. |
          g4. |
          a4. |
          b4. |
          fs4. |
          g4. |
          a4. |
          
          \barNumberCheck 121
          fs4. |
          g8 fs e |
          d4.) |
          d'8-\slurShapeL ( cs b |
          a8 a' g! |
          fs-\insideSlur \prall e d |
          a8) a'( g! |
          fs-\insideSlur \prall e d |
          
          \barNumberCheck 129
          a8)( b cs |
          d8 e fs) |
          g,4.( |
          a4. |
          <d, c'>4.) |
          q4. |
          q4. |
          q4. |
          
          \barNumberCheck 137
          <e d'>4. |
          q4. |
          q4. |
          q4. |
          <a g'!>4. |
          q4. |
          q4. |
          q4. |
          
          \barNumberCheck 145
          \clef treble d'8( cs b |
          a8 g fs |
          g8 fs e |
          d8 cs b) |
          \clef bass \osp #'(1 . 0) a,8( a' g! |
          fs8\prall e d |
          a)( a' g! |
          fs8-\insideSlur \prall e d |
          
          \barNumberCheck 153
          a8)-\slurShapeM ( b cs |
          d8 e fs |
          g4. |
          a4. |
          \osp #'(-1 . -1) d,4.)_( |
          <fs d'>4. |
          <g d'>4. |
          <a cs>4.) |
          
          \barNumberCheck 161
          <d, d'>4._( |
          <fs d'>4. |
          <g d'>4. |
          <a cs>4.) |
          \osp #'(-1 . 0) d,8( d' cs |
          b8 a g |
          fs8 e d |
          cs8 b a) |
          
          \barNumberCheck 169
          <a g'>4. |
          q4. |
          q4. |
          q4. |
          q4. |
          q4. |
          q4. |
          q4. |
          
          \barNumberCheck 177
          <d a'>4.( |
          <fs d'>4. |
          <g d' e>4. |
          <a cs>4.) |
          <d, a'>4.( |
          <fs d'>4. |
          <g d' e>4. |
          <a cs>4.) |
          
          \barNumberCheck 185
          <d, d'>4. |
          q4._( |
          <g d'>4.) |
          <a e' \parenthesize g>4. |
          <d, d'>4. |
          q4. |
          <g, g'>4. |
          <a a'>4. |
          
          \barNumberCheck 193
          <d, d'>4. |
          \keyAndTimeBeforeBarLine
          \time 4/4
          \key d \minor
        }
      }
    }
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #-4
    s1\p |
    s1*5 |
    s1-\tweak Y-offset #2 \cresc |
    s1 |
    
    \barNumberCheck 9
    s1\f |
    s4 s2\> s4\! |
    \override DynamicLineSpanner.Y-offset = #0
    s1\p |
    s1 |
    s4 s2.\f |
    s1*3 |
    
    \barNumberCheck 17
    s4 s2.\p |
    s1*2 |
    s4 s2.^\rall |
    \time 3/8
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 25
    s4.*8 |
    
    \barNumberCheck 33
    s8 s4-\tweak Y-offset #-1 \cresc |
    s4.*3 |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 41
    s4-\tweak Y-offset #-1 \> s8\! |
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 49
    s4.*2 |
    s4\> s8\! |
    s4.\p |
    s4.*2 |
    s8 s4\mf |
    s4. |
    
    \barNumberCheck 57
    s4.*2 |
    s8 s4\p |
    s4.*5 |
    
    \barNumberCheck 65
    s4.*2 |
    s4.\f |
    s4.*3 |
    \time 4/4
    s1\f |
    s4 s2.-\tweak Y-offset #1.5 \p |
    
    \barNumberCheck 73
    s4 s2.\f |
    s1 |
    s4 s2.-\tweak Y-offset #1 \mf |
    s1 |
    s4 s2.-\tweak Y-offset #0 \p |
    s1 |
    s4 s2.-\tweak Y-offset #-1 \cresc |
    s2 s\f |

    \barNumberCheck 81
    \alternative {
      { s2.\> s4\! | }
      {  
        \repeat volta 2 {
          s4\f s2.\p |
          s2 s-\tweak Y-offset #2 \cresc |
          s1 |
          s4 s2.-\tweak Y-offset #1 \mf |
          s1 |
          s4 s2.-\tweak Y-offset #1 \p |
          s4 s2.\mf |
          
          \barNumberCheck 89
          s1 |
          s4 s2.\f |
          s4 s2.\p |
          s4 s2.\mf |
          s1 |
          s4 s2.-\tweak Y-offset #-1.5 \p |
          s4 s2.\mf |
          s4 s2.-\tweak Y-offset #-1.5 \p |
          
          \barNumberCheck 97
          s1 |
          s4 s2.\cresc |
          s2. s4\f |
          s1\dim |
          s4\> s2.\mf |
          s2 s\p |
          s4. s8-\tweak Y-offset #-1 \mf s2 |
          s4. s8\p s2 |
          
          \barNumberCheck 105
          s4 s2.\mf |
          s1\dim |
          s4\> s2.\mf |
          s2 s\p |
          \time 3/8
          s4.* 4 |
          
          \barNumberCheck 113
          s4.*8 |
          
          \barNumberCheck 121
          s16 s\cresc s4 |
          s4.*3 |
          s4.-\tweak Y-offset #1 \f |
          s4.*3 |
          
          \barNumberCheck 129
          s4-\tweak Y-offset #1 \> s8\! |
          s4.-\tweak Y-offset #1 \p |
          s4. |
          s4.\cresc |
          s4.*4 |
          
          \barNumberCheck 137
          s4.*4 |
          s4.-\tweak Y-offset #0 \f |
          s4.*3 |
          
          \barNumberCheck 145
          s4\f\> s8\! |
          s4.\p |
          s4.\cresc |
          s4. |
          s4.-\tweak Y-offset #-1.5 \f |
          s4.*3 |
          
          \barNumberCheck 153
          s4\> s8\! |
          s4.\p |
          s4.\cresc |
          s4. |
          s4.\mf |
          s4.*3 |
          
          \barNumberCheck 161
          s4.\p |
          s4. |
          s4.-\tweak Y-offset 0.51 \cresc |
          s4. |
          s4.\f |
          s4.*3 |
          
          \barNumberCheck 169
          s4.*4 |
          s8 s4-\tweak Y-offset #-1.5 \p |
          s4. |
          s4.\cresc |
          s4. |
          
          \barNumberCheck 177
          s4.\f |
          s4.*3 |
          s8 s4-\tweak Y-offset #0 \p |
          s4. |
          s4.-\tweak Y-offset #1 \cresc |
          s4. |
          
          \barNumberCheck 185
          s4. |
          s4.-\tweak Y-offset #0.5 \f |
          s4.*6 |
          
          \barNumberCheck 193
          s4. |
        }
      }
    }
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante cantabile" 4 = 100
    s1*16 |
    
    \barNumberCheck 17
    s1*3 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 4 = 92 s \tempo 4 = 84 s \tempo 4 = 76 s |
    \set Score.tempoHideNote = ##f
    \tempo "Leggerissimo" 4. = 120
    \time 3/8
    s4.*4 |
    
    \barNumberCheck 25
    s4.*40 |
    
    \barNumberCheck 65
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo "Tempo I" 4 = 100
    s1*2 |
    
    \barNumberCheck 73
    s1*8 |

    \barNumberCheck 81
    \alternative {
      { s1 | }
      {  
        \repeat volta 2 {
          \tempo "Tempo I" 4 = 100
          s1*7 |
          
          \barNumberCheck 89
          s1*16 |
          
          \barNumberCheck 105
          s1*4 |
          % Source has Tempo I, probably a mistake
          \tempo "Leggerissimo" 4. = 120
          \time 3/8
          s4.*4 |
          
          \barNumberCheck 113
          s4.*72 |
          
          \barNumberCheck 185
          s4.*7 |
          \tag layout { s4.*2 | }
          \tag midi {
            \alternative {
              {
                \tempo 4. = 108 s8 \tempo 4. = 96 s \tempo 4. = 84 s |
                
                \barNumberCheck 193
                \tempo 4. = 72 s4. |
              }
              {
                \tempo 4. = 104 s8 \tempo 4. = 88 s \tempo 4. = 72 s |
                
                \barNumberCheck 193
                \tempo 4. = 40 s4. |
              }
            }
          }
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s4.*11 \break
  s4.*10 \pageBreak
  
  % page 2
  s4.*10 \break
  s4.*10 \break
  s4.*9 \break
  s1*5 \break
  s1*6 \break
  s1*6 \pageBreak
  
  % page 3
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s4.*11 \break
  s4.*11 \pageBreak
  
  % page 4
  s4.*11 \break
  s4.*10 \break
  s4.*10 \break
  s4.*11 \break
  s4.*11 \break
  \grace { s8 }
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
