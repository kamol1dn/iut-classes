# Multimedia Computing: mock final exam 2 (L14–L24)

Same shape as the real exam and [mock 1](00-mock-exam.md), a little easier: 60 minutes, closed book, **100 pts = 10 MCQ × 2 + 10 open questions × 8** (each (a) 4-pt definition + (b) 4-pt practical); write every (a) in 2–3 sentences, show every step of every (b), then open the solutions (all numbers checked in Python, none repeated from mock 1 or the problem sets).

---

## Part 1: Multiple choice (10 × 2 = 20 pts)

1. Which video connection carries luma and chroma on two separate wires?
   a) composite  b) S-video  c) component  d) SDI coax
2. How many scan lines does one NTSC field contain?
   a) 262.5  b) 312.5  c) 525  d) 625
3. An LCD pixel is called transmissive because it:
   a) emits its own light  b) filters a backlight  c) reflects room light  d) redraws a vector shape
4. Which method can leave holes (destination pixels nobody writes) in the output image?
   a) reverse mapping  b) inverse mapping  c) forward mapping  d) block averaging
5. Which mask is the horizontal line detector?
   a) [−1 2 −1; −1 2 −1; −1 2 −1]  b) [2 −1 −1; −1 2 −1; −1 −1 2]
   c) [−1 −1 2; −1 2 −1; 2 −1 −1]  d) [−1 −1 −1; 2 2 2; −1 −1 −1]
6. In single linkage, the distance between two clusters is the:
   a) largest pairwise distance  b) mean pairwise distance  c) distance between centroids
   d) smallest pairwise distance
7. In spectral clustering the graph Laplacian is:
   a) L = D − S  b) L = S − D  c) L = D · S  d) L = D + S
8. During AdaBoost training, the examples the last weak classifier got wrong:
   a) are dropped from the set  b) get lower weights  c) get higher weights  d) swap their labels
9. A 6 × 6 × 3 image convolved (no padding, stride 1) with **one** 3 × 3 × 3 filter gives:
   a) 4 × 4 × 3  b) 4 × 4 × 1  c) 6 × 6 × 1  d) 6 × 6 × 3
10. Which activation is ReLU with an upper cap, meant for low-precision (mobile) networks?
    a) ReLU6  b) GELU  c) SiLU  d) tanh

<details><summary>Answers</summary>

1 **b** (S-video = one wire for Y, one for C; composite = 1 wire, component = 3) ·
2 **a** (525 lines / 2 fields; 312.5 is PAL/SECAM) ·
3 **b** (the liquid crystal between two polarizers only rotates the backlight's polarization; LED/OLED are emissive) ·
4 **c** (forward mapping gives holes and overlaps; reverse = inverse mapping avoids both) ·
5 **d** (the row of 2s lies along the line; a is vertical, b is −45°, c is +45°) ·
6 **d** (single = min, complete = max, average = mean of pairs, centroid = distance of means) ·
7 **a** (D = diagonal degree matrix of row sums of S) ·
8 **c** (misclassified examples get heavier so the next stump focuses on them) ·
9 **b** (the filter is as deep as the input and one filter gives one 2-D map: 6 − 3 + 1 = 4) ·
10 **a** (min(max(0, x), 6); GELU is the Transformer one, SiLU = x·σ(x)).
</details>

---

## Part 2: Open questions (10 × 8 = 80 pts)

### Q1 (L14 Video) ★

(a) Explain progressive and interlaced scanning. What is a field? Why does a fast helicopter blade look
wrong in interlaced video, and which scan does HDTV use? (4)

(b) A 640 × 480 video at 30 fps, 8 bits per sample. Give the bits per pixel and the raw bit rate for
4:4:4, 4:2:2 and 4:2:0. How many Y, Cb and Cr samples are in one 4:2:0 frame, and how many megabytes
does a 10-second 4:2:0 clip take uncompressed? (4)

<details><summary>Solution</summary>

**(a)** **Progressive**: every line of the frame is drawn in order, top to bottom. **Interlaced**: the
odd lines are drawn first (the **odd field**), then the even lines (the **even field**); one **field** =
half the lines, and **two fields make one frame** (NTSC: 262.5 lines per field, 59.94 fields/s) (L14
S15–17). The two fields are captured about 1/60 s apart, so something moving fast is in a different
place in each field and the combined frame shows it doubled and combed (the helicopter, S18).
HDTV moves to **progressive** scan (and 16:9) (S32–33).

**(b)** Bits per pixel at 8 bits per sample: a 4 × 2 block has 8 Y + (8, 4 or 2) Cb + the same Cr →
4:4:4 = 24 · 4:2:2 = 16 · 4:2:0 = 12.
Rate = W × H × bpp × fps:

| Scheme | bpp | 640 × 480 × bpp × 30 |
|---|---|---|
| 4:4:4 | 24 | **221.2 Mbit/s** |
| 4:2:2 | 16 | **147.5 Mbit/s** |
| 4:2:0 | 12 | **110.6 Mbit/s** |

One 4:2:0 frame: Y = 640 × 480 = **307 200**; Cb = Cr = 320 × 240 = **76 800** each (half in both
directions).
10 s of 4:2:0: 110 592 000 × 10 = 1 105 920 000 bits ÷ 8 = 138 240 000 bytes ≈ **138.2 MB**.
</details>

### Q2 (L15 Graphics) ★

(a) What does α mean in alpha compositing? Write the "over" formula, say what α = 0 and α = 1 give, and
why the formula is safe when foreground and background have the same colour. What is rasterization? (4)

(b) A foreground pixel F = (100, 200, 50) with α = 0.75 is composited over B = (20, 40, 200). Compute the
result. How many bytes does an uncompressed 8-bit RGB raster image of 1280 × 720 need? (4)

<details><summary>Solution</summary>

**(a)** α is the **fraction of the pixel covered by the foreground** (its opacity). Over:
**c = α·c_f + (1 − α)·c_b**. α = 1 → the foreground replaces the background; α = 0 → the background is
left unchanged (L15 S45–46). The two weights add up to 1, so if c_f = c_b = c the result is
αc + (1 − α)c = c: compositing never changes a uniform area (S46). **Rasterization** = converting a
vector description (lines, curves, fills) into pixels on a grid; a vector image must be rasterized
before a raster device (a screen) can show it (S41–44).

**(b)** c = 0.75·F + 0.25·B:
R = 0.75·100 + 0.25·20 = 75 + 5 = **80**; G = 0.75·200 + 0.25·40 = 150 + 10 = **160**;
B = 0.75·50 + 0.25·200 = 37.5 + 50 = **87.5** → **(80, 160, 87.5)** (mostly foreground).
Raster size = W × H × 3 bytes = 1280 × 720 × 3 = **2 764 800 bytes** ≈ 2.76 MB.
</details>

### Q3 (L16 Geometric processing) ★

(a) Explain forward mapping and reverse (inverse) mapping, and the two problems of forward mapping. Write
the 3 × 3 homogeneous matrices for scaling by (sx, sy), rotation by θ and translation by (tx, ty). (4)

(b) For the 3 × 3 image B below: (i) bilinear value at (x, y) = (0.75, 1.25) (show top, bottom, p);
(ii) nearest-neighbour value at the same point; (iii) mirror B vertically. (4)

```
        x=0  x=1  x=2
y=0      40   80   20
y=1      60   10   90
y=2      30   70   50
```

<details><summary>Solution</summary>

**(a)** **Forward mapping**: for each **source** pixel compute where it lands. Two problems: **holes**
(destination pixels nobody maps to, e.g. when enlarging) and **overlaps** (two sources land on one
destination, e.g. when shrinking). **Reverse mapping**: for each **destination** pixel compute where it
comes from in the source, so every output pixel gets exactly one value; the source address is
fractional, so it is interpolated (L16 S6–10).
```
S = | sx 0  0 |   R = | cos θ  −sin θ  0 |   T = | 1 0 tx |
    | 0  sy 0 |       | sin θ   cos θ  0 |       | 0 1 ty |
    | 0  0  1 |       |   0       0    1 |       | 0 0 1  |
```

**(b)** (i) x₀ = 0, y₀ = 1, dx = 0.75, dy = 0.25. NW = B(1,0) = 60, NE = B(1,1) = 10, SW = B(2,0) = 30,
SE = B(2,1) = 70.
top = 60 + 0.75·(10 − 60) = 60 − 37.5 = **22.5**
bottom = 30 + 0.75·(70 − 30) = 30 + 30 = **60**
p = 22.5 + 0.25·(60 − 22.5) = 22.5 + 9.375 = **31.875**
(Check with weights 0.1875·60 + 0.5625·10 + 0.0625·30 + 0.1875·70 = 11.25 + 5.625 + 1.875 + 13.125 = 31.875 ✓;
the biggest weight is on NE = 10, the closest pixel.)
(ii) round(0.75) = 1, round(1.25) = 1 → pixel (x = 1, y = 1) = **10**.
(iii) Vertical mirror `(x, y) → (x, H − 1 − y)`: rows in reverse order:
```
30 70 50
60 10 90
40 80 20
```
</details>

### Q4 (L17 Segmentation I) ★

(a) Explain background subtraction: the difference image, the threshold, the clean-up step, and the
three ways the deck estimates the background. Name one problem. (4)

(b) Apply the four line masks (horizontal, +45°, vertical, −45°) and the point mask to the centre of the
window below. Which line direction wins? With T = 500, is the centre an isolated point? (4)

```
 5  5 80
 5 80  5
80  5  5
```

<details><summary>Solution</summary>

**(a)** Keep a model of the empty scene I₀ and compare every frame with it: **d(x, t) = |I(x, t) − I₀(x, t)|**;
pixels with **d > T** are foreground; the binary mask is then **eroded** (morphology) to remove isolated
noise pixels (L17 S41). Background models (S42): **offline average** of T empty frames
I₀ = (1/T) Σ I(x, t); **previous frame** I₀ = I(x, t − 1) (frame differencing); **moving average** of
the recent frames (weighted). Problems: shadows, gradual or sudden lighting changes, camera motion,
dynamic background such as trees and water (S39–46).

**(b)** R = Σ wᵢzᵢ over the window:
- Horizontal `[−1 −1 −1; 2 2 2; −1 −1 −1]`: −90 + 2·90 − 90 = **0**
- +45° `[−1 −1 2; −1 2 −1; 2 −1 −1]`: the three 2s sit on the three 80s → 2·240 − 6·5 = 480 − 30 = **450**
- Vertical `[−1 2 −1]` in every row: (−5 + 10 − 80) + (−5 + 160 − 5) + (−80 + 10 − 5) = −75 + 150 − 75 = **0**
- −45° `[2 −1 −1; −1 2 −1; −1 −1 2]`: (10 − 5 − 80) + (−5 + 160 − 5) + (−80 − 5 + 10) = **0**

**+45° wins**: the bright line runs from bottom-left to top-right.
Point mask: R = 8·80 − (5·6 + 80·2) = 640 − 190 = **450**. |450| < 500 → **not** an isolated point. The
point mask also reacts to a line (it shares 2 neighbours with its own value), so the threshold T is what
separates lines from real points.
</details>

### Q5 (L18 Segmentation II) ★

(a) What does Otsu's method maximise (give the formula), and why is that the same as minimising the
within-class variance? What is a dendrogram, and how do you read k clusters from it? (4)

(b) (i) Run the iterative global threshold on the pixels 10, 20, 30, 40, 50, 90, 200, 220 (start from the
mean). (ii) Build the **complete-linkage** dendrogram of the 1-D points 1, 2, 6, 8, 15 (merges and
heights) and cut it into 2 clusters. (4)

<details><summary>Solution</summary>

**(a)** Otsu tries every threshold T and keeps the one that **maximises the between-class variance**
**σ_b² = ω₀ω₁(μ₁ − μ₀)²** (ω = class fractions, μ = class means), i.e. η = σ_b²/σ_t² (L18 S27–29).
The total variance σ_t² = σ_within² + σ_b² does not depend on T, so maximising σ_b² minimises
σ_within². A **dendrogram** is the tree of an agglomerative clustering: leaves = data points, each join
drawn at the **merge distance**, root = all data. Cut it with a horizontal line: the number of vertical
branches the cut crosses = k clusters (S46–48).

**(b)** (i) Mean = 660/8 = **82.5**.

| Iter | T | G1 (> T) | m1 | G2 (≤ T) | m2 | new T |
|---|---|---|---|---|---|---|
| 1 | 82.5 | 90, 200, 220 | 170 | 10, 20, 30, 40, 50 | 30 | **100** |
| 2 | 100 | 200, 220 | 210 | 10, 20, 30, 40, 50, 90 | 40 | **125** |
| 3 | 125 | same groups | 210 | same | 40 | 125 → **converged** |

Final **T = 125** (the 90 moved to the dark class in iteration 2).

(ii) Complete linkage (cluster distance = **largest** pair):

| Step | Merge | Height |
|---|---|---|
| 1 | 1 + 2 | 1 |
| 2 | 6 + 8 | 2 |
| 3 | {1, 2} + {6, 8} | max = 8 − 1 = **7** (vs {6, 8}–15 = 15 − 6 = 9) |
| 4 | {1, 2, 6, 8} + 15 | max = 15 − 1 = **14** |

```
 14 |       ┌──────┴───────┐
    |       │              │
  7 |   ┌───┴────┐         │
  2 |   │      ┌─┴─┐       │
  1 |  ┌┴┐     │   │       │
    |  1 2     6   8       15
```
Cut between 7 and 14 (e.g. at 10) → **{1, 2, 6, 8} and {15}**. (Single linkage would join at 1, 2, 4, 7.)
</details>

### Q6 (L19 Segmentation III and detection) ★

(a) Describe the k-means (Lloyd) algorithm and its objective. Why can two runs give different answers?
What is the feature vector of a pixel when k-means segments a colour image? (4)

(b) Run mean shift with a **flat kernel of bandwidth h = 2** (window = all points within distance 2) on
1, 2, 3, 8, 9, 10, 11, 20, starting windows at 1, 8, 11 and 20. Where does each stop, and how many
clusters are there? What would a much larger h do? (4)

<details><summary>Solution</summary>

**(a)** Choose k → pick k starting centres → **assign** every point to its nearest centre → **update**
each centre to the mean of its points → repeat until nothing changes (L17 S48–53). Objective: minimise
the **within-cluster sum of squares** Σᵢ Σ_{x∈Sᵢ} ‖x − μᵢ‖². Lloyd only finds a **local** minimum that
depends on the starting centres, so different starts can give different clusters (run several times,
keep the lowest SSE). A pixel's feature vector is (R, G, B), or (R, G, B, x, y) so that segments are
also spatially coherent (S54–60).

**(b)**
- Start 1: window [−1, 3] → {1, 2, 3}, mean **2**; window [0, 4] → same points → stop at **2**.
- Start 8: [6, 10] → {8, 9, 10}, mean **9**; [7, 11] → {8, 9, 10, 11}, mean **9.5**; [7.5, 11.5] → same → stop at **9.5**.
- Start 11: [9, 13] → {9, 10, 11}, mean **10**; [8, 12] → {8, 9, 10, 11}, mean **9.5** → stop at **9.5**.
- Start 20: [18, 22] → {20} → stays at **20**.

Windows that end at the same mode are one cluster → **3 clusters**: {1, 2, 3}, {8, 9, 10, 11}, {20}.
A much larger h merges the modes → **fewer** clusters (small h → many). You choose h, not k (L19 S3–8).
</details>

### Q7 (L20 Face detection) ★

(a) What is an integral image? Why does it make Viola–Jones fast? What does AdaBoost contribute? (4)

(b) (i) Compute the integral image of I below and use **four** of its values to sum the block at rows 1–3,
columns 1–2. (ii) A detector gives TP = 40, FN = 10, FP = 8, TN = 142. Compute accuracy, precision and
recall. (4)

```
I = 2 0 1 3
    1 4 2 0
    3 1 0 2
    0 2 5 1
```

<details><summary>Solution</summary>

**(a)** II(x, y) = the **sum of all pixels above and to the left of (x, y), inclusive**, built in one
pass: II(y,x) = I(y,x) + II(y−1,x) + II(y,x−1) − II(y−1,x−1) (L20 S41–47). Then the sum of **any**
rectangle costs **4 look-ups and 3 additions/subtractions** (D − B − C + A), whatever its size, so
thousands of Haar features per window at every position and scale are affordable. **AdaBoost** picks the
few useful features out of thousands (one decision stump per round), re-weights the training examples
and combines the weak classifiers into one weighted strong classifier (S23–26, 48).

**(b)** (i)
```
I = 2 0 1 3        II =  2  2  3  6
    1 4 2 0              3  7 10 13
    3 1 0 2              6 11 14 19
    0 2 5 1              6 13 21 27
```
(Check II(2,2) = 0 + II(1,2) + II(2,1) − II(1,1) = 0 + 10 + 11 − 7 = 14 ✓.)
Block rows 1–3, cols 1–2: D = II(3,2) = 21, B = II(0,2) = 3, C = II(3,0) = 6, A = II(0,0) = 2 →
21 − 3 − 6 + 2 = **14** ✓ (direct: 4 + 2 + 1 + 0 + 2 + 5 = 14).
(ii) Accuracy = (40 + 142)/200 = **0.91**; precision = 40/(40 + 8) = **0.833**; recall = 40/(40 + 10) =
**0.80**. (FPR = 8/150 = 0.053; F1 = 0.816.)
</details>

### Q8 (L21 Feature matching) ★

(a) How does template matching work? For TM_SQDIFF and TM_CCORR, is the best match the minimum or the
maximum? Why are SIFT features invariant to scale, rotation and brightness when template matching is
not? (4)

(b) (i) What is the size of the result map for a 320 × 240 image and a 32 × 24 template?
(ii) Compute the full TM_SQDIFF map Σ(T − patch)² for the image I and template T below. Where is the best
match? (4)

```
I = 5 9 2 7        T = 9 2
    1 3 8 4            3 8
    6 1 3 8
```

<details><summary>Solution</summary>

**(a)** Slide the template over the image; at every position compare it with the patch underneath and
write a score into a **result map**; the best score marks the match (L21 S3–5). **TM_SQDIFF** =
Σ(T − I)²: **best = minimum** (0 = perfect). **TM_CCORR** = ΣT·I: **best = maximum** (but bright areas
score high too). Template matching compares raw pixels at one size and angle, so it is not scale or
rotation invariant (S6). SIFT searches **all scales** (DoG pyramid, each keypoint gets its own σ),
measures the descriptor **relative to the dominant orientation**, and uses gradients (ignore + b) and a
unit-length vector (ignores × a) for brightness (S53–61).

**(b)** (i) (W − w + 1) × (H − h + 1) = (320 − 32 + 1) × (240 − 24 + 1) = **289 × 217**.
(ii) Result map 3 columns × 2 rows. E.g. at (x=0, y=0): patch [5 9; 1 3] → 16 + 49 + 4 + 25 = 94.
```
SQDIFF   x=0   x=1   x=2
y=0       94     0   115
y=1      123   101     5
```
Best = **minimum 0 at (x = 1, y = 0)**: the patch [9 2; 3 8] equals the template. (x = 2, y = 1) is a
near miss (5).
</details>

### Q9 (L22–L23 Deep learning, CNNs) ★

(a) What is a perceptron? Why must a neural network use a non-linear activation function, and what does
softmax do in the output layer? (4)

(b) (i) Convolve the 4 × 4 image with the 3 × 3 kernel (no padding, stride 1). (ii) Output size for a
32 × 32 input with a 5 × 5 kernel, P = 2, S = 1, and with P = 0, S = 3. (iii) Parameters of a Conv2D layer
with 10 filters of 5 × 5 on an RGB input. (4)

```
image = 2 1 0 3        kernel = 1 0 1
        0 3 1 1                 0 1 0
        1 2 4 0                 1 0 1
        3 0 1 2
```

<details><summary>Solution</summary>

**(a)** A **perceptron** is one artificial neuron: a weighted sum of the inputs plus a bias, passed
through an activation, **y = f(w₁x₁ + … + wₙxₙ + b)** (step function in the original) (L22 S28). Without
a non-linear activation every layer is a matrix product plus a bias, and a chain of linear layers is
**one linear map**: depth would add nothing, and no curved decision boundary (e.g. XOR) could be learned
(S36, 46). **Softmax** turns the output scores into probabilities **pᵢ = e^{zᵢ}/Σe^{zⱼ}**, each in (0, 1),
**summing to 1**, one neuron per class; the largest is the prediction (S47–49).

**(b)** (i) This kernel adds the four corners and the centre of each 3 × 3 window.
Top-left: 2 + 0 + 1 + 4 + **3** = **10**; top-right: 1 + 3 + 2 + 0 + **1** = **7**;
bottom-left: 0 + 1 + 3 + 1 + **2** = **7**; bottom-right: 3 + 1 + 0 + 2 + **4** = **10** →
**[[10, 7], [7, 10]]** (2 × 2 = 4 − 3 + 1).
(ii) `out = ⌊(N − K + 2P)/S⌋ + 1`: (32 − 5 + 4)/1 + 1 = **32** (same size); ⌊27/3⌋ + 1 = 9 + 1 = **10**.
(iii) 5·5·3·10 weights + 10 biases = 750 + 10 = **760**.
</details>

### Q10 (L24 CNN layers and fine-tuning) ★

(a) What is fine-tuning? Give its four steps. Why freeze the early layers, and why use a small learning
rate? (4)

(b) Apply ReLU to the feature map below, then 2 × 2 max pooling and 2 × 2 average pooling (stride 2).
What do **adaptive average pooling** with output 1 × 1 and with output 2 × 2 give for the ReLU map? (4)

```
 3 −1  5  2
−4  6 −2  0
 1  0 −3  7
 2 −5  4  1
```

<details><summary>Solution</summary>

**(a)** **Fine-tuning** = start from a CNN already trained on a big data set and adapt it to a new task
instead of training from scratch; best for small data sets (L24 S56). Steps (S58): (1) take a model
**pre-trained on ImageNet** (VGG, ResNet, Inception); (2) **freeze** the early layers; (3) **add new
layers** for the new classes; (4) train the new layers **plus the last few** pre-trained layers with a
**small learning rate**. Early layers hold **generic** features (edges, textures, shapes) useful for any
image, and freezing them leaves far fewer weights to learn from little data. A small learning rate only
nudges the pre-trained weights, so the good features are not wiped out (and it avoids overfitting).

**(b)** ReLU (negatives → 0):
```
3 0 5 2
0 6 0 0
1 0 0 7
2 0 4 1
```
Max pooling: max(3, 0, 0, 6) = 6, max(5, 2, 0, 0) = 5, max(1, 0, 2, 0) = 2, max(0, 7, 4, 1) = 7 →
**[[6, 5], [2, 7]]**.
Average pooling: 9/4 = 2.25, 7/4 = 1.75, 3/4 = 0.75, 12/4 = 3 → **[[2.25, 1.75], [0.75, 3]]**.
Adaptive average, output 1 × 1: one window = the whole map → 31/16 = **1.9375** (= global average
pooling). Adaptive average, output 2 × 2: 4/2 = 2 → window 2 × 2, stride 2 → **the same as ordinary
average pooling, [[2.25, 1.75], [0.75, 3]]**. Adaptive pooling fixes the **output** size; the window and
stride follow from the input (S40).
</details>

---

## Self-check

Score the MCQs (2 each) and give yourself 0–4 on every (a) and (b). If any (b) here took more than 4
minutes, redo the matching problem set calculation once more before the exam.
