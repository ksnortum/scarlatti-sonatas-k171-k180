%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in B minor"
  opus   = "K.173"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/0/0f/IMSLP626979-PMLP481073-Sonata_K._173_(as_L._447).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -1.5)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . 1)) \etc
slurShapeD = \shape #'(
                        ((0 . 2) (0 . 1) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . 2))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((-1.5 . 2) (0 . 0) (0 . -2) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . -1) (-1 . 1) (1 . 1) (0 . -2)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'((0 . 0) (0 . 2.5) (0 . 3.5) (0 . 0)) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'((0 . -1.5) (-1.5 . 1) (0 . 0) (0 . -3)) \etc
slurShapeQ = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0)) \etc
slurShapeR = \shape #'((-0.75 . 2.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeS = \shape #'((-0.4 . 0.2) (-0.6 . 0) (-0.3 . 0) (-0.4 . 0.1)) \etc
slurShapeT = \shape #'((0 . 0) (0 . 0) (-0.4 . 0) (-0.4 . 0)) Slur
slurShapeU = \shape #'((0.6 . 1) (0.2 . 0.8) (0.2 . 0.8) (-0.2 . 0.3)) \etc
slurShapeV = \shape #'((0 . -1.5) (0 . 1) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                     ) \etc

%
% Music
%

global = {
  \time 2/4
  \key b \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    b'4(~ b16 cs d e) |
    \appoggiatura { e16 } fs4 \tag layout { g,(\prallprall }
      \tag midi { g(\prall } |
    b16 as b cs)  cs( d) d( e) |
    \appoggiatura { e16 } fs4 \tag layout { g,(\prallprall }
      \tag midi { g(\prall } |
    b16 as b cs)  cs( d) d( e) |
    \appoggiatura { e16 } fs4 \appoggiatura { a!16 } \voiceOne g4(~ |
    % Realize appoggiaturas in MIDI because layout needs to use a grace note
    % to slur to the upper note of the next chord.
    g16 fs e d) \oneVoice \tag layout { \grace { fs16( } <cs e)>8( }
      \tag midi { \grace { s16 } << { fs16( e } \\ { cs8 } >> }
      <b d>16 <as cs>) |
    \tag layout { \grace { e'16( } <b d)>8( }
      \tag midi { \grace { s16 } << { e16( d } \\ { b8 } >> }
      <as cs>16 <b d>) \tag layout { \grace { fs'16( } <cs e)>8( }
      \tag midi { \grace { s16 } << { fs16( e } \\ { cs8 } >> }
      <b d>16 <as cs>) |
    
    \barNumberCheck 9
    \tag layout { \grace { e'16( } <b d)>8( }
      \tag midi { \grace { s16 } << { e16( d } \\ { b8 } >> }
      <as cs>16 <b d>) \tag layout { \grace { fs'16( } <cs e)>8( }
      \tag midi { \grace { s16 } << { fs16( e } \\ { cs8 } >> }
      <b d>16 <as cs>) |
    \tag layout { b4.\prallprall } \tag midi { b\prall } r8 |
    \voiceOne \osp #'(1.5 . 0) \afterGrace 15/16 fs'2(\trill { e32 fs } |
    g4~ g16 fs e d) |
    \osp #'(-0.5 . 0) \afterGrace 15/16 e2(\trill { d32 e } |
    fs4~ fs16 e d cs) |
    \afterGrace 15/16 d2-\slurShapeD (\trill { cs32  d } |
    e4~ e16 d cs b) |
    
    \barNumberCheck 17
    \osp #'(0.5 . 0) \afterGrace 15/16 cs2(\trill { b32 cs } |
    d4.) \oneVoice fs,16-\slurShapeF ( e |
    d16 e fs g  a b cs d |
    e16 fs g e  fs g a d, |
    cs16 d e g,  fs g a d,) |
    cs8(\prall b16 a) r8 a'-. |
    f'4-\slurShapeG (~ f16 d) d( bf) |
    bf4 r8 g-. |
    
    \barNumberCheck 25
    g'4(~ g16 e) e( cs) |
    cs4 r8 a-. |
    a'4-\slurShapeI (~ a16 g f e |
    d4.) \osp #'(-0.5 . -1) g8(~ |
    g8 f16 e  f g a d,) |
    \osp #'(-1 . -0.5) d16( cs d e  f g a d,) |
    cs8(\prall b16 a)  r16 \osp #'(0 . 1) fs'!( e d |
    cs16 e a, g  fs16-.) r d'8-. |
    
    \barNumberCheck 33
    e8( a)  r16 \osp #'(0 . 1) fs( e d |
    cs16 e a, g  fs16-.) r d'8-. |
    e8( a)  r16 fs-\slurShapeK ( e d |
    cs16 e a, g  fs a d fs |
    b,16 g' fs e  fs d e cs |
    d16) a( d fs)  \tag layout { \grace { fs16-\slurShapeS ( } <g,e')>4 }
      \tag midi { \grace { s16 } << { fs'8( e) } \\ { g,4 } >> } |
    r16 a( d fs)  \tag layout { \grace { fs16-\slurShapeS ( } <g,e')>4 }
      \tag midi { \grace { s16 } << { fs'8( e) } \\ { g,4 } >> } |
    r16 a( d fs  a cs, d a |
    
    \barNumberCheck 41
    \hideNoteHead b16) s8. \voiceOne a'8 g |
    \oneVoice d16 a( <d fs> <fs a>) \appoggiatura { q } <e g>4 |
    r16 a,( <d fs> <fs a>) \appoggiatura { q } <e g>4 |
    r16 \osp #'(-1 . -0.5) a,( a' g  fs e d cs |
    b16) cs'( d g,  fs d' e, cs' |
    d16) cs,( d e  a, d g, cs |
    d16) fs,( g a  d, fs g, cs) |
    \appoggiatura { cs8 } d4. r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    b'4(~ b16 cs ds e) |
    \appoggiatura { e16 } fs2(~ |
    fs16 g a b) \appoggiatura { \slurShapeT b } c4(~ |
    c16 b a g  a g fs e |
    ds8-.) \osp #'(0 . 1) b'(~  b16 a g fs |
    g16 fs e ds  e d c b |
    \stemDown
    c16 b a g \voiceOne a4) |
    \override Parentheses.font-size = #-2
    \oneVoice 
    \tag layout { \grace { a16-\slurShapeU ( } <\parenthesize ds, b')>4 }
      \tag midi { \grace { s16 } << { a'8( b) } \\ { ds,4 } >> }
      r16 d'!-\slurShapeM ( c b |
    
    \barNumberCheck 57
    c4) r16 c( fs a |
    b,4) r16 b( e g |
    a,4) r16 a( ds fs) |
    g,8(\prall a16 b  c8 d16 e) |
    \appoggiatura { e16 } fs8( g16 a) \appoggiatura { a } b8.-\slurShapeN (
      cs!16 |
    d8 a16 fs  d) b'( a g |
    fs16 a d, c  b-.) r g'8-. |
    a8( d)  r16 b( a g |
    
    \barNumberCheck 65
    fs16 a d, c  b-.) r g'8-. |
    a8( d)  r16 b( a g |
    fs16 d' g, fs \hideNoteHead e) \voiceOne cs'8.->(\noBeam |
    b8) s4. |
    \oneVoice \appoggiatura { e,16 } fs4 r8 fs,8-. |
    d'4(~ d16 b) b( g) |
    g4 r8 e8-. |
    e'4(~ e16 cs) cs( as) |
    
    \barNumberCheck 73
    as4 r8 fs-. |
    fs'4-\slurShapeQ (~ fs16 e d cs |
    b4.) \osp #'(-0.5 . -1) e8(~ |
    e8 d16 cs  d e fs b,) |
    b16( as b cs  d e fs b,) |
    b16( as b cs  d e fs b, |
    as8-.) fs-. r <fs fs'>-. |
    <g g'>4-> <as as'>-> |
    
    \barNumberCheck 81
    <cs cs'>4-> d'16( as b fs) |
    <g, g'>4-> <as as'>-> |
    <cs cs'>4-> d'16( as b fs |
    g16 d e cs  d b cs as |
    b16) d( b fs) \appoggiatura { fs } \voiceOne g8 <as cs e> |
    \oneVoice r16  d( b fs) \appoggiatura { fs } \voiceOne g8 <as cs e>->~ |
    \hideNoteHead e'16 s8.  s8 d->(~ |
    d16 cs as b~  b cs as8-.) |
    
    \barNumberCheck 89
    \oneVoice b16-. fs'( d b <as cs e g>4->) |
    r16 fs'( d b <as cs e g>4->)~ |
    \hideNoteHead g'16 s8. s8 \voiceOne fs->-\slurShapeR (~ |
    fs16 e d cs  d b' cs, as' |
    \oneVoice b16) cs,( d e  d b cs as |
    b16) e,( fs g  d b' cs, as') |
    \appoggiatura { as8 } b4. r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2*5 |
    s4 \voiceFour g''8-\slurShapeC ( as, |
    b4) s |
    s2 |
    
    \barNumberCheck 9
    s2*2 |
    b2~ |
    b2 |
    % This measure and 15, ties according to an urtext
    a2~ |
    a2 |
    g2~ |
    g2 |
    
    \barNumberCheck 17
    fs2~ |
    fs4. s8 |
    s2*6 |
    
    \barNumberCheck 25
    s2*16 |
    
    \barNumberCheck 41
    b16 g'-\slurShapeL ^( fs e  fs d e cs |
    \hideNoteHead d16) s4.. |
    s2*6 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s2*6 |
    s4 a16( g) fs(\prall e) |
    s2 |
    
    \barNumberCheck 57
    s2*8 |
    
    \barNumberCheck 65
    s2*2 |
    s4 e'16 cs'( fs, e |
    d16 cs b as  b cs d e) |
    s2*4 |
    
    \barNumberCheck 73
    s2*8 |
    
    \barNumberCheck 81
    s2*4 |
    s4 g, |
    s4 g |
    e'16 e( d cs  b a! g fs |
    g8) s4. |
    
    \barNumberCheck 89
    s2*2 |
    g'16 g( fs e  d cs b a! |
    g4) d'8 cs |
    s2*3 |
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
    s2 |
    \voiceThree fs8 fs'4( e8~ |
    \oneVoice e8 d16 cs  b a g8 |
    \voiceThree fs8) fs'4-\slurShapeA ( e8~ |
    \oneVoice e8 d16 cs  b a g8 |
    \voiceThree fs8) fs'4-\slurShapeB ( e8 |
    \hideNoteHead d8) s4. |
    s2 |
    
    \barNumberCheck 9
    s2*8 |
    
    \barNumberCheck 17
    s2*2 |
    s8 a!16( g  fs g a b |
    cs16 d e cs d4) |
    s2*2 |
    s8 \osp #'(-1 . 0) a8( f'4~ |
    f16 d) d( bf) bf4 |
    
    \barNumberCheck 25
    s8 g-\slurShapeH ( g'4~ |
    g16 e) e( cs) cs4 |
    s8 a-\slurShapeJ ( a'4~ |
    a16 g f e  d f e d |
    \hideNoteHead cs16) s4.. |
    s2*3 |
    
    \barNumberCheck 33
    s2*7 |
    s4. \oneVoice <fs, d'>8->(~ |
    
    \barNumberCheck 41
    \voiceThree d'8 e <d fs> <e g>) |
    s2*2 |
    s4. \oneVoice <fs, d'>8->(~ |
    \voiceThree d'8 e <d fs> <e g>) |
    d4( fs8-.) e-. |
    d4 fs,8-. e-. |
    s2 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s2*4 |
    s4 \clef treble b'' |
    s2*2 |
    \clef bass b,,8_. \clef treble b' b'4->-\tieShapeA ~ |
    
    \barNumberCheck 57
    b16 b a(\prall g) a4~ |
    a16 a g(\prall fs) g4~ |
    g16 g fs(\prall e) fs4 |
    \oneVoice e16( d c b  a) g'( fs e |
    d16) c'-\slurShapeO _( b a  g g fs e |
    \clef bass d8 d,) s4 |
    s2*2 |
    
    \barNumberCheck 65
    s2*3 |
    s4 \voiceThree g8( e') |
    s2 |
    s8 \osp #'(-1 . 0) d,( d'4~ |
    d16 b) b( g) g4 |
    s8 e-\slurShapeV ( e'4~ |
    
    \barNumberCheck 73
    e16 cs) cs( as) as4 |
    s8 fs-\slurShapeP ( fs'4~ |
    fs16 e d cs \oneVoice b d cs b |
    \hideNoteHead as16) s4.. |
    s2*2 |
    \voiceThree fs'8-.[ fs,( fs')] r |
    s2 |
    
    \barNumberCheck 81
    s2*6 |
    s4. \hideNoteHead b,8->(~ |
    b8 e) <d fs>-. <cs e>-. |
    
    \barNumberCheck 89
    s2*2 |
    s4. \hideNoteHead b8->(~ |
    b8 e) <d fs>-. <cs e>-. |
    <b e>4 <b d>8-. <cs e>( |
    <b e>16) s4.. |
    s2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    r4 g_( |
    \voiceTwo fs2) |
    s2 |
    fs2 |
    s2 |
    fs2 |
    \oneVoice d'8[ g( e fs] |
    d8[ g e fs] |
    
    \barNumberCheck 9
    d8[ g e fs)] |
    \osp #'(0 . 2.5) b,16( fs d b b,4) |
    r8 \osp #'(0 . 2.5) b''([ d b] |
    e16 b g e e,4) |
    r8 \osp #'(0 . -2.5) a'([ cs a] |
    d16 a fs d d,4) |
    r8 g'-\slurShapeE ([ b g] |
    cs16 g e cs cs,4) |
    
    \barNumberCheck 17
    r8 \osp #'(0 . 3) fs'([ as fs] |
    b16 fs d b b,4) |
    r8 s \voiceTwo fs''4( |
    e4) d16^( e fs g |
    << 
      { 
        \voiceThree a4) s | 
        s2 | 
      } 
      \new Voice { 
        \voiceTwo a,16( b cs a  d e fs g | 
        \oneVoice a8-.) a,( a,4) | 
      } 
    >>
    \oneVoice r8 \voiceTwo a''4.( |
    g2) |
    
    \barNumberCheck 25
    \oneVoice r8 \voiceTwo g4. |
    a2 |
    \oneVoice r8 \voiceTwo a4. |
    bf2 |
    \oneVoice cs16 a( b! cs  d e f g |
    a16 a, b cs  d e f g |
    a8-.) a,( a,4) |
    r4 r16 fs''( e d |
    
    \barNumberCheck 33
    cs16 e a, g  fs8-.) g-. |
    a8( a,)  r16 fs''( e d |
    cs16 e a, g  fs8-.) g-. |
    a8([ cs d) d,-.] |
    g8-.[ g,-. a'-. a,-.] |
    d4-> r16 a'( cs e) |
    d,,4-> r16 a''( cs e) |
    d,,4-> r8 s
    
    \barNumberCheck 41
    \voiceTwo g'4 a |
    \oneVoice d,4-> r16 a'( cs e) |
    d,,4-> r16 a''( cs e) |
    d,,4.-> s8 |
    \voiceTwo g'4 a |
    b8( g a4) |
    b8( g) a,4 |
    \oneVoice d,4.-> r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    r4 \clef treble b''_(~ |
    b16 cs ds e  fs g a b |
    c4~ c16 b a gs |
    a8-.)[ b-. c-. a-.] |
    b16( a g fs \voiceTwo g fs e ds |
    \oneVoice \clef bass e16 d! c b  c b a g |
    a8-.) b-. c-. c,-. |
    s8 \clef treble \voiceTwo b'8->~ b4 |
    
    \barNumberCheck 57
    b4 b |
    b4 b |
    b4 b |
    s4 a |
    d4 s |
    \clef bass s4 \oneVoice r4 |
    r4 \clef treble r16 b'( a g |
    fs16 a d, c  b8-.) c |
    
    \barNumberCheck 65
    \clef bass d8( d,) \clef treble r16 b''( a g |
    fs16 a d, c  b8-.) cs-. |
    d8-.\noBeam \clef bass b([ cs-.) fs,-.] |
    b8-. fs-. \voiceTwo g4 |
    \oneVoice fs8( fs,) fs'4 |
    r8 \voiceTwo d4. |
    e2 |
    \oneVoice r8 \voiceTwo e4. |
    
    \barNumberCheck 73
    fs2 |
    \oneVoice r8 \voiceTwo fs4. |
    g4 s |
    \oneVoice as16 fs( gs as  b cs d e |
    fs16 fs, gs as  b cs d e |
    fs16 fs, gs as  b cs d e |
    \hideNoteHead fs8) \voiceTwo fs,4. |
    \oneVoice fs8-. <e e'>4-> <cs cs'>8->~ |
    
    \barNumberCheck 81
    q8[ <as as'>( <b b'>-.) <d d'>-.] |
    r8 <e e'>4-> <cs cs'>8->~ |
    q8[ <as as'>( <b b'>-.) <d d'>-.] |
    e8-.[ e'( fs-.) fs,-.] |
    b,4-> r16 as'( cs e) |
    b,,4-> r16 as''( cs e) |
    b,,4.-> <d' b'>8 |
    \voiceTwo e4 fs |
    
    \barNumberCheck 89
    \oneVoice <b, b'>4-> r16 as'( cs e) |
    b,,4-> r16 as''( cs e) |
    b,,4.-> <d' b'>8 |
    \voiceTwo e4 fs |
    g8( e) fs4 |
    g8 \oneVoice e( fs-.) fs,-. |
    <b, b'>4.-> r8 |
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
    s4..-\tweak Y-offset #-2 \p-\tweak Y-offset #-2 \< s16\! |
    s2-\tweak Y-offset #-2 \mf |
    s4..\p\< s16\! |
    s2-\tweak Y-offset #-1 \mf |
    s4..\p\< s16\! |
    s2\mf |
    s4\> s\p |
    s2\cresc
    
    \barNumberCheck 9
    s2 |
    s2-\tweak Y-offset #-1.5 \f |
    s4...\p\< s32\! |
    s4\> s\! |
    s4...\< s32\! |
    s4\> s\! |
    s4...\< s32\! |
    s4\> s\! |
    
    \barNumberCheck 17
    s4...\< s32\! |
    s4\> s8\! s\p |
    s2 |
    s4 s-\tweak Y-offset #1.5 \cresc |
    s2 |
    s4.\f s8\p |
    s2 |
    s4 s\cresc |
    
    \barNumberCheck 25
    s2*2 |
    s2-\tweak Y-offset #-6 \f |
    s2*3 |
    \override DynamicLineSpanner.Y-offset = #-5
    s4 s16 s8.\f |
    s2 |
    
    \barNumberCheck 33
    s4 s16 s8.\p |
    s2 |
    s4 s16 s8.\cresc |
    s2*2 |
    s16\f s4..\p |
    s2\cresc |
    s2 |
    
    \barNumberCheck 41
    s2 |
    s2\f |
    s2*6 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    \override DynamicLineSpanner.Y-offset = #0
    s4\f s\p |
    s2\cresc |
    s4 s-\tweak Y-offset #0 \f |
    s2*4 |
    s4 s\mf |
    
    \barNumberCheck 57
    s2*3 |
    s2\cresc |
    s2 |
    s2\f |
    s2 |
    s4 s16 s8.\p |
    
    \barNumberCheck 65
    s2 |
    s4 s16 s8.\f |
    s2*2 |
    \override DynamicLineSpanner.Y-offset = #-5.5
    s4. s8\p |
    s2 |
    s4 s16 s8.\cresc |
    s2 |
    
    \barNumberCheck 73
    s4. s8\f |
    s2 |
    s4. s8-\tweak Y-offset #1 \p |
    s2\cresc |
    s2*2 |
    s2-\tweak X-offset #-1 -\tweak Y-offset #1 \f |
    s2 |
    
    \barNumberCheck 81
    s2*4 |
    s2-\tweak Y-offset #0.5 \mf |
    s2*3 |
    
    \barNumberCheck 89
    s16 s4..-\tweak Y-offset #-1.5 \f |
    s2*6 |
  }
}

pedal = {
  \repeat volta 2 {
    s2*8 |
    
    \barNumberCheck 9
    s2 |
    s4\sd s-\tweak Y-offset #-1 \su |
    s2 |
    s4\sd s-\tweak Y-offset #-1 \su |
    s2 |
    s4\sd s-\tweak Y-offset #-1 \su |
    s2 |
    s4\sd s-\tweak Y-offset #-1 \su |
    
    \barNumberCheck 17
    s2 |
    s4\sd s-\tweak Y-offset #-1 \su |
    s2*6 |
    
    \barNumberCheck 25
    s2*8 |
    
    \barNumberCheck 33
    s2*5 |
    s4 s16 s8.\sd |
    s4-\tweak Y-offset #-2 \su s16 s8.\sd |
    s2-\tweak Y-offset #-2 \su |
    
    \barNumberCheck 41
    s2 |
    s4 s16 s8.\sd |
    s4-\tweak Y-offset #-2 \su s16 s8.\sd |
    s2\su |
    s2*4 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s2*32 |
    
    \barNumberCheck 81
    s2*4 |
    s4 s16 s8.\sd |
    s4-\tweak Y-offset #-3 \su s16 s8.\sd |
    s2-\tweak Y-offset #-3 \su |
    s2 |
    
    \barNumberCheck 89
    s4 s16 s8.\sd |
    s4-\tweak Y-offset #-3 \su s16 s8.\sd |
    s2\su |
    s2*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 104
    s2*40 |
    
    \barNumberCheck 41
    s2*6 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 4 = 96 s8 \tempo 4 = 88 s |
    \tempo 4 = 80 s2 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    \tempo 4 = 104
    s2*40 |
    
    \barNumberCheck 89
    s2*5 |
    \tag layout { s2*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 4 = 96 s8 \tempo 4 = 88 s |
          \tempo 4 = 80 s2 |
        }
        {
          s8 \tempo 4 = 92 s \tempo 4 = 88 s \tempo 4 = 76 s |
          \tempo 4 = 60 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2*5 \break
  \grace { s16 } s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*5 \pageBreak
  
  % page 2
  s2*5 \break
  s2*5 \break
  s2*4 \break
  s2*4 \break
  s2*5 \pageBreak
  
  % page 3
  s2*4 \break
  s2*4 \break
  s2*5 \break
  s2*5 \break
  s2*5 \pageBreak
  
  % page 4
  s2*5 \break
  s2*5 \break
  s2*5 \break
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
