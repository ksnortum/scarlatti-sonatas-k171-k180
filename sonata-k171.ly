%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.171"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/d/d1/IMSLP626977-PMLP480603-Sonata_K._171_(as_L._77).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.25) (0 . 0.25))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.25) (0 . 0.25))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key g \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''8( d16 b e c |
    d8-.) \osp #'(-1 . 0) b16( g c a |
    b16-.) c32-\slurShapeA ( d c4-\insideSlur \prall |
    b16-.) c32-\slurShapeA ( d c4-\insideSlur \prall |
    b16-.) c32-\slurShapeB ( d c4-\insideSlur \prall |
    b16 a g fs g8-.) |
    r16 b32( e d4~ |
    d16) b32( e d4~ |
    
    \barNumberCheck 9
    d16) b32( e d8.[ c16] |
    b16 a) g-. fs-. g8-. |
    r16 b32([ a']  g16-.) fs-. e-. d-. |
    cs16( b) a-. g-. fs-. e-. |
    r16 a32([ g']  fs16-.) e-. d-. cs-. |
    b16( a) g-. fs-. e-. d-. |
    r16 cs'32([ d]  e16 fs) fs( g) |
    r16 cs,32([ d]  e16 fs) fs( g) |
    
    \barNumberCheck 17
    r16 gs->( a) g-. fs-. e-. |
    d16-. cs-. b-. a-. a( gs) |
    a'16-. g!32( fs e4~ |
    e16 fs32 g) e4(\prall |
    d16 e32 fs) d4(\prall |
    cs16 d32 e) \osp #'(0.5 . 0) g,4(\prall |
    \override Parentheses.font-size = #-2
    % First beat, fs is an eighth note in source
    \parenthesize fs16-.)\noBeam d'32( b a4_~ |
    a16) fs'32( d a4~ |
    
    \barNumberCheck 25
    a16) a'32( fs a,4) |
    r16 fs'32([ e]  d16 cs) gs( a) |
    as16( b) cs( d) e8-.\prall |
    r16 d32( b) a4(~\prall |
    a16 fs'32 d) a4-\slurShapeC (_~\prall |
    a16 a'32 fs) a,4\prall |
    r16 d'-. d( a) a( fs) |
    fs16([ d) d( a)] \grace { e'32( } e16.)(\trill d64 e |
    
    \barNumberCheck 33
    fs16 d') d( a) a( fs) |
    fs16([ d) d( a)] \grace { e'32( } e16.)(\trill d64 cs |
    d4.) |
  }
  \repeat volta 2 {
    r16 b32( a) gs4\prall |
    r16 c32( b) a4\prall |
    r16 d32( c) b4\prall |
    r16 c32[-\slurShapeD ( b']  a16-.) g-. fs-. e-. |
    ds16( c) b-. a-. g!-. fs-. |
    
    \barNumberCheck 41
    r16 b32[-\slurShapeE ( a']  g16-.) f-. e-. d-. |
    cs16( bf) a-. g-. f-. e-. |
    r16 d'32[( e]  f16 gs) gs( a) |
    r16 c,32[( d]  e16 gs) gs( a) |
    r16 b,32[( c]  d16 gs) gs( a) |
    r16 c,32[( d]  e16 gs) gs( a) |
    r16 b,32[( c]  d16 fs!) fs( g!) |
    r16 a,32[( b]  c16 fs) fs( g) |
    
    \barNumberCheck 49
    r16 d32[( c']  b16-.) a-. g-. fs-. |
    e16( d) c-. b-. a-. g-. |
    d'16-. c32( b a4~ |
    a16 b32 c) a4(\prall |
    g'16-.) fs32( e d4) |
    \acciaccatura { d8 } c16-. b32( a) a4 |
    \acciaccatura { a'8 } g16-. fs32( e d4~ |
    d16) b'32-\slurShapeF ( g d4~ |
    
    \barNumberCheck 57
    d16) d'32( b d,4) |
    r16 b'32[( a]  g16 fs) cs( d) |
    r16 d32[( e fs16 g]) \grace { a32( } a16.)(\trill g64 a) |
    r16 g32( e) d4(~\prall |
    d16 b'32 g) d4-\slurShapeG (~\prall |
    d16 d'32 b) d,4\prall |
    r16 d'-. d( b) b( g) |
    g16[( e) e( a])  a16.(\trill g64 a |
    
    \barNumberCheck 65
    b16 g) g( d) d( b) |
    b16[( g) g( a])  a16.(\trill g64 fs |
    g4.->) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R4.*2 |
    \clef treble \osp #'(0 . 1) g'8_( a-> d, |
    g8 a-> d, |
    g8 a-> d, |
    \clef bass g,4.) |
    g8. g'16-. fs-. d-. |
    g,8. g'16-. fs-. d-. |
    
    \barNumberCheck 9
    g,8. g'16-. fs-. d-. |
    g,4. |
    \addStaccato {
      g'8 g g |
      g8 r r |
      fs8 fs fs |
      fs8 r r|
    }
    e8-. e( d |
    <cs e>8) q( <b d> |
    
    \barNumberCheck 17
    <a e'>8) r r |
    R4. |
    a8. a'16-. g-. fs-. |
    g,8. g'16-. fs-. e-. |
    fs,8. fs'16-. e-. d-. |
    e,8. e'16-. d-. cs-. |
    d,8. d'16-. cs-. a-. |
    d,8. d'16-. cs-. a-. |
    
    \barNumberCheck 25
    d,8. d'16-. cs-. a-. |
    d,8( e fs |
    g8 a) a,-. |
    d,8. d'16-. cs-. a-. |
    d,8. d'16-. cs-. a-. |
    d,8. d'16-. cs-. a-. |
    d8( e fs |
    g8 a) a,_( |
    
    \barNumberCheck 33
    d,8 e fs |
    g8 a) a( |
    d,4.) |
  }
  \repeat volta 2 {
    d'8. d'16-. c-. b-. |
    c,8. c'16-. b-. a-. |
    b,8. b'16-. a-. gs-. |
    \addStaccato {
      a8 a a |
      b8 r r |
      
      \barNumberCheck 41
      <e g>8 q q |
      <a, a'> r r |
      <d f>8 q q |
      <c e>8 q q |
      <b d>8 q q |
      <c e>8 q q |
      <b d>8 q q |
      <a c>8 q q |
      
      \barNumberCheck 49
      <b d>8 q q |
      <c e>8 q q |
    }
    d,8. d'16-. c-. b-. |
    c,8. c'16-. b-. a-. |
    b,8. b'16-. a-. g-. |
    a,8. a'16-. g-. fs-. |
    g8. g'16-. fs-. d-. |
    g,8. g'16-. fs-. d-. |
    
    \barNumberCheck 57
    g,8. g'16-. fs-. d-. |
    g,8( a b |
    c8 d) d,_( |
    g,8.) g'16-. fs-. d-. |
    g,8. g'16-. fs-. d-. |
    g,8. g'16-. fs-. d-. |
    g8( a b |
    c8 d) d,( |
    
    \barNumberCheck 65
    \addStaccato {
      <g, g'>8) <a a'> <b b'> |
      <c c'>8 <d d'> <d, d'> |
    }
    <g g'>4.-> |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s8\f s4\mf |
    s4.*2 |
    s4.\cresc |
    s4. |
    s4.\f |
    s4.-\tweak Y-offset #-2 \p |
    s4.-\tweak Y-offset #-1.5 \cresc
    
    \barNumberCheck 9
    s4. |
    s4.-\tweak Y-offset #-2 \f |
    s4.\p |
    s8\f\> s4\p |
    s4. |
    s8\f\> s4\p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4. |
    
    \barNumberCheck 17
    r16 s8-\tweak Y-offset #-1.5 \f s8.-\tweak Y-offset #-1.5 \p |
    s4 \tag layout { s8\sf } \tag midi { s16\f s\p } |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 25
    s4.*2 |
    s4 \tag layout { s8\sf } \tag midi { s\ff } |
    s4.\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s8\> s4\p |
    s4 \grace { s32-\tweak Y-offset #-2 ^\pocoRit } s8 |
    s4. |
  }
  \repeat volta 2 {
    s4.\mf |
    s4.-\tweak Y-offset #-1 \cresc |
    s4. |
    s4.\f |
    s8-\tweak Y-offset #0.5 \> s4-\tweak Y-offset #0 \p |
    
    \barNumberCheck 41
    s4. |
    s16-\tweak Y-offset #1.5 \> s\! s4 |
    s4. |
    s4.\cresc |
    s4.\mf |
    s4.\p |
    s4.-\tweak Y-offset #-0.5 \cresc |
    s4. |
    
    \barNumberCheck 49
    s4.\f |
    s8\> s4\p |
    s4. |
    s4.\cresc |
    s4. |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 57
    s4.*3 |
    s4.\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 65
    s4. |
    s4.^\rall |
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 66
    s4.*32 |
    
    \barNumberCheck 33
    s4. |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 60 s8 \tempo 4. = 56 s \tempo 4. = 52 s |
    \tempo 4. = 48 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 66
    s4.*5 |
    
    \barNumberCheck 41
    s4.*24 |
    
    \barNumberCheck 65
    s4. |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 60 s8 \tempo 4. = 56 s \tempo 4. = 52 s |
          \tempo 4. = 48 s4. |
        }
        {
          \tempo 4. = 58 s8 \tempo 4. = 52 s \tempo 4. = 46 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*5 \break
  s4.*5 \break
  s4.*5 \break
  s4.*6 \break
  s4.*5 \break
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
