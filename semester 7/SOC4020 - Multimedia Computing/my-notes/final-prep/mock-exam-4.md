# Multimedia Computing: mock final exam 4 (L14–L24)

60 minutes, closed book, 100 pts (10 MCQ × 2 + 10 open × 8); this one drills the **"write the difference"** definitions in every (a), so answer each (a) as a small comparison table, show every step in (b), then open the solutions (all numbers checked in Python, none reused from mock 1 or the problem sets).

---

## Part 1: Multiple choice (10 × 2 = 20 pts)

1. How many scan lines per frame does SECAM use?
   a) 525  b) 625  c) 720  d) 1080
2. Which statement is true of a **vector** image?
   a) it stores one value per pixel  b) it turns blocky when enlarged  c) its file size grows with W × H
   d) it must be rasterized for display
3. Nearest-neighbour interpolation at (x, y) = (2.4, 1.7) copies which pixel (x, y)?
   a) (2, 2)  b) (2, 1)  c) (3, 2)  d) (3, 1)
4. Which mask responds most strongly to a **vertical** line?
   a) `[−1 −1 −1; 2 2 2; −1 −1 −1]`  b) `[2 −1 −1; −1 2 −1; −1 −1 2]`  c) `[−1 2 −1; −1 2 −1; −1 2 −1]`
   d) `[−1 −1 −1; −1 8 −1; −1 −1 −1]`
5. In **complete** linkage the distance between two clusters is:
   a) the smallest pairwise distance  b) the largest pairwise distance  c) the distance between the means
   d) the mean of all pairwise distances
6. Which method can separate two concentric rings of points?
   a) k-means  b) global thresholding  c) template matching  d) spectral clustering
7. A face detector has TP = 30 and FP = 10. Its precision is:
   a) 0.25  b) 0.33  c) 0.75  d) unknown without FN
8. With `TM_SQDIFF`, the best template position is at:
   a) the minimum of the map  b) the maximum of the map  c) a zero crossing  d) the median of the map
9. A 32 × 32 input, 5 × 5 kernel, padding 0, stride 1 gives an output of:
   a) 27 × 27  b) 28 × 28  c) 30 × 30  d) 32 × 32
10. Adaptive average pooling from 12 × 12 to an output of 3 × 3 uses windows of:
    a) 3 × 3, stride 3  b) 4 × 4, stride 3  c) 4 × 4, stride 4  d) 9 × 9, stride 1

<details><summary>Answers</summary>

1 **b** (PAL and SECAM: 625 lines, 25 fps; NTSC 525) ·
2 **d** (a, b, c describe raster images) ·
3 **a** (round(2.4) = 2, round(1.7) = 2) ·
4 **c** (the 2s run down the middle column; a = horizontal, b = −45°, d = point mask) ·
5 **b** (single = minimum, centroid = means, average = mean of pairs) ·
6 **d** (similarity graph + Laplacian handles non-convex shapes; k-means only makes round blobs) ·
7 **c** (TP/(TP + FP) = 30/40; FN is needed for recall, not precision) ·
8 **a** (SQDIFF = Σ(T − I)², 0 = perfect match) ·
9 **b** ((32 − 5 + 0)/1 + 1 = 28) ·
10 **c** (12/3 = 4: cells 0–3, 4–7, 8–11, no overlap).
</details>

---

## Part 2: Open questions (10 × 8 = 80 pts)

### Q1 (L14 Video) ★

(a) Write the differences between NTSC, PAL and SECAM (at least four rows: lines, frame rate, channel,
colour model, how chroma is sent, region). What problem does PAL's phase alternation solve, and how does
SECAM avoid it instead? (4)

(b) A web video is 960 × 540 at 30 fps, 8 bits per sample. (i) How many Y, Cb and Cr samples does one
frame hold in 4:4:4, 4:2:2 and 4:2:0? (ii) Give the bits per pixel and the raw data rate in Mbit/s for
4:4:4 and 4:2:0. (iii) How much storage do 10 s of raw 4:2:0 take? (4)

<details><summary>Solution</summary>

**(a)** (L14 S26–30)

| | NTSC | PAL | SECAM |
|---|---|---|---|
| Lines / frame | 525 | 625 | 625 |
| Frames / s | 29.97 | 25 | 25 |
| Channel | 6 MHz | 8 MHz | 8 MHz |
| Colour model | YIQ | YUV | YUV |
| Chroma sent | I and Q together, quadrature on one subcarrier ≈ 3.58 MHz | U and V together on ≈ 4.43 MHz, **V phase inverted every line** | **U and V on alternate lines**, one per line; receiver remembers the previous line |
| Region | North America, Japan | Western Europe, China, India | France, Eastern Europe |

NTSC's colour is a phase angle, so a phase error in transmission changes the **hue**. PAL flips the sign
of the chroma on every other line; averaging two neighbouring lines (comb filter) makes the phase errors
**cancel**. SECAM never sends U and V at the same time (one per line, "avec mémoire"), so there is no
U/V crosstalk to correct. All three: 4:3, interlaced.

**(b)** Pixels per frame = 960 × 540 = **518,400**.

(i)

| Scheme | Y | Cb | Cr | Total samples |
|---|---|---|---|---|
| 4:4:4 | 518,400 | 518,400 | 518,400 | 1,555,200 |
| 4:2:2 (chroma ½ horizontally) | 518,400 | 259,200 | 259,200 | 1,036,800 |
| 4:2:0 (chroma ½ both ways, one per 2 × 2) | 518,400 | 129,600 | 129,600 | 777,600 |

(ii) bpp = 8 × (total samples / pixels): 4:4:4 = **24**, 4:2:0 = **12** (4:2:2 = 16).
Rate = W × H × bpp × fps: 4:4:4 = 518,400 × 24 × 30 = **373.2 Mbit/s**; 4:2:0 = 518,400 × 12 × 30 =
**186.6 Mbit/s** (half).
(iii) 186.624 Mbit/s × 10 s = 1,866.24 Mbit ÷ 8 = **233.3 MB ≈ 0.23 GB** (4:4:4 would be 0.47 GB). This is
why video is also compressed (intra- and inter-frame, S34).
</details>

### Q2 (L15 Graphics) ★

(a) Write the differences between raster and vector images (four), and between modeling and rendering. (4)

(b) (i) A yellow sticker F₁ = (240, 220, 20) with α₁ = 0.5 lies on a grey background B = (100, 100, 100).
On top of the sticker is a blue label F₂ = (0, 60, 200) with α₂ = 0.25. Composite back to front and give
the final colour. (ii) How many bytes does an uncompressed 1024 × 768 RGB image (8 bits per channel)
take, and how many after enlarging it to 2048 × 1536? What happens to the size of a vector file when you
draw it bigger? (4)

<details><summary>Solution</summary>

**(a)**

| Raster (bitmap) | Vector |
|---|---|
| a colour value for every pixel on a grid | a list of shapes (lines, curves, fills) |
| blocky / blurry when enlarged | resolution independent, stays sharp |
| drives the screen directly | must be **rasterized** first |
| size grows with W × H | size grows with the number of shapes |
| photos (PNG, JPEG; Photoshop) | logos, fonts, diagrams (SVG) |

**Modeling** = the mathematical description of an object's **shape and appearance** (3D points, surfaces,
reflection model). **Rendering** = computing **shaded 2D images from those models** (visibility with the
z-buffer, lighting, ray tracing). Modeling says *what* is there; rendering says *what it looks like* from
a camera (L15 S8–15).

**(b)** (i) `c = α·F + (1 − α)·B`, back to front.
Sticker over grey: c₁ = 0.5·(240, 220, 20) + 0.5·(100, 100, 100) = (120 + 50, 110 + 50, 10 + 50) =
**(170, 160, 60)**.
Label over that: c = 0.25·(0, 60, 200) + 0.75·(170, 160, 60) = (0 + 127.5, 15 + 120, 50 + 45) =
**(127.5, 135, 95)**.
(ii) 1024 × 768 × 3 = **2,359,296 B** (2.25 MiB). 2048 × 1536 × 3 = **9,437,184 B** (9 MiB, 4× bigger, and
no new detail). A vector file keeps the **same size**: only the coordinates in the drawing instructions
are scaled.
</details>

### Q3 (L16 Geometric processing) ★

(a) Write the differences between nearest-neighbour, bilinear and bicubic interpolation (neighbours used,
quality, speed, typical artefact), and between forward and reverse mapping. (4)

(b) Point P = (6, 2), homogeneous coordinates. S = scale by 0.5, R = rotate 90° about the origin,
T = translate by (5, 1). (i) Apply S, then R, then T, and give the single matrix M. (ii) Apply them in the
order T, R, S. What does the comparison show? (iii) Where does x = 6 go under a horizontal mirror of an
8-pixel-wide image? (4)

<details><summary>Solution</summary>

**(a)**

| | Nearest neighbour | Bilinear | Bicubic |
|---|---|---|---|
| Neighbours | 1 | 4 (2 × 2) | 16 (4 × 4) |
| Rule | copy the closest pixel | linear in x, then in y | cubic polynomial per direction |
| Quality | blocky, jagged edges | smooth, slightly blurred | smoothest and sharpest |
| Speed | fastest | medium | slowest |
| Artefact | staircase | blur | overshoot outside 0–255 → clip |

**Forward mapping** walks the *source* pixels and sends each to its destination → **holes** (enlarging)
and **overlaps** (shrinking). **Reverse mapping** walks the *destination* pixels and asks where each comes
from → no holes, but the source position is fractional, so it must be **interpolated** (L16 S6–10).

**(b)** Matrices:
```
S = 0.5  0   0     R(90°) = 0 −1  0     T = 1 0 5
    0   0.5  0              1  0  0         0 1 1
    0    0   1              0  0  1         0 0 1
```
(i) S·P = (3, 1); R·(3, 1) = (0·3 − 1·1, 1·3 + 0·1) = (−1, 3); T·(−1, 3) = (−1 + 5, 3 + 1) = **(4, 4)**.
The rightmost matrix acts first, so **M = T·R·S**:
```
M =  0   −0.5  5        M·(6, 2, 1) = (0 − 1 + 5, 3 + 0 + 1, 1) = (4, 4, 1) ✓
     0.5  0    1
     0    0    1
```
(ii) T·P = (11, 3); R·(11, 3) = (−3, 11); S·(−3, 11) = **(−1.5, 5.5)**. Different from (4, 4): matrix
products are **not commutative**, so the order of transformations matters (S46).
(iii) `x' = W − 1 − x = 8 − 1 − 6 = **1**` (y unchanged).
</details>

### Q4 (L17 Segmentation I) ★

(a) Write the difference between the discontinuity and similarity approaches to segmentation, and between
gradient (Sobel, first derivative) and Laplacian (second derivative) edge detection. (4)

(b) A 3 × 3 window (centre 100) is shown below. Apply the four line masks (horizontal, +45°, vertical,
−45°). Which direction is the line? Then compute the Sobel Gx, Gy and the gradient magnitude at the same
centre. Why is it so small? (4)

```
25   35   90
30  100   20
95   25   15
```

<details><summary>Solution</summary>

**(a)** **Discontinuity** = find abrupt intensity changes: points, lines, edges (masks, gradients).
**Similarity** = group pixels that are alike by a rule: thresholding, region growing, split and merge,
clustering (L17 S8).

| | Gradient (Sobel, Prewitt) | Laplacian |
|---|---|---|
| Derivative | first | second |
| Edge at | **maximum** of the magnitude | **zero crossing** |
| Masks | two (Gx, Gy) | one |
| Gives direction | yes, θ = tan⁻¹(Gy/Gx) | no |
| Noise | moderate (Sobel smooths) | very sensitive, double edges |

**(b)** `R = Σ w·z`. Row sums 150, 150, 135; column sums 150, 160, 125; total 435.
- Horizontal `[−1 −1 −1; 2 2 2; −1 −1 −1]`: −150 + 2·150 − 135 = **15**
- +45° `[−1 −1 2; −1 2 −1; 2 −1 −1]`: 2·(95 + 100 + 90) − (435 − 285) = 570 − 150 = **420**
- Vertical `[−1 2 −1]` per row: −150 + 2·160 − 125 = **45**
- −45° `[2 −1 −1; −1 2 −1; −1 −1 2]`: 2·(25 + 100 + 15) − (435 − 140) = 280 − 295 = **−15**

The largest response is **+45°** (420): the bright line runs from bottom-left to top-right.
Sobel: Gx = (90 + 2·20 + 15) − (25 + 2·30 + 95) = 145 − 180 = **−35**; Gy = (95 + 2·25 + 15) −
(25 + 2·35 + 90) = 160 − 185 = **−25**; magnitude √(1225 + 625) = √1850 = **43.0**.
It is small because the centre lies **on** a thin line: both sides are dark, so there is no step to
measure. Gradient operators find edges (steps between regions); thin lines need the line masks.
</details>

### Q5 (L18 Segmentation II) ★

(a) Write the differences between global and adaptive thresholding, and between agglomerative and
divisive hierarchical clustering. (4)

(b) 1-D points 1, 4, 9, 11, 18. (i) Run agglomerative clustering with **single** linkage: list the merges
and their heights. (ii) Repeat with **complete** linkage. (iii) Cut each dendrogram to 2 clusters. (4)

<details><summary>Solution</summary>

**(a)**

| Global threshold | Adaptive threshold |
|---|---|
| one T for the whole image (`g = 1 if f ≥ T`) | a different T for each region or pixel |
| T from the histogram valley, the iterative method or Otsu | T = mean (or Gaussian-weighted mean) of the neighbourhood − C, or one T per sub-image |
| works with even lighting, bimodal histogram | needed for uneven lighting, shadows, scanned pages |
| fast | slower (a T per neighbourhood) |

| Agglomerative | Divisive |
|---|---|
| bottom-up: every point starts alone | top-down: all points in one cluster |
| merge the closest pair each step | split a cluster each step |
| needs a linkage (single, complete, average, Ward) | needs a split rule (e.g. cut the longest MST edge) |
| common, O(n²) distances | rarer, splitting is harder |

(L18 S15–19, S39–45)

**(b)** (i) Single linkage (min distance between members):

| Step | Merge | Height |
|---|---|---|
| 1 | 9 + 11 | 2 |
| 2 | 1 + 4 | 3 |
| 3 | {1, 4} + {9, 11} | 5 (4 to 9) |
| 4 | {1, 4, 9, 11} + 18 | 7 (11 to 18) |

(ii) Complete linkage (max distance): steps 1–2 are the same (2, 3). Then {1, 4}–{9, 11} = 11 − 1 = 10 and
{9, 11}–18 = 18 − 9 = 9, so:

| Step | Merge | Height |
|---|---|---|
| 3 | {9, 11} + 18 | **9** |
| 4 | {1, 4} + {9, 11, 18} | **17** (1 to 18) |

```
single                         complete
 7 |       ┌─────┴─────┐        17 |    ┌───────┴───────┐
 5 |   ┌───┴───┐       │         9 |    │           ┌───┴───┐
 3 | ┌─┴─┐     │       │         3 |  ┌─┴─┐         │       │
 2 | │   │   ┌─┴─┐     │         2 |  │   │       ┌─┴─┐     │
   | 1   4   9   11    18          |  1   4       9   11    18
```
(iii) Cut between the last two heights: single (cut at 6) → **{1, 4, 9, 11} and {18}**; complete (cut at
13) → **{1, 4} and {9, 11, 18}**. Single linkage chains through near neighbours; complete linkage prefers
compact groups.
</details>

### Q6 (L19 Segmentation III and detection) ★

(a) Write the differences between k-means, mean shift and spectral clustering: what you must choose, what
cluster shapes each finds, how it works in one line, and its cost. (4)

(b) Run mean shift with a **flat kernel of bandwidth h = 3** (window = all points within distance 3) on the
1-D points 2, 3, 5, 6, 12, 13, 15, 25. Start windows at 3, 6, 15 and 25. Where does each stop, and how many
clusters are there? (4)

<details><summary>Solution</summary>

**(a)**

| | k-means | Mean shift | Spectral |
|---|---|---|---|
| You choose | k (and the start centres) | bandwidth h | k and σ of the similarity |
| How | assign each point to the nearest centre, move each centre to its mean, repeat | move a window to the mean of the points inside until it stops at a density peak (mode) | similarity graph S, Laplacian **L = D − S**, eigenvectors of the k smallest eigenvalues, k-means on their rows |
| Shapes | round / convex blobs | any shape, number of clusters comes out | any, incl. non-convex (rings) |
| Cost | fast, but local minimum (depends on start) | slow, poor in high dimensions | eigen-decomposition, slow for large n |

(L19 S3–17; k-means L17 S48–53)

**(b)** Each step: window [x − 3, x + 3], new x = mean of the points inside, until x stops moving.
- Start **3**: [0, 6] → {2, 3, 5, 6}, mean 16/4 = **4**; [1, 7] → same points → stops at **4**.
- Start **6**: [3, 9] → {3, 5, 6}, mean 14/3 = 4.67; [1.67, 7.67] → {2, 3, 5, 6} → 4; then stays → **4**.
- Start **15**: [12, 18] → {12, 13, 15}, mean 40/3 = **13.33**; [10.33, 16.33] → same → stops at **13.33**.
- Start **25**: [22, 28] → {25} only → stays at **25**.

Three modes → **3 clusters: {2, 3, 5, 6}, {12, 13, 15}, {25}** (25 is an outlier on its own). Starting at 6
ends at the same mode as 3, so those points share a cluster. A larger h merges modes into fewer clusters.
</details>

### Q7 (L20 Face detection) ★

(a) Write the difference between face **detection** and face **recognition**, and between **precision**
and **recall**. Why can accuracy be misleading for a face detector? (4)

(b) A test set has 120 face windows and 880 non-face windows. The detector marks 110 windows as "face", and
96 of them really are faces. Fill in TP, FN, FP, TN and compute accuracy, precision, recall, FPR and F1.
What accuracy would a detector that always says "no face" get? (4)

<details><summary>Solution</summary>

**(a)** **Detection**: *is* there a face in the image, and *where* (a box)? **Recognition /
identification**: *whose* face is it (Jane or Erik)? Detection comes first and must ignore identity and
expression; recognition must use them (L19 S43–46).
**Precision** (PPV) = TP/(TP + FP): of the boxes I drew, how many are faces (hurt by false alarms).
**Recall** (TPR) = TP/(TP + FN): of the real faces, how many I found (hurt by misses). Accuracy counts TN
too, and almost every window in an image is a non-face, so a detector can score high accuracy while
missing faces (L20 S15–16).

**(b)** TP = **96**, FP = 110 − 96 = **14**, FN = 120 − 96 = **24**, TN = 880 − 14 = **866**.

| | predicted face | predicted non-face |
|---|---|---|
| face (120) | TP = 96 | FN = 24 |
| non-face (880) | FP = 14 | TN = 866 |

- Accuracy = (96 + 866)/1000 = **0.962**
- Precision = 96/110 = **0.873**
- Recall = 96/120 = **0.800**
- FPR = 14/880 = **0.016**
- F1 = 2TP/(2TP + FP + FN) = 192/230 = **0.835**

Always "no face": TN = 880, TP = 0 → accuracy **0.88**, yet recall 0. Accuracy alone hides the misses.
</details>

### Q8 (L21 Feature matching) ★

(a) Write the differences between template matching and SIFT feature matching (what is compared, scale,
rotation, lighting, cost). List the limitations of template matching. (4)

(b) Slide the 2 × 2 template T over the 4 × 4 image I with `TM_SQDIFF = Σ(T − patch)²`. Give the size of the
result map, the full map and the best position (x, y). If every pixel of I became 20 brighter, what would
the score at the true match be? (4)

```
I =  5   5  40  10        T = 30  60
     5  30  60   5            60  30
    40  60  30   5
    10   5   5  90
```

<details><summary>Solution</summary>

**(a)**

| Template matching | SIFT matching |
|---|---|
| compares raw pixel blocks at every position | compares 128-value descriptors at keypoints |
| fixed size: **not scale invariant** | keypoints found at their own scale (DoG pyramid) |
| fixed angle: **not rotation invariant** | descriptor measured relative to the dominant orientation |
| brightness changes the score (non-normalised) | gradients + unit-length vector ignore brightness |
| needs a **well-formed template** of the exact object; fails with occlusion, viewpoint change | local features survive partial occlusion and small deformation |
| slow: every position × every size × every angle | only a few hundred keypoints to compare |

Limitations of template matching (L21 S6): not scale invariant, not rotation invariant, needs a
well-formed template; also sensitive to lighting, occlusion and deformation, and expensive.

**(b)** Map size (W − w + 1) × (H − h + 1) = (4 − 2 + 1) × (4 − 2 + 1) = **3 × 3**.
E.g. (0, 0): patch [5 5; 5 30] → (30 − 5)² + (60 − 5)² + (60 − 5)² + (30 − 30)² = 625 + 3025 + 3025 + 0 = 6675.
```
SQDIFF   x=0    x=1    x=2
y=0     6675   2825   3225
y=1     2825      0   5450
y=2     3225   5450   9650
```
Best = **minimum = 0 at (x = 1, y = 1)**, the patch [30 60; 60 30] equals T.
20 brighter: every difference is −20 → 4·400 = **1600**, no longer 0: plain SQDIFF is sensitive to
brightness (a normalised score such as `TM_CCOEFF_NORMED` fixes this).
</details>

### Q9 (L22–L23 Deep learning, CNNs) ★

(a) Write the difference between a fully connected (dense) layer and a convolution layer (weights,
weight sharing, spatial structure, parameter count), and between padding 0 ("valid") and "same" padding,
and stride 1 vs stride 2. (4)

(b) Trace the network: input 32 × 32 × 3 → Conv(8 filters, 5 × 5, P = 0, S = 1) + ReLU → MaxPool 2 × 2,
stride 2 → Conv(16 filters, 3 × 3, P = 1, S = 2) + ReLU → Flatten → Dense(10) + softmax. Give every output
shape and every parameter count, and the total. How many parameters does Dense(10) need if Flatten is
replaced by global average pooling? (4)

<details><summary>Solution</summary>

**(a)**

| Dense layer | Convolution layer |
|---|---|
| every input connected to every output | each output sees only a small K × K window (local) |
| one weight per connection | the same small kernel is **shared** over all positions |
| ignores the 2-D layout (input flattened) | keeps the spatial layout, gives a feature map |
| inputs × units + units parameters (huge) | K·K·C_in·C_out + C_out parameters (small) |

**Padding 0 ("valid")**: the output shrinks by K − 1. **"Same"** padding adds (K − 1)/2 zeros round the
border (P = 1 for 3 × 3) so the output keeps the input size. **Stride 1** moves the kernel one pixel;
**stride 2** skips every other position and roughly **halves** the output (L22 S79–81, L23 S24).

**(b)** `out = ⌊(N − K + 2P)/S⌋ + 1`; conv parameters `K·K·C_in·C_out + C_out`.

| Layer | Output shape | Parameters |
|---|---|---|
| Conv(8, 5 × 5) | (32 − 5)/1 + 1 = **28 × 28 × 8** | 5·5·3·8 + 8 = **608** |
| MaxPool 2 × 2 | **14 × 14 × 8** | 0 |
| Conv(16, 3 × 3, P 1, S 2) | ⌊(14 − 3 + 2)/2⌋ + 1 = ⌊6.5⌋ + 1 = **7 × 7 × 16** | 3·3·8·16 + 16 = **1,168** |
| Flatten | 7·7·16 = **784** | 0 |
| Dense(10) + softmax | **10** | 784·10 + 10 = **7,850** |
| **Total** | | **9,626** |

With GAP: 7 × 7 × 16 → **16** values, Dense(10) = 16·10 + 10 = **170** (total 1,946).
</details>

### Q10 (L24 CNN layers and fine-tuning) ★

(a) Write the differences between max pooling and average pooling, between global average pooling and
Flatten, and between fine-tuning a pre-trained CNN and training from scratch. (4)

(b) For the 6 × 6 feature map below: (i) give the window size and stride that adaptive pooling uses for an
output of 2 × 2 and of 3 × 3; (ii) apply adaptive **max** and adaptive **average** pooling with output
2 × 2; (iii) global average pooling. (4)

```
4 0 7 2 1 5
1 3 2 8 0 6
5 9 1 4 3 2
0 2 6 1 7 3
8 1 3 5 2 9
2 4 0 3 6 1
```

<details><summary>Solution</summary>

**(a)**

| Max pooling | Average pooling |
|---|---|
| keeps the largest value of each window | keeps the mean of each window |
| keeps the strongest feature ("is it there?") | smoother, keeps the overall level |
| ignores weak activations | weak activations dilute strong ones |

| Global average pooling | Flatten |
|---|---|
| one mean per channel: H × W × C → C | every value: H × W × C → H·W·C |
| no parameters, tiny next Dense layer | huge next Dense layer, overfits |
| any input size works | fixed input size |

| Fine-tuning | From scratch |
|---|---|
| start from ImageNet weights (VGG, ResNet) | random weights |
| freeze early layers, add a new head, train the head + last layers with a **small learning rate** | train every layer, normal learning rate |
| works with a small data set, little compute | needs a large data set and long training |

(L24 S35–41, S56–60)

**(b)** (i) Adaptive cell i covers `floor(i·N/M)` to `ceil((i+1)·N/M) − 1`. N = 6, M = 2: rows/cols 0–2 and
3–5 → **window 3, stride 3**. N = 6, M = 3: 0–1, 2–3, 4–5 → **window 2, stride 2**.
(ii) The four 3 × 3 blocks:

| Block | Values | Max | Sum | Average |
|---|---|---|---|---|
| top-left | 4 0 7 / 1 3 2 / 5 9 1 | 9 | 32 | 32/9 = 3.556 |
| top-right | 2 1 5 / 8 0 6 / 4 3 2 | 8 | 31 | 31/9 = 3.444 |
| bottom-left | 0 2 6 / 8 1 3 / 2 4 0 | 8 | 26 | 26/9 = 2.889 |
| bottom-right | 1 7 3 / 5 2 9 / 3 6 1 | 9 | 37 | 37/9 = 4.111 |

Adaptive max → **[[9, 8], [8, 9]]**; adaptive average → **[[3.556, 3.444], [2.889, 4.111]]**.
(iii) GAP = 126/36 = **3.5** (= adaptive average pooling with output 1 × 1).
</details>

---

## Self-check

Score the MCQs (2 each) and give yourself 0–4 on every (a) and (b). If an (a) table took you more than
3 minutes, drill that comparison again: the definitions are 40 of the 100 points.
