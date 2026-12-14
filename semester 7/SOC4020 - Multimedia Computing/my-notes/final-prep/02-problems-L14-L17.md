# Final practice: L14–L17 (video, graphics, geometric processing, segmentation I)

Exam shape: a stem, then (a)(b)(c)… mixing "explain/compare" with a small calculation. Try each on paper
before opening the solution. Formulas: [01-formula-sheet.md](01-formula-sheet.md). Every number was
checked in Python. ★ = topic written on the professor's final-exam board.

Conventions: x = column (right), y = row (down), from 0 at the top-left. Masks are applied by
multiply-and-add (correlation), as in L11/L17.

---

## Problem 1 ★: Compare PAL, SECAM and NTSC (15 pts)

(a) Fill in a table comparing NTSC, PAL and SECAM: frame rate, lines per frame, channel width, colour
model, how the colour (chroma) is transmitted, and where each is used.

(b) Explain what "Phase Alternating Line" means and what problem it solves. Explain how SECAM sends the
two colour-difference signals differently from PAL.

(c) Compute the duration of one scan line in NTSC and in PAL, and the number of lines per field in each.
NTSC spends 10.9 µs of each line on horizontal retrace: how long is the active part?

(d) Rec. 601 samples luma at 13.5 MHz for both systems. How many luma samples fall in one complete line
of NTSC and of PAL?

(e) All three systems give the chroma signals much less bandwidth than luma (e.g. PAL: Y 5.5 MHz,
U and V 1.8 MHz each). Why is this acceptable?

<details><summary>Solution</summary>

**(a)** (L14 S26–30)

| | NTSC | PAL | SECAM |
|---|---|---|---|
| Frame rate | 29.97 fps | 25 fps | 25 fps |
| Lines / frame | 525 | 625 | 625 |
| Aspect, scan | 4:3, interlaced | 4:3, interlaced | 4:3, interlaced |
| Channel width | 6 MHz | 8 MHz | 8 MHz |
| Bandwidth Y / C1 / C2 | 4.2 / 1.6 / 0.6 MHz | 5.5 / 1.8 / 1.8 MHz | 6.0 / 2.0 / 2.0 MHz |
| Colour model | YIQ | YUV | YUV |
| Chroma transmission | I and Q quadrature-modulated on one subcarrier, ≈ 3.58 MHz | U and V on one subcarrier ≈ 4.43 MHz; phase of the chroma flips every line | U and V sent **on alternate lines**, one per line, on two subcarriers (≈ 4.25 and 4.41 MHz) |
| Used in | North America, Japan | Western Europe, China, India, many others | France, Eastern Europe |

**(b)** In PAL the sign (phase) of the chroma component is **inverted on every other line**. A phase
error introduced in transmission shifts the hue one way on one line and the opposite way on the next.
The receiver (a comb filter / delay line) **averages two neighbouring lines**, so the errors cancel and
the hue stays correct. It also helps separate Y from C (S28). NTSC has no such correction, which is why
NTSC sets needed a "tint" knob.

SECAM does not send U and V together at all: **each line carries only one of them** (U on one line, V on
the next), and the receiver **remembers** the previous line to have both for every line (the "mémoire"
in its name). Because U and V never share a line, there is no crosstalk between them (S29).

**(c)** Line time = 1 / (lines per frame × frames per second).

- NTSC: 1 / (525 × 29.97) = 1 / 15 734 = **63.6 µs**. Active part = 63.6 − 10.9 = **52.7 µs** (S26).
- PAL: 1 / (625 × 25) = 1 / 15 625 = **64.0 µs**.
- Lines per field (2 fields per frame): NTSC 525/2 = **262.5**, PAL 625/2 = **312.5**. Fields per second:
  59.94 and 50.

**(d)** samples = 13.5 × 10⁶ × line time.

- NTSC: 13.5 × 10⁶ × 63.56 × 10⁻⁶ = **858** samples per line.
- PAL: 13.5 × 10⁶ × 64 × 10⁻⁶ = **864** samples per line.

(Of these, 720 are in the active picture in both cases. Using one sampling rate for both systems is why
13.5 MHz was chosen.)

**(e)** The eye resolves fine **brightness** detail much better than fine **colour** detail; we only see
colour in "fairly large blobs" (S11). So colour can be sent at lower resolution (lower bandwidth) with
no visible loss, while luma keeps the detail. The same idea gives digital chroma subsampling (4:2:2,
4:2:0).
</details>

---

## Problem 2: Video signals, scanning and chroma subsampling (10 pts)

(a) Rank component video, S-video and composite video by picture quality and by number of wires, and
name the artefacts composite video suffers from and why.

(b) Interlaced vs progressive scanning: describe both. Why does interlacing blur a fast-moving
helicopter blade (S18)?

(c) A PAL-resolution digital video is 720 × 576 at 25 fps, 8 bits per sample. Compute the raw data rate
for 4:4:4, 4:2:2 and 4:2:0. Which one do JPEG and MPEG use?

(d) Intra-frame vs inter-frame compression: one sentence each, and what I, P and B frames are.

<details><summary>Solution</summary>

**(a)** Quality: **component (3 wires: R, G, B or Y, Pb, Pr) > S-video (2 wires: Y and C) > composite
(1 wire: Y and C mixed)**. Component keeps the three signals apart, so no crosstalk, but needs the most
bandwidth and good sync. Composite puts chroma on a subcarrier at the top of the luma band, so the two
overlap: fine luma patterns are decoded as colour (**cross-colour**, the herringbone shirt on S10) and
chroma leaks into luma (**dot crawl**) (S6–11).

**(b)** **Progressive**: every line of the frame is drawn in order, top to bottom. **Interlaced**: the
odd lines are drawn first (odd field), then the even lines (even field); two fields make one frame
(S15–17). The two fields are captured about 1/50 or 1/60 s apart, so an object that moves between them
is in two places in the combined frame: the blade appears doubled / combed and blurred (S18). HDTV moved
to progressive scan.

**(c)** bits per pixel: 4:4:4 = 24, 4:2:2 = 16, 4:2:0 = 12 (a 4 × 2 block holds 8 Y + 2 Cb + 2 Cr = 12
samples × 8 bits = 96 bits for 8 pixels = 12 bpp).

| Scheme | Rate = 720 × 576 × bpp × 25 |
|---|---|
| 4:4:4 | 720 × 576 × 24 × 25 = **248.8 Mbit/s** |
| 4:2:2 | × 16 = **165.9 Mbit/s** |
| 4:2:0 | × 12 = **124.4 Mbit/s** |

JPEG and MPEG use **4:2:0** (S25 notes): half the data of 4:4:4 with hardly any visible difference.

**(d)** **Intra-frame** (spatial) compression codes each frame on its own, like JPEG (DCT + quantisation):
these are **I-frames**. **Inter-frame** (temporal) compression codes the difference from other frames
using motion estimation and compensation on macroblocks: **P-frames** are predicted from a past frame,
**B-frames** from both a past and a future frame (S34).
</details>

---

## Problem 3 ★: Modeling, rendering, vector vs raster, alpha compositing (15 pts)

(a) Name the three main areas of computer graphics and explain each in one sentence. Which two are
written on the board?

(b) Compare raster and vector images (at least four differences). A company logo must be printed on a
business card and on a 10 m banner. Which format and why?

(c) A foreground pixel F = (200, 100, 50) with coverage α = 0.3 is composited **over** a background pixel
B = (40, 80, 240). Compute the result. What do you get for α = 0 and α = 1?

(d) A half-transparent white glass pane (α = 0.25, colour (255, 255, 255)) lies over a blue background
(0, 0, 255). On top of the glass is red text (255, 0, 0) with α = 0.5. Compute the final colour of a
text pixel.

(e) A grey-level compositing result is 100, the foreground was 200 and the background 50. What was α?

(f) Why is the formula "safe" when foreground and background have the same colour?

<details><summary>Solution</summary>

**(a)** (L15 S8–9)
- **Modeling**: a mathematical description of an object's **shape and appearance** (e.g. a mug as 3D
  points, an interpolation rule between them, and a reflection model).
- **Rendering**: creating **shaded images from 3D models** (visibility, lighting, ray tracing, z-buffer).
- **Animation**: creating the **illusion of motion** through a sequence of images.

Board: modeling and rendering. They chain into a pipeline: model → (animate) → render.

**(b)**

| Raster (bitmap) | Vector |
|---|---|
| a grid of pixels, one colour value each | a list of shapes (lines, curves, fills) stored as instructions |
| enlarging makes it blocky or blurry | resolution independent: stays sharp at any size |
| shown directly (screens are raster devices) | must be **rasterized** (converted to pixels) before display |
| file size grows with W × H | file size grows with the number of shapes |
| good for photos, natural images | good for logos, diagrams, text |
| e.g. PNG, JPEG (Pillow `ImageDraw`) | e.g. SVG (`svgwrite`) |

Logo: **vector**. The same file scales from a card to a 10 m banner without becoming blocky; it is
rasterized at whatever resolution the printer needs.

**(c)** `c = α·F + (1 − α)·B = 0.3·F + 0.7·B`, per channel:

- R: 0.3·200 + 0.7·40 = 60 + 28 = **88**
- G: 0.3·100 + 0.7·80 = 30 + 56 = **86**
- B: 0.3·50 + 0.7·240 = 15 + 168 = **183**

Result **(88, 86, 183)**, mostly background. α = 0 → (40, 80, 240) = background only; α = 1 →
(200, 100, 50) = foreground only.

**(d)** Composite back to front.
Glass over blue: 0.25·(255, 255, 255) + 0.75·(0, 0, 255) = (63.75, 63.75, 63.75 + 191.25) =
**(63.75, 63.75, 255)**.
Text over that: 0.5·(255, 0, 0) + 0.5·(63.75, 63.75, 255) = **(159.4, 31.9, 127.5)**, a pinkish purple.

**(e)** 100 = α·200 + (1 − α)·50 → 100 − 50 = α(200 − 50) → **α = 50/150 = 1/3 ≈ 0.33**.

**(f)** The weights α and 1 − α sum to 1, so if F = B = c, the result is αc + (1 − α)c = c. Compositing
never brightens or darkens a uniform area, whatever α is (S46).
</details>

---

## Problem 4 ★: Bilinear vs nearest neighbour vs bicubic (15 pts)

A 3 × 3 grey image I (row y, column x):

```
        x=0  x=1  x=2
y=0      10   50   30
y=1      60   20   80
y=2      40   90   70
```

(a) Use **bilinear interpolation** to find the value at (x, y) = (0.5, 0.5).

(b) Bilinear value at (x, y) = (1.25, 0.75). Show top, bottom and the final value.

(c) Nearest-neighbour value at (1.25, 0.75). Which pixel is it?

(d) The image is zoomed ×2 by **reverse mapping** (`x_src = x_dst / 2`, `y_src = y_dst / 2`) to 5 × 5.
Give the full output for nearest neighbour and for bilinear.

(e) How many neighbours does bicubic interpolation use? Why can bicubic produce values outside 0–255,
and what does the deck do about it? Rank NN, bilinear and bicubic by quality and by speed.

<details><summary>Solution</summary>

Bilinear recipe (S15–17): NW = I(y₀, x₀), NE = I(y₀, x₀+1), SW = I(y₀+1, x₀), SE = I(y₀+1, x₀+1);
dx = x − x₀, dy = y − y₀. `top = NW + dx(NE − NW)`, `bottom = SW + dx(SE − SW)`, `p = top + dy(bottom − top)`.

**(a)** x₀ = 0, y₀ = 0, dx = dy = 0.5. NW = 10, NE = 50, SW = 60, SE = 20.
top = 10 + 0.5·40 = **30**; bottom = 60 + 0.5·(−40) = **40**; p = 30 + 0.5·10 = **35**.
(At the exact centre it is just the mean of the four: (10 + 50 + 60 + 20)/4 = 35. ✓)

**(b)** x₀ = 1, y₀ = 0, dx = 0.25, dy = 0.75. NW = I(0,1) = 50, NE = I(0,2) = 30, SW = I(1,1) = 20,
SE = I(1,2) = 80.
top = 50 + 0.25·(30 − 50) = 50 − 5 = **45**
bottom = 20 + 0.25·(80 − 20) = 20 + 15 = **35**
p = 45 + 0.75·(35 − 45) = 45 − 7.5 = **37.5**

Check with the weight form: 0.75·0.25·50 + 0.25·0.25·30 + 0.75·0.75·20 + 0.25·0.75·80
= 9.375 + 1.875 + 11.25 + 15 = 37.5 ✓. The biggest weight (0.5625) is on SW = 20, the closest pixel.

**(c)** round(1.25) = 1, round(0.75) = 1 → pixel (x=1, y=1) = **20**. NN just copies the nearest pixel, so
it differs a lot from the bilinear 37.5.

**(d)** Destination (x_d, y_d) maps to source (x_d/2, y_d/2) ∈ {0, 0.5, 1, 1.5, 2}.

Nearest neighbour (round half up, ⌊x + 0.5⌋, so 0.5 → 1 and 1.5 → 2):

```
10 50 50 30 30
60 20 20 80 80
60 20 20 80 80
40 90 90 70 70
40 90 90 70 70
```

Bilinear:

```
10.0  30.0  50.0  40.0  30.0
35.0  35.0  35.0  45.0  55.0
60.0  40.0  20.0  50.0  80.0
50.0  52.5  55.0  65.0  75.0
40.0  65.0  90.0  80.0  70.0
```

The even rows/columns reproduce the original pixels; the in-between ones are averages of 2 (edges) or
4 (centres) neighbours. NN repeats pixels in 2 × 2 blocks: **blocky**. Bilinear is smoother but blurs.

**(e)** Bicubic uses the **4 × 4 = 16** nearest pixels and fits a cubic `a₀ + a₁x + a₂x² + a₃x³` in each
direction (S25–26). The cubic-convolution kernel has **negative lobes** (between |x| = 1 and 2), so next
to a sharp edge it **overshoots** (e.g. gives −8 or 263). The results are **clipped** to the valid range
0–255 (S23). The B-spline kernel is never negative, so it needs no clipping, but it smooths more.

Quality: NN (blocky) < bilinear (smooth, slightly blurred) < bicubic (sharper, smoother). Speed: the
reverse order (1, 4, 16 neighbours).
</details>

---

## Problem 5 ★: Scale, rotation, translation and their order (15 pts)

Use homogeneous coordinates. Point P = (4, 2).

(a) Write the 3 × 3 homogeneous matrices for: scale by 2 (S), rotation by 90° about the origin (R),
translation by (3, −1) (T). Why do we need homogeneous coordinates at all? Write the deck's 4 × 4
translation matrix.

(b) Apply S, then R, then T to P. Give the single matrix M that does all three.

(c) Now apply them in the opposite order (T, then R, then S). Compare with (b). What does this show?

(d) An image is rotated by θ = 30° about the origin using **inverse mapping**
(`x_s = x_d cos θ + y_d sin θ`, `y_s = y_d cos θ − x_d sin θ`). Which source position does destination
pixel (10, 10) read from? Why is this not an integer, and what do you do?

(e) A 9 × 9 image is rotated by 90° about its centre (4, 4). Which source pixel does destination (6, 4)
come from?

(f) Give the mapping for a horizontal mirror of a 256-pixel-wide image. Where does x = 10 go?

<details><summary>Solution</summary>

**(a)**
```
S = | 2 0 0 |    R(90°) = | cos90 −sin90 0 |   | 0 −1 0 |    T = | 1 0  3 |
    | 0 2 0 |             | sin90  cos90 0 | = | 1  0 0 |        | 0 1 −1 |
    | 0 0 1 |             |   0      0   1 |   | 0  0 1 |        | 0 0  1 |
```
Homogeneous coordinates write (x, y) as (x, y, 1). Scale and rotation are matrix products in plain
(x, y), but **translation is an addition**. With the extra 1, translation also becomes a matrix, so every
transform, and any chain of them, is **one matrix multiplication** (L15 S25, L16 S43). The deck's 3-D
version (S43):
```
| X* |   | 1 0 0 X0 | | X |
| Y* | = | 0 1 0 Y0 | | Y |
| Z* |   | 0 0 1 Z0 | | Z |
| 1  |   | 0 0 0 1  | | 1 |
```

**(b)** S·P = (8, 4). R·(8, 4) = (0·8 − 1·4, 1·8 + 0·4) = (−4, 8). T·(−4, 8) = (−4 + 3, 8 − 1) = **(−1, 7)**.
The combined matrix applies the rightmost first: **M = T·R·S**
```
M = | 0 −2  3 |      M·(4, 2, 1) = (0·4 − 2·2 + 3, 2·4 + 0·2 − 1, 1) = (−1, 7, 1) ✓
    | 2  0 −1 |
    | 0  0  1 |
```

**(c)** T·P = (7, 1). R·(7, 1) = (−1, 7). S·(−1, 7) = **(−2, 14)**. Matrix S·R·T = [[0, −2, 2], [2, 0, 6], [0, 0, 1]].
(−2, 14) ≠ (−1, 7): **matrix multiplication is not commutative, so the order of transformations
matters** (S46: translate-then-rotate ≠ rotate-then-translate). In (c) the translation is also scaled
and rotated.

**(d)** cos 30° = 0.866, sin 30° = 0.5.
x_s = 10·0.866 + 10·0.5 = **13.66**; y_s = 10·0.866 − 10·0.5 = **3.66**.
(Check: rotating (13.66, 3.66) forward by 30° gives back (10, 10).) Rotation almost never lands on a
pixel centre, so the value is **interpolated** from the neighbours: NN takes (14, 4); bilinear uses
(13, 3), (14, 3), (13, 4), (14, 4) with dx = dy = 0.66. If the source position falls outside the image,
the destination pixel gets the background colour (black). That is the point of inverse mapping: every
destination pixel gets exactly one value, so there are no holes.

**(e)** Rotation about the centre: subtract the centre, rotate, add it back.
x_s = (6 − 4)cos 90° + (4 − 4)sin 90° + 4 = 0 + 0 + 4 = **4**
y_s = −(6 − 4)sin 90° + (4 − 4)cos 90° + 4 = −2 + 0 + 4 = **2**
So destination (6, 4) reads source **(4, 2)**. (Forward check: (4, 2) is (0, −2) from the centre;
rotating by 90° gives (2, 0); adding the centre gives (6, 4). ✓)

**(f)** `(x, y) → (W − 1 − x, y)` with W = 256: x = 10 → 255 − 10 = **245**; y unchanged. (Vertical
mirror: `(x, H − 1 − y)`.) Pillow: `transpose(Image.FLIP_LEFT_RIGHT)`.

Note: in image coordinates (y pointing **down**) the "counter-clockwise" matrix R turns the picture
**clockwise** on the screen. State your axes and you cannot lose marks on this.
</details>

---

## Problem 6: Forward vs reverse mapping, and minification (10 pts)

(a) A row of 4 pixels [10, 20, 30, 40] is enlarged ×2 by **forward mapping** (`x_d = 2·x_s`) into a row
of 8. Write the result. What is the problem?

(b) Do the same enlargement by **reverse mapping** with linear interpolation (`x_s = x_d / 2`). What
happens at the last destination pixel?

(c) An 8-pixel row is shrunk ×0.5 by forward mapping (`x_d = ⌊x_s / 2⌋`). What is the problem now?

(d) Minify the 4 × 4 image A to 2 × 2, once by **block average** and once by **block median** (2 × 2
blocks). Which is better here and why?

```
A =  12  14  40  44
     10  90  42  46
    200 204   7   9
    198   0  11   5
```

(e) The deck's example block is {13, 4, 8, 2, 9, 6, 7, 25, 16}. Give its median and mean.

(f) Operations on the whole matrix B = [[1, 2, 3], [4, 5, 6], [7, 8, 9]] (fill uncovered pixels with 0):
(i) translate right by 1 and down by 1; (ii) mirror horizontally; (iii) mirror vertically;
(iv) magnify ×2 with nearest neighbour (top-left 2 × 2 part [[1, 2], [4, 5]] only).

<details><summary>Solution</summary>

**(a)** Source x = 0, 1, 2, 3 lands at x_d = 0, 2, 4, 6:
`[10, _, 20, _, 30, _, 40, _]`. Destination pixels 1, 3, 5, 7 are never written: **holes** (S6–8).

**(b)** Walk the destination: x_d = 0…7 → x_s = 0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5 →
`[10, 15, 20, 25, 30, 35, 40, ?]`. Every pixel gets a value, no holes. The last one needs x_s = 3.5,
half-way to a pixel that does not exist: clamp to the edge (40) or treat outside as background.

**(c)** x_s = 0 and 1 both go to x_d = 0, 2 and 3 to 1, and so on: two source pixels fight for one
destination pixel (**overlaps**); one overwrites the other. Reverse mapping avoids both problems
because it asks, for every destination pixel, "where do I come from?".

**(d)**

| Block | Values | Average | Median (of 4 = mean of the middle two) |
|---|---|---|---|
| top-left | 12, 14, 10, 90 | **31.5** | (12 + 14)/2 = **13** |
| top-right | 40, 44, 42, 46 | **43** | **43** |
| bottom-left | 200, 204, 198, 0 | **150.5** | (198 + 200)/2 = **199** |
| bottom-right | 7, 9, 11, 5 | **8** | **8** |

Average → [[31.5, 43], [150.5, 8]]; median → [[13, 43], [199, 8]]. The 90 (a bright speck) and the 0
(a dead pixel) pull the averages far from the rest of their block. The **median ignores outliers**, so it
is better for noisy images; the average is smoother and better for clean ones (S33–34).

**(e)** Sorted: 2, 4, 6, 7, **8**, 9, 13, 16, 25 → median **8**; mean = 90/9 = **10** (S33–34).

**(f)** (i) Translation `(x, y) → (x + 1, y + 1)`: pixels pushed off the right/bottom are lost, the
uncovered first row and column get 0 (S43–45; note Pillow's `ImageChops.offset` on S45 wraps around
instead):
```
0 0 0
0 1 2
0 4 5
```
(ii) Horizontal mirror `(x, y) → (W − 1 − x, y)`: each row reversed → `[[3, 2, 1], [6, 5, 4], [9, 8, 7]]`.
(iii) Vertical mirror `(x, y) → (x, H − 1 − y)`: rows in reverse order → `[[7, 8, 9], [4, 5, 6], [1, 2, 3]]`
(S48–50).
(iv) NN ×2 (`x_s = ⌊x_d / 2⌋` here): every pixel becomes a 2 × 2 block →
`[[1, 1, 2, 2], [1, 1, 2, 2], [4, 4, 5, 5], [4, 4, 5, 5]]`.
</details>

---

## Problem 7 ★: Point and line detection (10 pts)

A 5 × 5 image:

```
       c0  c1  c2  c3  c4
r0     10  10  10  10  10
r1     60  60  60  60  60
r2     10  10  10  10  10
r3     10  10  10  90  10
r4     10  10  10  10  10
```

Point mask `[−1 −1 −1; −1 8 −1; −1 −1 −1]`.

(a) Compute the point-mask response R at (r1, c2), (r2, c2) and (r3, c3).

(b) With the rule `|R| ≥ T` and T = 500, which pixels are detected as isolated points? Why does the
line also give a large response, and why is a threshold needed?

(c) Apply the four line masks (horizontal, +45°, vertical, −45°) at (r1, c2). Which orientation wins?

(d) Explain the difference between the discontinuity approach and the similarity approach to
segmentation, with two examples of each.

<details><summary>Solution</summary>

`R = Σ wᵢzᵢ`; with this mask `R = 8·centre − (sum of the 8 neighbours)`.

**(a)**
- (r1, c2), on the line: 8·60 − (10+10+10 + 60+60 + 10+10+10) = 480 − 180 = **300**
- (r2, c2), between line and dot: neighbours 60, 60, 60, 10, 10, 10, 10, 90 → sum 310; 8·10 − 310 = **−230**
- (r3, c3), the dot: 8·90 − 8·10 = 720 − 80 = **640**

The full response on the interior 3 × 3 (rows 1–3, cols 1–3) is
`[[300, 300, 300], [−150, −230, −230], [0, −80, 640]]`.

**(b)** Only (r3, c3) has |R| = 640 ≥ 500 → **one point detected**. The line pixels give 300 because the
mask responds to anything that differs from its surroundings, including a thin line; a flat area gives
0 because the mask sums to 0. The threshold separates the strong isolated response (an isolated pixel
differs from all 8 neighbours) from the weaker line response (a line pixel shares 2 neighbours with
its own value). Without `|R| ≥ T` (the deck's own code, S14) the line lights up as well.

**(c)** At (r1, c2) the 3 × 3 window is rows [10 10 10; 60 60 60; 10 10 10].
- Horizontal `[−1 −1 −1; 2 2 2; −1 −1 −1]`: −30 + 360 − 30 = **300**
- Vertical `[−1 2 −1]` in every row: each row gives −a + 2a − a = 0 → **0**
- +45° `[−1 −1 2; −1 2 −1; 2 −1 −1]`: (−10 −10 +20) + (−60 +120 −60) + (20 −10 −10) = **0**
- −45° `[2 −1 −1; −1 2 −1; −1 −1 2]`: **0**

**Horizontal wins** (largest response), correctly: the line runs horizontally (S15).

**(d)** **Discontinuity** (boundary approach): find abrupt changes in intensity: **point, line and edge
detection**. **Similarity** (region approach): group pixels that are alike by a predicate:
**thresholding, region growing, region splitting and merging** (and clustering) (S8).
</details>

---

## Problem 8 ★: Edge detection with Sobel, Prewitt and the Laplacian (10 pts)

A 3 × 3 neighbourhood around pixel z₅ (the 40):

```
20   30   90
20   40  100
30   50  110
```

(a) Compute the Sobel responses Gx (right column minus left column, weights 1, 2, 1) and Gy (bottom row
minus top row), the gradient magnitude (both √ and |·| + |·| forms) and the direction θ. Describe the edge.

(b) Repeat Gx and Gy with Prewitt. Why does Sobel weight the centre row/column by 2?

(c) Compute the 4-neighbour Laplacian `[0 −1 0; −1 4 −1; 0 −1 0]` at the centre. How are edges found
with the Laplacian, and what are its two weaknesses?

(d) Edge linking: two neighbouring edge pixels have gradient magnitudes 318 and 300 and directions
12.7° and 25°. With thresholds T = 25 (magnitude) and A = 15° (angle), are they linked?

<details><summary>Solution</summary>

**(a)** Gx = (90 + 2·100 + 110) − (20 + 2·20 + 30) = 400 − 90 = **310**.
Gy = (30 + 2·50 + 110) − (20 + 2·30 + 90) = 240 − 170 = **70**.
Magnitude √(310² + 70²) = √(96 100 + 4 900) = √101 000 = **317.8**; approximation |Gx| + |Gy| = **380**.
Direction θ = tan⁻¹(70/310) = **12.7°**.
The gradient points almost straight to the right (dark → bright), so the **edge runs almost
vertically** (the edge is perpendicular to the gradient), with the bright side on the right.

**(b)** Prewitt: Gx = (90 + 100 + 110) − (20 + 20 + 30) = 300 − 70 = **230**;
Gy = (30 + 50 + 110) − (20 + 30 + 90) = 190 − 140 = **50**; magnitude 235.4, θ = 12.3°.
Sobel's 2 gives more weight to the pixels closest to the centre: a little **smoothing** across the edge,
so it is less sensitive to noise than Prewitt (same direction, larger magnitude).

**(c)** L = 4·40 − (30 + 20 + 100 + 50) = 160 − 200 = **−40**. (8-neighbour version: 8·40 − 450 = −130.)
The Laplacian is a second derivative: it is zero in flat areas and on linear ramps and changes sign
across an edge, so edges are the **zero crossings**. Weaknesses: **very sensitive to noise** (second
derivative), gives **double edges**, and gives **no edge direction**. LoG (Gaussian smoothing first)
fixes the noise problem.

**(d)** |318 − 300| = 18 ≤ 25 ✓ and |12.7° − 25°| = 12.3° ≤ 15° ✓ → both conditions hold, so they **are
linked** (L17 S21: similar strength AND similar direction).
</details>

---

## Problem 9 ★: Background subtraction and shot boundaries (15 pts)

A camera watches a 6-pixel strip. Three frames of the empty scene:

```
f1:  50  52  49  51  50  120
f2:  52  50  51  49  52  118
f3:  51  51  50  50  51  122
```

Then a person walks in:

```
f4:  50  51  140 150  52  119
f5:  50  51   52 145 148  120
```

Threshold T = 30.

(a) Build the background I₀ by **offline averaging** of f1–f3. Compute `d = |f4 − I₀|` and the foreground
mask for f4.

(b) Compute the f5 mask with the same background, and with the **previous-frame** model (I₀ = f4).
Explain the difference.

(c) Use a **moving average** of the last three frames (f2, f3, f4) as the background for f5. Compute the
mask. What risk does a moving background have?

(d) List four problems that make background subtraction fail in practice, and the clean-up step the
deck applies to the mask.

(e) Shot boundary detection: four-bin grey histograms of consecutive frames are
`h1 = [40, 30, 20, 10]`, `h2 = [38, 32, 19, 11]`, `h3 = [39, 31, 21, 9]`, `h4 = [5, 10, 35, 50]`,
`h5 = [6, 9, 36, 49]`. Using the sum of absolute bin differences and a threshold of 50, where is the cut?

<details><summary>Solution</summary>

**(a)** I₀ = mean of f1, f2, f3 = **[51, 51, 50, 50, 51, 120]**.
d(f4) = |[50, 51, 140, 150, 52, 119] − I₀| = **[1, 0, 90, 100, 1, 1]** → mask (d > 30) =
**[0, 0, 1, 1, 0, 0]**: the person is at pixels 2–3. Small changes (noise, ±2) stay below T.

**(b)** Offline average: d = [1, 0, 2, 95, 97, 0] → mask **[0, 0, 0, 1, 1, 0]**: correct, the person
moved to pixels 3–4.
Previous frame: d = |f5 − f4| = [0, 0, 88, 5, 96, 1] → mask **[0, 0, 1, 0, 1, 0]**. Wrong twice: pixel 2
is a **ghost** (the place the person left), and pixel 3 is **missed** because it was covered by the
person in both frames (no change). Frame differencing finds *motion*, not *objects*, and fails inside
uniform moving objects.

**(c)** I₀ = mean(f2, f3, f4) = [51, 50.7, 80.3, 83, 51.7, 119.7].
d = [1, 0.3, 28.3, 62, 96.3, 0.3] → mask **[0, 0, 0, 1, 1, 0]**, correct this time. But the person who
stood at pixels 2–3 in f4 has already **leaked into the background** (80.3 instead of 50): pixel 2 is
only 28.3 away, just under T. A moving background adapts to slow lighting changes, but an object that
stops moving gets absorbed into the background and disappears (and leaves a ghost when it leaves).

**(d)** Problems (S39–46): **shadows** (detected as foreground), **gradual or sudden lighting changes**
(clouds, lights switched on), **camera motion** (everything changes), **dynamic background** (trees,
water, flickering screens), plus objects that stop moving and similar colours to the background.
Clean-up: threshold, then **erode** the mask (morphology) to remove isolated noise pixels (S41); dilate
or close to fill holes. OpenCV's `createBackgroundSubtractorMOG2` models each pixel as a mixture of
Gaussians to handle dynamic backgrounds and shadows.

**(e)** Distances: d(1,2) = 2 + 2 + 1 + 1 = **6**; d(2,3) = 1 + 1 + 2 + 2 = **6**;
d(3,4) = 34 + 21 + 14 + 41 = **110**; d(4,5) = 1 + 1 + 1 + 1 = **4**.
Only d(3,4) > 50 → **a cut between frames 3 and 4**: two shots (1–3 and 4–5). Histograms are used
because they ignore small object motion inside a shot (S37–38).
</details>

---

## Which of these are most likely 10-pointers

1. **The PAL/SECAM/NTSC table** with one "why" (PAL phase flip, SECAM alternate lines): Problem 1.
2. **A bilinear value at a fractional position** from a small grid, plus NN for comparison: Problem 4.
3. **A chain of S, R, T matrices** and "order matters": Problem 5.
4. **Alpha compositing** with numbers, and vector vs raster: Problem 3.
5. **Point / line mask responses** and Sobel gradient at one pixel: Problems 7–8.
6. **Background subtraction** with a small strip of frames: Problem 9.
