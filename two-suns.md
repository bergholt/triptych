# Two Suns - Axes & Dichotomies

*A structural, acoustic, and semiotic analysis of **Sun: 72 Poems for 72 Solar Eclipses** (2026) and **Solen stod** (2024).*

> Primary documentation & source repository: [github.com/bergholt/triptych/blob/main/README.md](https://github.com/bergholt/triptych/blob/main/README.md)

---

## Contents

1. [The Eighteen Dichotomies](#2-the-eighteen-dichotomies)
2. [Five Analytical Models](#3-five-analytical-models)
   - [3.1 Greimasian Semiotic Squares & Actantial Inversion](#31-greimasian-semiotic-squares--actantial-inversion)
   - [3.2 The Mixed-Radix Positional Clock](#32-the-mixed-radix-positional-clock)
   - [3.3 The Hjelmslevian Quadripartite Matrix](#33-the-hjelmslevian-quadripartite-matrix)
   - [3.4 The Spectral-Harmonic State Space](#34-the-spectral-harmonic-state-space)
   - [3.5 The Peircean Triadic Model](#35-the-peircean-triadic-model)
3. [Rhythmanalysis: Saros, Prolog, and Kamasi Washington](#4-rhythmanalysis-saros-prolog-and-kamasi-washington)
4. [Further Theoretical Horizons](#5-further-theoretical-horizons)
5. [Executable Verification (`sun_clock.pl`)](#6-executable-verification-sun_clockpl)
6. [Primary Texts](#7-primary-texts)
   - [*Solen stod* (2024)](#solen-stod-2024)
   - [*Sun: 72 Poems for 72 Solar Eclipses* (2026)](#sun-72-poems-for-72-solar-eclipses-2026)
7. [References & Links](#8-references--links)

---


---

## 1. Eighteen Dichotomies

| # | Axis | Pole A (*Sun* / Formal) | Pole B (*Solen stod* / Somatic) |
|---|---|---|---|
| 1 | **Form** | Closed $3 \times 3 \times 4 \times 2$ lattice | Unsegmented 18-line breath |
| 2 | **Motion** | Cyclical Saros wheel (1179–2459) | Standing overhead light (*solen stod*) |
| 3 | **Geography** | Nowhere (drops latitude) | Named ground (*Pittsfields*, *jord fra et hegn*) |
| 4 | **Rhythm** | Linear Prolog *dressage* & 110 Hz drone | Kamasi Washington doubled jazz beats |
| 5 | **Etymology** | Latinate lexicon (`align`, `vertically`, etc.) | Germanic pair (`thicken`, `now`) |
| 6 | **Harmonic Root** | Grounded on partial 1 (`a`, `m`, `y`) | Unmoored above fundamental (`thicken`, `now`) |
| 7 | **Phase Shift** | Pre-1828 poems (1–36, rooted attack) | Post-1828 poems (37–72, suspended attack) |
| 8 | **Acoustics** | Continuous overtones (partials 1–11) | `l`-letter silences (partial 0 apertures) |
| 9 | **Integrity** | Spotless runtime proof (`self_check/0`) | Organic thickening (*fejlslagen mælk*) |
| 10 | **Optics** | Astronomical syzygy (moon & sun) | Domestic shade (*parasollerne* in *solens kumme*) |
| 11 | **Temporality** | Substitution strides (18 / 72 / 216 / 649 yr) | Soft passing drift (*tid til tid*) |
| 12 | **Deixis** | Temporal shifter (*now*) | Embodied pronouns (*dit* / *min*) |
| 13 | **Sign Plane** | Saussurean *langue* (skeleton) | Saussurean *parole* (smudge, mascara) |
| 14 | **Experience** | Repeatable *present* (timestamp) | Unrepeatable *presence* (warmth) |
| 15 | **Sequence** | Prose promise (*apertures* → *apparitions* → *auguries*) | Code calendar (*apertures* → *auguries* → *apparitions*) |
| 16 | **Ontology** | Four Prolog textbooks (closed rule) | One Derrida/Joyce volume (deconstructive floor) |
| 17 | **Medium** | Virtual code (Prolog, Haskell, Lean, BQN) | Physical codex (Forlaget Akse, 152 g) |
| 18 | **Horizon** | 3 May 2459 (*now, apparitions emerge*) | Cupped palm (*dit hoveds kind i min hånd*) |

---

## 3. Five Analytical Models

### 3.1 Greimasian Semiotic Squares & Actantial Inversion

#### A. Internal Semiotic Square of *Sun* (Code vs. Presence)

```text
                          COMPLEX TERM (S1 + S2)
                Sun as a machine speaking in present tense
                                    │
             ┌──────────────────────┴──────────────────────┐
             ▼                                             ▼
┌─────────────────────────┐                   ┌─────────────────────────┐
│    S1: SYSTEM / FORM    │◀═══ Contrariety ═▶│  S2: DEIXIS / PRESENCE  │
│  Closed Prolog lattice  │                   │  The shifter "now"      │
│  Deterministic Saros    │                   │  Living witness (2026)  │
└────────────┬────────────┘                   └────────────┬────────────┘
             │   ╲                                     ╱   │
             │     ╲         Contradiction           ╱     │
             │       ╲                             ╱       │
  Deixis of  │         ╲                         ╱         │  Deixis of
    Code     │           ╲                     ╱           │  Experience
 (Machine    │             ╲                 ╱             │  (Somatic
  Legibility)│               ╲             ╱               │   Substance)
             │                 ╲         ╱                 │
             │                   ╲     ╱                   │
             │                     ╲ ╱                     │
             │                     ╱ ╲                     │
             │                   ╱     ╲                   │
             │                 ╱         ╲                 │
             │               ╱             ╲               │
             │             ╱                 ╲             │
             │           ╱                     ╲           │
             │         ╱                         ╲         │
             │       ╱                             ╲       │
             ▼     ╱                                 ╲     ▼
┌─────────────────────────┐                   ┌─────────────────────────┐
│ ¬S2: NON-PRESENCE       │◀ - Subcontrariety ▶│ ¬S1: NON-SYSTEM         │
│ 54 timeless variants    │                   │ Organic afternoon       │
│ Unreachable 2459 eclipse│                   │ Acoustic "l"-silences   │
└─────────────────────────┘                   └─────────────────────────┘
             │                                             │
             └──────────────────────┬──────────────────────┘
                                    ▼
                         NEUTRAL TERM (¬S1 + ¬S2)
                   Unmeasured silence / pure raw substance
```

#### B. Macro-Semiotic Square of Solar Temporality (*Sun* vs. *Solen stod*)

```text
                          COMPLEX TERM (S1 + S2)
              The Diptych: Eclipse and Afternoon as one sign
                                    │
             ┌──────────────────────┴──────────────────────┐
             ▼                                             ▼
┌─────────────────────────┐                   ┌─────────────────────────┐
│ S1: PERIODICITY (Sun)   │◀═══ Contrariety ═▶│ S2: STASIS (Solen stod) │
│ Light by interruption   │                   │ Unbroken afternoon glow │
│ 18-year Saros strides   │                   │ "solen stod" overhead   │
└────────────┬────────────┘                   └────────────┬────────────┘
             │   ╲                                     ╱   │
             │     ╲         Contradiction           ╱     │
   Axis of   │       ╲                             ╱       │   Axis of
    Form     │         ╲                         ╱         │  Substance
 (Hjelmslev) │           ╲                     ╱           │ (Hjelmslev)
             │             ╲                 ╱             │
             │               ╲             ╱               │
             │                 ╲         ╱                 │
             │                   ╲     ╱                   │
             │                     ╲ ╱                     │
             │                     ╱ ╲                     │
             │                   ╱     ╲                   │
             │                 ╱         ╲                 │
             │               ╱             ╲               │
             │             ╱                 ╲             │
             │           ╱                     ╲           │
             │         ╱                         ╲         │
             ▼       ╱                             ╲       ▼
┌─────────────────────────┐                   ┌─────────────────────────┐
│ ¬S2: UNMEASURED FLUX    │◀ - Subcontrariety ▶│ ¬S1: DEICTIC SINGULARITY│
│ "tid til tid" (drift)   │                   │ "now" (12 August 2026)  │
│ Entropy without cycle   │                   │ "dit hoveds kind"       │
└─────────────────────────┘                   └─────────────────────────┘
```

#### C. Greimasian Actantial Model (Structural Inversion)

In *Sun* and *Solen stod*, the **Opponent** of one poem becomes the **Object** of the other, while the **Helper** of one becomes the **Opponent** of the other.

```text
=============================================================================
ACTANTIAL ARCHITECTURE: SUN (2026)
=============================================================================

  [ SENDER ]                  [ OBJECT ]                   [ RECEIVER ]
  Saros 126 (1179-2459) ────▶ Formal Closure ────────────▶ The Archive &
  Hjelmslevian Law            (self_check/0)               Future Readers
                                    ▲
                                    │ (Desire)
                                    │
  [ HELPER ]                  [ SUBJECT ]                  [ OPPONENT ]
  Prolog Constraints   ────▶  Prolog Solver /  ◀────────── The shifter "now"
  110 Hz (A2) Drone           Reading Eye                  & "l"-silences
  Self-reproducing Codex                                   (Breaks closure)


=============================================================================
ACTANTIAL INVERSION: SOLEN STOD (2024)
=============================================================================

  [ SENDER ]                  [ OBJECT ]                   [ RECEIVER ]
  The Stationary Sun   ────▶  Suspended Presence ────────▶ Embodied, Mortal
  ("solen stod")              ("solens kumme")             Consciousness
                                    ▲
                                    │ (Desire)
                                    │
  [ HELPER ]                  [ SUBJECT ]                  [ OPPONENT ]
  Kamasi Polyrhythm    ────▶  Sensory Perceiver ◀───────── Passing Duration
  Tactile Anchors             (Skin, Cheek, Hand)          ("tid til tid")
  (Soil, Hedge, Parasols)                                  (Ends stasis)
```

---

### 3.2 Mixed-Radix Positional Clock

Mathematically, *Sun* operates as a **mixed-radix $[2, 3, 3, 4]$ positional clock**. Every eclipse index $N \in \{1, \dots, 72\}$ is uniquely encoded by a 4-tuple $(o, n, v, a)$:

$$N = 36o + 12n + 4v + a + 1$$

where $o \in \{0,1\}$ (order), $n \in \{0,1,2\}$ (noun), $v \in \{0,1,2\}$ (verb), and $a \in \{0,1,2,3\}$ (adverb).

| Gear / Digit | Linguistic Axis | Radix | Stride (Eclipses) | Temporal Displacement |
|---|---|---|---|---|
| **Most Significant** | Syntax (`order`) | 2 | 36 | 649 years (Half-Saros) |
| **Second** | Subject (`noun`) | 3 | 12 | 216 years ($6^3$) |
| **Third** | Action (`verb`) | 3 | 4 | 72 years |
| **Least Significant** | Modifier (`adverb`) | 4 | 1 | 18 years (1 Saros) |

Under this clock, Poem 48 (`now, apertures emerge`, 12 August 2026) is the coordinate `(1, 0, 2, 3)`.

---

### 3.3 Hjelmslevian Quadripartite Matrix

Extending Louis Hjelmslev’s glossematics exposes how **solidarity** (mutual interdependence) binds expression, content, etymology, and physical media:

| Plane | Form (Relational Grid) | Substance (Physical Manifestation) |
|---|---|---|
| **Expression** | The $3 \times 3 \times 4 \times 2$ syntactic/paradigmatic matrix (`saros.pl`) | The 110 Hz (A2) overtone field ($\pmod{12}$), where Latinate words introduce `l`-silences and Germanic words (`thicken`, `now`) omit the fundamental |
| **Content** | The 72 ordinal positions and mutation strides of Saros 126 | Solar syzygy from 1179 J to 2459, plus the ink, paper, and weight (152 g) of the Forlaget Akse codices |

---

### 3.4 Spectral-Harmonic State Space

Mapping every letter to $\mathbb{Z}_{12}$ (`a`=1 … `z`=26 $\pmod{12}$, where `1` = 110 Hz fundamental and `0` = silence on `l`) partitions the ten-word lexicon into three harmonic regimes:

1. **Grounded / Solid (Contains `1`, No `0`):** `apertures`, `auguries`, `apparitions`, `emerge`.
2. **Perforated / Apophatic (Contains `1` and `0`):** `align`, `rhythmically`, `vertically`, `recursively` (exclusively Latinate).
3. **Unmoored / Dense (No `1`, No `0`):** `thicken`, `now` (exclusively Germanic).

Two hidden invariants follow directly from this arithmetic:

* **The Spectral Eclipse (`now` $\subset$ `thicken`):**
  $$\text{partials}(\text{now}) = \{2, 3, 11\} \subset \{2, 3, 5, 8, 9, 11\} = \text{partials}(\text{thicken})$$
  The consonants `c-k-n` in `thicken` form `{3, 11, 2}`—a cyclic rotation of `n-o-w` (`{2, 3, 11}`). When `now` meets `thicken`, it adds zero new frequencies to the harmonic field.
* **The 1828 Acoustic Inversion:** Poems 1–36 (1179–1809) all begin with a noun starting with `a` (partial 1, grounded). Poems 37–72 (1828–2459) all begin with an adverb (`r`=6, `v`=10, `n`=2), stripping the grounded attack from the entire second half of the cycle.

---

### 3.5 Peircean Triadic Model

| Peircean Sign Type | Nouns (Phenomenon) | Verbs (Mechanics) | Adverbs (Mode) |
|---|---|---|---|
| **Icon** (Geometry / Resemblance) | `apertures` (opening) | `align` (syzygy) | `vertically` (axis) |
| **Index** (Trace / Causality) | `apparitions` (shadow/corona) | `thicken` (darkening) | `now` (deictic pointer) |
| **Symbol** (Rule / Convention) | `auguries` (omen) | `emerge` (resolution) | `rhythmically`, `recursively` (cyclical/formal law) |

---

## 4. Rhythmanalysis: Saros, Prolog, and Kamasi Washington

Read through Henri Lefebvre’s *Rhythmanalysis* (1992), the two works stage a collision of three temporal regimes:

| Dimension | Cyclical Saros Time (*Sun*) | Linear Prolog Execution (*Sun*) | Kamasi Washington Phrasing (*Solen stod*) |
|---|---|---|---|
| **Lefebvrian Mode** | **Cyclical repetition** (cosmic, orbital) | **Linear repetition** (mechanical, algorithmic) | **Living polyrhythmia** (somatic, improvisatory) |
| **Temporal Unit** | 223 synodic months (~18 yr, 11 d, 8 h) | Discrete backtracking & strides ($1, 4, 12, 36$) | Doubled beats (*fordoblede sine slag*) |
| **Difference** | Every return differs (partial → total → partial) | Identical rule verification (`self_check/0`) | Variation as dilation from within |
| **Acoustic Anchor** | Silent orbital syzygy | Fixed 110 Hz (A2) drone + $\pmod{12}$ partials | Twin drummers, breathing horn, bodily pulse |
| **State** | Macro-periodicity | **Isorhythmia** & **dressage** | **Eurhythmia** (suspended equilibrium) |

Lefebvre’s closing seam between the **present** (a repeatable timestamp) and **presence** (unrepeatable, embodied duration) divides the diptych cleanly: *Sun* constructs an architecture of the *present* across thirteen centuries, while *Solen stod* inhabits *presence* until *"tid til tid"* dissolves it.

---

## 6. Executable Verification (`sun_clock.pl`)

A self-verifying SWI-Prolog implementation of the mixed-radix $[2, 3, 3, 4]$ clock using `library(clpfd)`. Its `self_check/0` predicate verifies exact cardinality, the Germanic spectral eclipse (`now` $\subset$ `thicken`), and the 1828 acoustic inversion.

```prolog
:- module(sun_clock, [
    poem/2,
    poem_coords/5,
    commutation/5,
    permutation/4,
    word_partials/2,
    fundamental_free/1,
    spectral_subset/2,
    self_check/0
]).

:- use_module(library(clpfd)).
:- use_module(library(ordsets)).

%% --- 1. Lexical Inventory (Mixed-Radix Digits) ---

order(0, standard).
order(1, inverted).

noun(0, apertures).
noun(1, auguries).
noun(2, apparitions).

verb(0, align).
verb(1, thicken).
verb(2, emerge).

adverb(0, rhythmically).
adverb(1, vertically).
adverb(2, recursively).
adverb(3, now).

lexicon(Word) :- noun(_, Word).
lexicon(Word) :- verb(_, Word).
lexicon(Word) :- adverb(_, Word).

%% --- 2. Mixed-Radix [2, 3, 3, 4] Clock ---

% N = 36*O + 12*Ni + 4*Vi + Ai + 1
poem_coords(N, Order, Noun, Verb, Adverb) :-
    N  in 1..72,
    O  in 0..1,
    Ni in 0..2,
    Vi in 0..2,
    Ai in 0..3,
    N #= 36*O + 12*Ni + 4*Vi + Ai + 1,
    order(O, Order),
    noun(Ni, Noun),
    verb(Vi, Verb),
    adverb(Ai, Adverb).

render_poem(standard, Noun, Verb, Adverb, Text) :-
    format(atom(Text), '~w ~w ~w', [Noun, Verb, Adverb]).
render_poem(inverted, Noun, Verb, Adverb, Text) :-
    format(atom(Text), '~w, ~w ~w', [Adverb, Noun, Verb]).

poem(N, Text) :-
    poem_coords(N, Order, Noun, Verb, Adverb),
    render_poem(Order, Noun, Verb, Adverb, Generated),
    Text = Generated.

%% --- 3. Hjelmslevian Mutations ---

commutation(noun, N1, N2, Old, New) :-
    poem_coords(N1, O, Old, V, A),
    poem_coords(N2, O, New, V, A),
    Old \= New.

commutation(verb, N1, N2, Old, New) :-
    poem_coords(N1, O, N, Old, A),
    poem_coords(N2, O, N, New, A),
    Old \= New.

commutation(adverb, N1, N2, Old, New) :-
    poem_coords(N1, O, N, V, Old),
    poem_coords(N2, O, N, V, New),
    Old \= New.

permutation(N1, N2, Order1, Order2) :-
    poem_coords(N1, Order1, N, V, A),
    poem_coords(N2, Order2, N, V, A),
    Order1 \= Order2.

%% --- 4. Modulo-12 Overtone Field (110 Hz A2 Drone) ---

letter_partial(Char, Partial) :-
    char_code(Char, Code),
    Pos is Code - 96,       % a = 1 .. z = 26
    Partial is Pos mod 12.  % 0 = silence (l), 1 = fundamental (a, m, y)

word_partials(Word, Partials) :-
    atom_chars(Word, Chars),
    maplist(letter_partial, Chars, Raw),
    sort(Raw, Partials).

fundamental_free(Word) :-
    lexicon(Word),
    word_partials(Word, Partials),
    \+ ord_memberchk(1, Partials).

spectral_subset(WordA, WordB) :-
    lexicon(WordA),
    lexicon(WordB),
    WordA \= WordB,
    word_partials(WordA, SetA),
    word_partials(WordB, SetB),
    ord_subset(SetA, SetB),
    SetA \= SetB.

opening_partial(N, Partial) :-
    poem(N, Text),
    sub_atom(Text, 0, 1, _, FirstChar),
    letter_partial(FirstChar, Partial).

%% --- 5. Runtime Self-Verification ---

self_check :-
    findall(N, poem(N, _), Ns),
    length(Ns, 72),
    poem(1,  'apertures align rhythmically'),
    poem(48, 'now, apertures emerge'),
    poem(60, 'now, auguries emerge'),
    poem(72, 'now, apparitions emerge'),

    findall(W, fundamental_free(W), FreeRaw),
    sort(FreeRaw, [now, thicken]),

    word_partials(now, [2, 3, 11]),
    word_partials(thicken, [2, 3, 5, 8, 9, 11]),
    spectral_subset(now, thicken),

    forall(between(1, 36, N1),  opening_partial(N1, 1)),
    forall(between(37, 72, N2), (opening_partial(N2, P), P =\= 1)),

    writeln('self_check/0 passed: 72 poems, Germanic subset lock, and 1828 inversion verified.').
```

**Interactive Usage (`swipl -f sun_clock.pl`):**

```prolog
?- self_check.
self_check/0 passed: 72 poems, Germanic subset lock, and 1828 inversion verified.
true.

?- poem(48, Text).
Text = 'now, apertures emerge'.

?- permutation(48, N2, From, To), poem(N2, Text).
N2 = 12, From = inverted, To = standard, Text = 'apertures emerge now'.

?- spectral_subset(now, Superset).
Superset = thicken ;
false.
```

---

## 7. Primary Texts

### *Solen stod* (2024)
*Published in Slagtryk, 30 October 2024.*

> solen stod  
> med udsigt  
> til Pittsfields  
> parthenon;  
> fordoblede sine slag,  
> som en kamasivariation,  
> i jord fra et hegn;  
> venskaber, farver,  
> mascara, lægger sig  
> ned sammen;  
> mund til mund,  
> tid til tid,  
> i solens kumme;  
> & endelig  
> åbner parasollerne  
> som fejlslagen mælk  
> som dit hoveds kind  
> i min hånd.

### *Sun: 72 Poems for 72 Solar Eclipses* (2026)

<details>
<summary>Expand all 72 poems (Saros 126 ordering, 1179–2459)</summary>

```text
1. apertures align rhythmically
2. apertures align vertically
3. apertures align recursively
4. apertures align now
5. apertures thicken rhythmically
6. apertures thicken vertically
7. apertures thicken recursively
8. apertures thicken now
9. apertures emerge rhythmically
10. apertures emerge vertically
11. apertures emerge recursively
12. apertures emerge now
13. auguries align rhythmically
14. auguries align vertically
15. auguries align recursively
16. auguries align now
17. auguries thicken rhythmically
18. auguries thicken vertically
19. auguries thicken recursively
20. auguries thicken now
21. auguries emerge rhythmically
22. auguries emerge vertically
23. auguries emerge recursively
24. auguries emerge now
25. apparitions align rhythmically
26. apparitions align vertically
27. apparitions align recursively
28. apparitions align now
29. apparitions thicken rhythmically
30. apparitions thicken vertically
31. apparitions thicken recursively
32. apparitions thicken now
33. apparitions emerge rhythmically
34. apparitions emerge vertically
35. apparitions emerge recursively
36. apparitions emerge now
37. rhythmically, apertures align
38. vertically, apertures align
39. recursively, apertures align
40. now, apertures align
41. rhythmically, apertures thicken
42. vertically, apertures thicken
43. recursively, apertures thicken
44. now, apertures thicken
45. rhythmically, apertures emerge
46. vertically, apertures emerge
47. recursively, apertures emerge
48. now, apertures emerge
49. rhythmically, auguries align
50. vertically, auguries align
51. recursively, auguries align
52. now, auguries align
53. rhythmically, auguries thicken
54. vertically, auguries thicken
55. recursively, auguries thicken
56. now, auguries thicken
57. rhythmically, auguries emerge
58. vertically, auguries emerge
59. recursively, auguries emerge
60. now, auguries emerge
61. rhythmically, apparitions align
62. vertically, apparitions align
63. recursively, apparitions align
64. now, apparitions align
65. rhythmically, apparitions thicken
66. vertically, apparitions thicken
67. recursively, apparitions thicken
68. now, apparitions thicken
69. rhythmically, apparitions emerge
70. vertically, apparitions emerge
71. recursively, apparitions emerge
72. now, apparitions emerge
```

</details>

---

## 8. References & Links

- **Poem & Essay (*Sun*):** [bergholt.net/sun](https://bergholt.net/sun)
- **Companion Poem (*Solen stod*):** [Slagtryk (30 October 2024)](https://www.slagtryk.dk/kasper-bergholt-solen-stod/)
- **Code Mirror:** [github.com/bergholt/triptych](https://github.com/bergholt/triptych)
- **Zenodo Archive:** [DOI 10.5281/zenodo.21908151](https://zenodo.org/records/21908151)
- **Hardcover Editions (Forlaget Akse, Copenhagen, 2026):**
  - First edition (7 November 2026, 84 pp., 125 × 196 mm, 152 g): ISBN `9788797786772`
  - Second edition (11 November 2026, 86 pp., 155 × 235 mm): ISBN `9788740991338`
