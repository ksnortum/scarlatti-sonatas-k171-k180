%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.178"
  source = "https://ks15.imslp.org/files/imglnks/usimg/c/c6/IMSLP626984-PMLP482262-Sonata_K._178_(as_L._162).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0.5) (-1 . -1) (0 . -1) (0 . 0))
                        ((0 . 0) (0 . 0) (5.5 . 0) (5.5 . -0.5))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0.5 . 1) (0.5 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key d \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    d''8( d, cs') |
    b8(\prall a g) |
    a'8( a, g') |
    fs8(\prall e d) |
    cs4. |
    d4( a'8) |
    b16( a g fs e d |
    cs16 b a g fs e) |
    
    \barNumberCheck 9
    R4. |
    \osp #'(0 . 2.5) a16( b cs d e fs |
    a,4) r8 |
    cs16( d e fs g a |
    cs,4) r8 |
    e16( fs g a b cs |
    d16 a fs d fs a |
    d16 a fs d fs a |
    
    \barNumberCheck 17
    d16 a fs d fs a |
    \addStaccato {
      d8) a f |
      d8 b gs |
    }
    e4.-> |
    <gs f'>4.( |
    <a e'>4. |
    <a ds>4.) |
    e'8( b') e,-. |
    
    \barNumberCheck 25
    d8( b') d,-. |
    \osp #'(-0.5 . -1)cs!16( a' e cs a e') |
    r16 b'( gs e b d) |
    r16 a'( e cs a e') |
    r16 b'( gs e b d |
    cs8-.) cs'-. a-. |
    a,8-.\noBeam b8.(\trill a32 b |
    a16) a'( e cs a e') |
    
    \barNumberCheck 33
    r16 b'( gs e b d) |
    r16 a'( e cs a e') |
    r16 b'( gs e b d |
    cs8-.) cs'-. a-. |
    a,8-. b8.(\trill a32 b |
    cs8-.) cs'-. a-. |
    a,8-. b8.(\trill a32 b |
    a4) r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    a4 r8 |
    <c a'>4.( |
    <b g'>8-.) r r |
    <d b'>4.( |
    <cs! a'>8-.) r r |
    <e cs'>4.( |
    b'16) b,-\slurShapeA ( b' a! g! fs |
    g16 fs e d cs b) |
    
    \barNumberCheck 49
    << 
      { 
        \voiceOne s8 fs'4(~ |
        fs8 e4) |
        s8 fs4(~ |
        fs8 e4) |
        s8 fs4-\slurShapeC (~ |
        fs8 e4 |
      } 
      \new Voice {
        \voiceFour as,8-. fs'( fs, |
        g4. |
        as8-.) fs'( fs, |
        g4. |
        as8-.) fs'( fs, |
        g4.) |
      } 
    >>
    \oneVoice ds'8-.) fs( c |
    b8-.) e4( |
    
    \barNumberCheck 57
    ds8-.) fs( c |
    b8-.) e4( |
    a8 cs,! d) |
    \acciaccatura { a'8 } g( fs e) |
    fs8-. g-. a-. |
    b16( a g fs e d |
    cs16 a' e cs a g') |
    r16 a( fs d a fs') |
    
    \barNumberCheck 65
    r16 a( e cs a g') |
    r16 a( fs d a fs') |
    r16 a( e cs a g' |
    fs8-.) d'-. d,-. |
    d8-. \afterGrace 15/16 e4-\slurShapeB (\trill { d32 e } |
    d16) a'( fs d a fs') |
    r16 a( e cs a g') |
    r16 a( fs d a fs') |
    
    \barNumberCheck 73
    r16 a( e cs a g' |
    fs8-.) d'-. d,->~ |
    d8 e8.(\trill d32 e |
    fs8-.) d'-. d,,_>~ |
    d8 e8.(\trill d32 e |
    d4.->) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R4.*4 |
    \clef treble a'8( a, g') |
    fs8(\prall e d) |
    \clef bass 
    g,4.( |
    a4.) |
    
    \barNumberCheck 9
    d8( d, d') |
    cs8(\prall b a) |
    fs'8( fs, fs') |
    e8(\prall d cs) |
    a'8( a, a') |
    g8(\prall fs e |
    d4.) |
    d,4.-> |
    
    \barNumberCheck 17
    d,4.-> |
    d4-> r8 |
    R4. |
    <e' d'>8 q q |
    q8 q q |
    <e c'>8 q q |
    q8 q q |
    <gs d'! e>8 q q |
    
    \barNumberCheck 25
    q8 q q |
    <a, a'>4 r8 |
    <e e'>4 r8 |
    <a a'>4 r8 |
    <e e'>4 r8 |
    a4( cs8 |
    d8 e-.) e,-. |
    <a a'>4 r8 |
    
    \barNumberCheck 33
    <e e'>4 r8 |
    <a a'>4 r8 |
    <e e'>4 r8 |
    a4( cs8 |
    d8 e-.) e,-. |
    a4( cs8 |
    d8 e-.) e,-. |
    <a a'>4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    a'8( a, g'!) |
    fs8(\prall e d |
    g8 g, a') |
    gs8(\prall fs e |
    a8 a, b') |
    as8(\prall gs fs |
    b8 cs d |
    e,8-.) fs-. g-. |
    
    \barNumberCheck 49
    fs4. |
    r8 << { \osp #'(0 . -1) g8( e'~ | e4.) | } \\ { g,4( | fs4.) | } >> 
    r8 << { \osp #'(0 . -1) g8( e'~ | e4.) | } \\ { g,4( | fs4.) | } >> 
    r8 << { g8( e' | fs4.) | } \\ { g,4( | a4.) | } >>
    r8 << { \osp #'(0 . -1) g8( e' | fs4.) | } \\ { g,4( | a4.) | } >> 
    % bar number 57 is above
    r8 << { g8( e' | d!4.~ | d4 cs8) | } \\ { g4( | fs4. | e4.) | } >>
    \addStaccato {
      <d d'>8 e fs |
      g8 a b |
    }
    <a, a'>4 r8 |
    <d, d'>4 r8 |
    
    \barNumberCheck 65
    <a' a'>4 r8 |
    <d, d'>4 r8 |
    <a' a'>4 r8 |
    <d, d'>4 fs'8( |
    g8 a-.) a,-. |
    <d, d'>4-> r8 |
    <a a'>4 r8 |
    <d d'>4 r8 |
    
    \barNumberCheck 73
    <a a'>4 r8 |
    <d d'>4 fs'8( |
    g8 a-.) a,-. |
    d4( fs8 |
    g8 a-.) a,-. |
    <d, d'>4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\mf |
    s4.*4 |
    s4\< s8\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 9
    s4\> s8\! |
    s4.\mf |
    s4. |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 17
    s4.*3 |
    s4\> s8\! |
    s4.\mf |
    s4.*2 |
    \tag layout { s4.\sf } \tag midi { s8\ff s4\mf } |
    
    \barNumberCheck 25
    \tag layout { s4.\sf } \tag midi { s8\ff s4\mf } |
    s4.\f |
    s4.*5 |
    s16 s\p s4 |
    
    \barNumberCheck 33
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4.*4 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s4.\mf |
    s4. |
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4. |
    
    \barNumberCheck 49
    s8 s4-\tweak Y-offset #-8.5 \mf |
    s4.*5 |
    s8 s4\p |
    s4. |
    
    \barNumberCheck 57
    s4. |
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4.* 2 |
    
    \barNumberCheck 65
    s4.*5 |
    s16 s\p s4 |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 73
    s4. |
    s4.-\tweak Y-offset #-5 \f |
    s4.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Vivo" 4. = 96
    s4.*32 |
    
    \barNumberCheck 33
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
    \tempo 4. = 66 s4. |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \tempo 4. = 96
    s4.*32 |
    
    \barNumberCheck 73
    s4.*4 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
          \tempo 4. = 66 s4. |
        }
        {
          \tempo 4. = 84 s8 \tempo 4. = 72 s \tempo 4. = 63 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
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
