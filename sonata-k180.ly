%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.180"
  source = "https://s9.imslp.org/files/imglnks/usimg/c/c9/IMSLP626986-PMLP482525-Sonata_K._180_(as_L._272).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (-0.25 . 0) (-0.25 . 0))
                      ) \etc
slurShapeB = \shape #'((0.25 . 0) (0.25 . 0) (-0.5 . 0) (-0.5 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -2))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc
slurShapeF = \shape #'((0 . -0.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 2.5) (0.25 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . -1) (-1 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 2.5) (0.25 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeL = \shape #'((0 . 1) (-1 . -1) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'((0 . 1) (-1 . -1) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key g \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \osp #'(2.5 . 0) g'4( g') \appoggiatura { g16 } fs4(\prall e8 d |
    g2 \tag layout { d)\prallprall } \tag midi { d)\prall } |
    r8 c'( b e,  d a' g b, |
    a8 g' fs e  d c b a |
    b8) c'-\slurShapeA ( b e,  d a' g b, |
    a8 g' fs e  d c b a |
    b8)-\slurShapeB ( c cs d  ds e fs g |
    a8 g fs e  d! c! b a |
    
    \barNumberCheck 9
    b8)( c cs d  ds e fs g |
    a8 g fs e  d! c! b a |
    b4) b'(~  b8 g fs g |
    \appoggiatura { gs8 } a2~  a8) fs( e fs) |
    \appoggiatura { fs8 } g2~  g8 e( d e) |
    \appoggiatura { e8 } fs2  r4 a8( g |
    fs8 e d cs  d4-.) e-. |
    fs8( e d cs  d a a' g |
    
    \barNumberCheck 17
    fs8 e d cs  d4-.) e-. |
    \osp #'(0 . -1.5) fs8( d a d  g b, cs e |
    fs8 d a fs'  g b, cs e |
    fs8 d a fs'  g e cs g |
    a8) a'( fs d  b d g b) |
    e,(\prall d cs b  a4) e'-. |
    a8( g fs e  fs d e cs) |
    a'8( fs d a  fs d) r4 |
    
    \barNumberCheck 25
    r4 <fs' a>8( <e g>  <d fs>4-.) <cs e>-. |
    a'8( fs d a  fs d) r4 |
    r4 <fs' a>8( <e g>  <d fs>4-.) <cs e>-. |
    fs8-\slurShapeD ( d e fs  g a b cs |
    d8 a b g  fs e d cs |
    d8 fs ds e  b d cs e |
    d8 a' g b  a g fs e |
    d8 fs ds e  b d cs e |
    
    \barNumberCheck 33
    d8 a' g b  a g fs e |
    d8 a g b  a g fs e |
    \clef bass d a g b  a g fs e |
    d2.) r4 \clef treble |
  }
  \repeat volta 2 {
    \osp #'(3 . 0) d'4( d') \appoggiatura { d16 } cs4-\slurShapeE (\prall
      b8 a |
    d2) \tag layout { a'-\slurShapeF (~\prallprall } \tag midi { a(~\prall } |
    a8 fs d a  fs d) r4 |
    a''8( fs d a  fs d) r4 |
    
    \barNumberCheck 41
    a''8( fs d a  fs d) r4 |
    r4 fs'8( g fs2) |
    r4 \voiceOne fs8( g fs2) |
    \oneVoice r4 \voiceOne fs8( g fs2) |
    \oneVoice r4 \voiceOne fs8( g fs2) |
    \oneVoice r4 \voiceOne fs8( gs fs2) |
    \oneVoice r4 \voiceOne fs8( gs fs2) |
    \oneVoice r4 \voiceOne fs8( gs fs2) |
    
    \barNumberCheck 49
    \oneVoice r4 \voiceOne fs8( gs fs2) |
    \oneVoice r4 \voiceOne fs8( gs fs2) |
    \oneVoice r4 \voiceOne gs8( a gs2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    
    \barNumberCheck 57
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice r4 \voiceOne a8( b a2) |
    \oneVoice g8-\slurShapeH ( c b a  g c b a |
    g8 c b a  g c b a |
    b8 g d b'  c e, fs a |
    b8 g d b'  c e, fs a |
    b8 g d b'  c a fs c |
    d8) d'-\slurShapeI ( c b  a g fs e |
    
    \barNumberCheck 65
    fs8 g a g  fs e d c |
    b8 e d c  b a g fs) |
    b'8( g d b  g d) r4 |
    r4 << { b''8( c b4-.) a-. } \\ { \voiceThree g2 s4 } >> |
    b8( g d b  g d) r4 |
    r4 << { b''8( c b4-.) a-. } \\ { \voiceThree g2 s4 } >> |
    g8( fs e d  e fs g a |
    b8 c d c  b a g fs |
    
    \barNumberCheck 73
    g8 b gs a  e g fs a |
    g8 b, a c  b a g fs |
    g8) b'( gs a  e g fs a |
    g8 b, a c  b a g fs |
    g8 b, a c  b a g fs) |
    g'8-\slurShapeL ( b, a c  b a g fs) |
    g'8-\slurShapeM ( b, a c  b a g fs |
    \osp #'(0 . -0.5) g8)( b d g  b, d g b |
    
    \barNumberCheck 81
    d,8 g b d  g, b d g) |
    \tag layout { g,2.\prallprall } \tag midi { g\prall } r4 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*32 |
    
    \barNumberCheck 33
    s1*4 |
  }
  \repeat volta 2 {
    s1*4 |
    
    \barNumberCheck 41
    s1*2 |
    s4 \voiceFour e''2. |
    s4 ds2. |
    s4 e2. |
    s4 ds2. |
    s4 e2. |
    s4 ds2. |
    
    \barNumberCheck 49
    s4 ds2. |
    s4 ds2. |
    s4 e2. |
    s4 <ds fs>2. |
    s4 <ds fs>2. |
    s4 e2. |
    s4 f2. |
    s4 e2. |
    
    \barNumberCheck 57
    s4 <d fs!>2. |
    s4 <d fs>2. |
    s1*6 |
    
    \barNumberCheck 65
    s1*3 |
    s4 d8( e d2) |
    s1 |
    s4 d8( e d2) |
    s1*2 |
    
    \barNumberCheck 73
    s1*8 |
    
    \barNumberCheck 81
    s1*2 |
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
    R1 |
    g4( g') \appoggiatura { g16 } fs4(\prall e8 d |
    g2 b, |
    c2 d |
    <g, g'>2) b( |
    c2 d |
    g,4) g'( fs e |
    d4 e fs d |
    
    \barNumberCheck 9
    g,4) g'-\slurShapeC ( fs e |
    d4 e fs d |
    g8 d b g g,2) |
    \osp #'(0 . 2) fs''8( d a fs fs,2) |
    \osp #'(0 . 2) e''8( cs g e e,2) |
    \osp #'(0 . 2) d''8( a fs d d,2) |
    r4 a'''8( g  fs e d cs) |
    d,,2 r |
    
    \barNumberCheck 17
    r4 a'''8( g  fs e d cs) |
    \addStaccato {
      d,,4 d'' d,, d'' |
      d,,4 d'' d,, d'' |
      d,,4 d'' e,, e'' |
      fs,,4 fs'' g,, g'' |
    }
    a,,4-. a'(~  a8 g fs e |
    fs4 g a-.) a,-. |
    d,2. \osp #'(0 . 3) a''8( a, |
    
    \barNumberCheck 25
    d,4-.) g-. a2( |
    d,2.) a''8( a, |
    d,4-.) g-. \osp #'(2.5 . 0) a2( |
    d2 e |
    fs4 g a-.) a,-. |
    d4( fs g e |
    fs4 g a-.) a,-. |
    d4( fs g e |
    
    \barNumberCheck 33
    fs4 g a-.) a,-. |
    d4( g a) a,-. |
    \osp #'(0 . 1) d4( g, a) a,-. |
    d2. r4 |
  }
  \repeat volta 2 {
    R1 |
    d'4( d') \appoggiatura { d16 } cs4(\prall b8 a |
    d2) r4 \osp #'(0 . 3) a8( a, |
    d,2.) \osp #'(0 . 3) a''8( a, |
    
    \barNumberCheck 41
    d,2.) a''8-\slurShapeG ( a, |
    d,4) \clef treble d''' d d |
    c!4 c c c |
    b4 b b b |
    <a c>4 q q q |
    b4 b b b |
    <as cs>4 q q q |
    b4 b b b |
    
    \barNumberCheck 49
    <a! cs>4 q q q |
    <gs bs>4 q q q |
    <gs cs>4 q q q |
    <fs a b>4 q q q |
    q4 q q q |
    <e a c>4 q q q |
    <f a b d>4 q q q |
    <e a c>4 q q q |
    
    \barNumberCheck 57
    <d fs! a c>4 q q q|
    q4 q q q |
    <d g b>4 <d fs a c> <d g b> <d fs a c> |
    <d g b>4 <d fs a c> <d g b> <d fs a c> |
    \addStaccato {
      \clef bass g,,4 g'' g,, g'' |
      g,,4 g'' g,, g'' |
      g,,4 g'' a,, a'' |
      b,,4 \clef treble b'' \clef bass c,, \clef treble c'' |
    }
    
    \barNumberCheck 65
    \clef bass d,,4-. d'2-\slurShapeJ ( fs,4 |
    g4 c, d-.) d,-. |
    g2. \osp #'(0 . 2.5) g'8( d |
    g,4-.) c( d-.) d,-. |
    g2. g'8-\slurShapeK ( d |
    g,4-.) c( d-.) d,-. |
    g'4( b c a |
    b4 c d-.) d,-. |
    
    \barNumberCheck 73
    g4( b c a |
    b4 c d-.) d,-. |
    g4( b c a |
    b4 c d-.) d,-. |
    g4( c, d-.) d,-. |
    g'4( c, d-.) d,-. |
    \osp #'(-0.5 . -1) g4( c d) d,-. |
    g2 g |
    
    \barNumberCheck 81
    g2 g |
    g2. r4 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #-5
    s1\f |
    s1*3 |
    s8 s2..\p |
    s1 |
    \override DynamicLineSpanner.Y-offset = #1
    s2 s4.\< s8\! |
    s4.\> s8\! s2 |
    
    \barNumberCheck 9
    s2 s4.\< s8\! |
    s4.\> s8\! s2 |
    s4 s2.\f |
    s1*5 |
    
    \barNumberCheck 17
    s1*8 |
    
    \barNumberCheck 25
    s1*7 |
    s8 s2..\p |
    
    \barNumberCheck 33
    s1 |
    s1\cresc |
    s1 |
    s1\f |
  }
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #0
    s1\f |
    s1*3 |
    
    \barNumberCheck 41
    s1 |
    s4 s2.\p |
    s1*3 |
    s1\cresc |
    s1*2 |
    
    \barNumberCheck 49
    s1*3 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s1\f |
    s1*4 |
    
    \barNumberCheck 57
    s1*2 |
    s1\f |
    s1*5 |
    
    \barNumberCheck 65
    s1*6 |
    s1\p\cresc |
    s2 s-\tweak Y-offset #0.5 \f |
    
    \barNumberCheck 73
    s1*2 |
    s8 s2..\p |
    s1 |
    s1\cresc |
    s1*2 |
    s1\f |
    
    \barNumberCheck 81
    s1*2 |
  }
}

pedal = {
  \repeat volta 2 {
    s1*8 |
    
    \barNumberCheck 9
    s1*2 |
    s4 s2.\sd |
    s4\su s2.\sd |
    s4\su s2.\sd |
    s4\su s2.\sd |
    s1\su |
    s1 |
    
    \barNumberCheck 17
    s1*7 |
    s1\sd |
    
    \barNumberCheck 25
    s1\su |
    s1-\tweak Y-offset #-1 \sd |
    s1\su |
    s1*5 |
    
    \barNumberCheck 33
    s1*4 |
  }
  \repeat volta 2 {
    s1*2 |
    s1\sd |
    s1 |
    
    \barNumberCheck 41
    s1 |
    s4\su s2.\sd |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    
    \barNumberCheck 49
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1-\tweak Y-offset #1 \sd } \tag midi { s\sud } |
    \tag layout { s1-\tweak Y-offset #1 \sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    s1 |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    \tag layout { s1\sd } \tag midi { s\sud } |
    
    \barNumberCheck 57
    \tag layout { s1\sd } \tag midi { s\sud } |
    s1 |
    s1\su |
    s1*5 |
    
    \barNumberCheck 65
    s1*2 |
    s1\sd |
    s1\su |
    s1\sd |
    s1\su |
    s1*2 |
    
    \barNumberCheck 73
    s1*7 |
    s1\sd |
    
    \barNumberCheck 81
    s1 |
    s1\su |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro vivo" 2 = 108
    s1*32 |
    
    \barNumberCheck 33
    s1*2 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
    \tempo 2 = 80 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 108
    s1*4 |
    
    \barNumberCheck 41
    s1*40 |
    
    \barNumberCheck 81
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
          \tempo 2 = 80 s1 |
        }
        {
          s4 \tempo 2 = 96 s \tempo 2 = 84 s \tempo 2 = 72 s |
          \tempo 2 = 66 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  s1*4 \break
  s1*4 \break
  \grace { s8 } s1*4 \break
  s1*4 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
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
