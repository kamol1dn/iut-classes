# Multimedia Computing: mock final exam (L14–L24)

Shaped like the format in the classmate's guide (12-14): **Part 1: 10 MCQ × 2 = 20 pts. Part 2: 10 open
questions × 8 pts = 80 pts**, each = **(a) a 4-pt definition / explanation + (b) a 4-pt practical part**,
about one per lecture. That matches the professor's board (MCQ 20, open-ended 80, every question has
sub-questions); the exact one-per-lecture split is the guide's guess.

Time yourself: 60–90 minutes, closed book. For (a) write 2–3 sentences + one example. For (b) show every
step (step marks). Then open the solutions. All numbers checked in Python. The numbers differ from the
problem sets ([02](02-problems-L14-L17.md), [03](03-problems-L18-L21.md),
[04](04-problems-L22-L24.md)), so this is fresh practice.

---

## Part 1: Multiple choice (10 × 2 = 20 pts)

1. Which analog TV system inverts the phase of the chroma signal on every other line?
   a) NTSC  b) PAL  c) SECAM  d) HDTV
2. How many bits per pixel does 4:2:2 video need at 8 bits per sample?
   a) 8  b) 12  c) 16  d) 24
3. Converting a vector image into pixels for display is called:
   a) rendering  b) modeling  c) rasterization  d) compositing
4. How many neighbouring pixels does bicubic interpolation use?
   a) 1  b) 4  c) 9  d) 16
5. With the Laplacian, edges are located at:
   a) the maximum of R  b) zero crossings  c) pixels where R = 255  d) the mask corners
6. Otsu's method chooses the threshold that:
   a) lies at the lowest histogram bin  b) maximises the between-class variance
   c) equals the image mean  d) minimises the number of object pixels
7. The parameter you must choose for mean shift is:
   a) the number of clusters k  b) the linkage  c) the bandwidth  d) the number of eigenvectors
8. How many integral-image values are needed to sum an arbitrary rectangle?
   a) 2  b) 4  c) one per pixel  d) one per row
9. How many bins does SIFT's orientation histogram (step 3) have?
   a) 8  b) 16  c) 36  d) 128
10. A Conv2D layer with 16 filters of size 3 × 3 on an RGB input has how many parameters?
    a) 144  b) 432  c) 448  d) 160

<details><summary>Answers</summary>

1 **b** (Phase Alternating Line) · 2 **c** (8 Y + 4 Cb + 4 Cr per 4 × 2 block = 16 samples × 8 bits / 8 px) ·
3 **c** · 4 **d** (4 × 4) · 5 **b** · 6 **b** (Otsu does not look for the valley) · 7 **c** ·
8 **b** (D − B − C + A) · 9 **c** (10° each; the descriptor has 4 × 4 × 8 = 128 values) ·
10 **c** (3·3·3·16 weights + 16 biases = 432 + 16).
</details>

---

## Part 2: Open questions (10 × 8 = 80 pts)

### Q1 (L14 Video) ★

(a) What is chroma subsampling, and why does it work? Explain what 4:2:0 means. (4)

(b) Compare NTSC, PAL and SECAM: lines per frame, frames per second, channel width, colour model, how the
colour is transmitted, and one region each. (4)

<details><summary>Solution</summary>

**(a)** Chroma subsampling stores the colour-difference signals (Cb, Cr) at a **lower resolution than
luma (Y)**. It works because the eye resolves fine brightness detail much better than fine colour detail
(we see colour only in "fairly large blobs", L14 S11), so the loss is barely visible while the data
shrinks. In J:a:b notation (a block 4 pixels wide, 2 rows tall): 4:4:4 = no subsampling; 4:2:2 = chroma
halved horizontally; **4:2:0 = chroma halved horizontally and vertically** (one Cb and one Cr per 2 × 2
pixels), 12 bits per pixel instead of 24. Used by JPEG and MPEG (S21–25).

**(b)**

| | NTSC | PAL | SECAM |
|---|---|---|---|
| Lines / frame | 525 | 625 | 625 |
| Frames / s | 29.97 | 25 | 25 |
| Channel | 6 MHz | 8 MHz | 8 MHz |
| Colour model | YIQ | YUV | YUV |
| Colour sent | I and Q together on one subcarrier (3.58 MHz) | U and V together (4.43 MHz), **phase flipped every line** so hue errors cancel | **U and V on alternate lines**, one per line; the receiver remembers the last line |
| Region | North America, Japan | Western Europe, China, India | France, Eastern Europe |

All three: 4:3, interlaced (S26–30).
</details>

### Q2 (L15 Graphics) ★

(a) Define modeling and rendering. Give two differences between raster and vector images. (4)

(b) A foreground pixel F = (255, 200, 0) with α = 0.6 is composited over B = (0, 50, 100). Compute the
result. Then: a grey foreground 180 over a background 60 gives 105. What is α? (4)

<details><summary>Solution</summary>

**(a)** **Modeling**: a mathematical description of an object's **shape and appearance** stored in the
computer (e.g. a mug as 3D points + an interpolation rule + a reflection model). **Rendering**: computing
**shaded 2D images from those 3D models** (visibility with the z-buffer, lighting, ray tracing) (L15
S8–15). Raster = a grid of pixel values, blocky when enlarged, size grows with resolution (photos, PNG).
Vector = shape descriptions, **resolution independent**, must be **rasterized** to display (logos, SVG).

**(b)** `c = α·F + (1 − α)·B = 0.6·F + 0.4·B`:
R = 0.6·255 + 0.4·0 = **153**; G = 0.6·200 + 0.4·50 = 120 + 20 = **140**; B = 0 + 0.4·100 = **40** →
**(153, 140, 40)**.
α = (c − c_b)/(c_f − c_b) = (105 − 60)/(180 − 60) = 45/120 = **0.375**.
</details>

### Q3 (L16 Geometric processing) ★

(a) What is interpolation, and why does reverse mapping need it? Compare nearest neighbour, bilinear and
bicubic (neighbours, quality, speed). (4)

(b) For the 4 × 4 image A below: (i) mirror it horizontally; (ii) translate it right by 1 and down by 1
(fill with 0); (iii) minify it to 2 × 2 by 2 × 2 block averages; (iv) bilinear value at (x, y) = (0.5, 0.5). (4)

```
A = 10 20 30 40
    50 60 70 80
    15 25 35 45
    55 65 75 85
```

<details><summary>Solution</summary>

**(a)** Interpolation = estimating unknown values (at positions between pixels) from known pixel values.
Reverse mapping walks the destination pixels and computes where each comes from in the source; that
position is usually fractional (e.g. (0.5, 0.5) for a ×2 zoom, (13.66, 3.66) after a rotation), so its
value must be interpolated (L16 S6–10).

| | Neighbours | Quality | Speed |
|---|---|---|---|
| Nearest neighbour | 1 | blocky, jagged | fastest |
| Bilinear | 4 (2 × 2) | smooth, slightly blurred | medium |
| Bicubic | 16 (4 × 4) | smoother and sharper; can overshoot → clip | slowest |

**(b)** (i) Horizontal mirror `(x, y) → (W − 1 − x, y)` (reverse each row):
```
40 30 20 10
80 70 60 50
45 35 25 15
85 75 65 55
```
(ii) Translate by (1, 1):
```
 0  0  0  0
 0 10 20 30
 0 50 60 70
 0 15 25 35
```
(iii) Block averages: (10+20+50+60)/4 = **35**, (30+40+70+80)/4 = **55**, (15+25+55+65)/4 = **40**,
(35+45+75+85)/4 = **60** → **[[35, 55], [40, 60]]**.
(iv) NW 10, NE 20, SW 50, SE 60, dx = dy = 0.5: top = 15, bottom = 55, p = 15 + 0.5·40 = **35**.
</details>

### Q4 (L17 Segmentation I) ★

(a) What is image segmentation? Explain the difference between point, line and edge detection. (4)

(b) Apply the point mask `[−1 −1 −1; −1 8 −1; −1 −1 −1]` to the image below at (row 2, col 2) and at
(row 1, col 1). With T = 300, which is an isolated point? List the steps of background subtraction. (4)

```
20 20 20 20
20 20 20 20
20 20 100 20
20 20 20 20
```

<details><summary>Solution</summary>

**(a)** Segmentation = partitioning an image into regions that correspond to objects (the region of
interest), usually the first step of image analysis. **Discontinuity**-based detection finds abrupt
intensity changes: a **point** is a single pixel unlike all its neighbours (point mask, `|R| ≥ T`); a
**line** is a thin one-pixel structure in a direction (four line masks, the largest response gives the
direction); an **edge** is a boundary between regions of different intensity (gradient: Sobel/Prewitt
magnitude and direction, or Laplacian zero crossings) (L17 S7–18).

**(b)** (2, 2): R = 8·100 − 8·20 = 800 − 160 = **640**. (1, 1): its neighbours are seven 20s and the 100,
so R = 8·20 − (7·20 + 100) = 160 − 240 = **−80**. |640| ≥ 300 → **(2, 2) is a point**; |−80| < 300 → not.
Background subtraction (S41–42): (1) build a background model I₀ (offline average, previous frame or
moving average); (2) for each frame compute d = |I − I₀|; (3) foreground where d > T; (4) clean the mask
with erosion (morphology); (5) update the background and repeat.
</details>

### Q5 (L18 Segmentation II) ★

(a) What is thresholding? Explain the difference between global and adaptive thresholding, and between
agglomerative and divisive clustering. (4)

(b) (i) Run the iterative global threshold on the pixels 10, 20, 30, 40, 60, 150, 160, 170.
(ii) Build the single-linkage dendrogram of the 1-D points 2, 4, 9, 10, 20 (merges and heights). (4)

<details><summary>Solution</summary>

**(a)** Thresholding turns a grey image into a **binary** image: g = 1 if f ≥ T, else 0. **Global**: one T
for the whole image (works with even lighting and a bimodal histogram). **Adaptive**: a different T for
each region or each pixel (e.g. the Gaussian-weighted mean of the neighbourhood minus C), needed for
uneven lighting and shadows (L18 S9–19). **Agglomerative** = bottom-up: every point starts alone, the
closest two clusters merge each step until one cluster. **Divisive** = top-down: start with all points
in one cluster and split recursively (S41).

**(b)** (i) Mean = 640/8 = **80**. G1 (> 80) = {150, 160, 170}, m1 = 160; G2 = {10, 20, 30, 40, 60},
m2 = 32 → T = (160 + 32)/2 = **96**. Again: same groups → T = 96 → **converged at T = 96**.
(ii) Single linkage (minimum distance):

| Step | Merge | Height |
|---|---|---|
| 1 | 9 + 10 | 1 |
| 2 | 2 + 4 | 2 |
| 3 | {2, 4} + {9, 10} | 5 (4 to 9) |
| 4 | {2, 4, 9, 10} + 20 | 10 (10 to 20) |

```
 10 |      ┌──────┴──────┐
    |      │             │
  5 |  ┌───┴───┐         │
  2 | ┌┴┐      │         │
  1 | │ │    ┌─┴┐        │
    | 2 4    9  10       20
```
Cut below 10 → 2 clusters {2, 4, 9, 10} and {20}.
</details>

### Q6 (L19 Segmentation III and detection) ★

(a) Explain spectral clustering and mean shift, and compare them with k-means (k needed? cluster shape?).
(4)

(b) Run k-means with k = 2 on 1, 3, 4, 10, 11, 15, starting from centres 1 and 4. Show two iterations and
state whether it has converged. (4)

<details><summary>Solution</summary>

**(a)** **Spectral clustering** builds a similarity graph (S = exp(−‖xᵢ − xⱼ‖²/2σ²)), forms the Laplacian
**L = D − S**, takes the eigenvectors of the k smallest eigenvalues and runs k-means on their rows; it
finds non-convex clusters (two rings). **Mean shift** moves a window of radius h (bandwidth) to the mean
of the points inside until it stops at a density peak (mode); points ending at the same mode form a
cluster (L19 S3–14).

| | k-means | Mean shift | Spectral |
|---|---|---|---|
| Choose | k | bandwidth h | k (and σ) |
| Shapes | round / convex | any | any (non-convex) |
| Cost | fast | slow, poor in high dimensions | eigenvectors, slow for big n |

**(b)** Iteration 1 (centres 1, 4): 1 → c₁; 3 → c₂ (|3 − 4| = 1 < 2); 4, 10, 11, 15 → c₂.
Clusters {1} and {3, 4, 10, 11, 15} → new centres **1** and 43/5 = **8.6**.
Iteration 2 (1, 8.6): the midpoint is 4.8, so 1, 3, 4 → c₁ and 10, 11, 15 → c₂.
New centres (1 + 3 + 4)/3 = **2.67** and (10 + 11 + 15)/3 = **12**.
Iteration 3 would give the same assignment (midpoint 7.33), so it has **converged** after iteration 2's
update: {1, 3, 4} and {10, 11, 15}.
</details>

### Q7 (L20 Face detection) ★

(a) What is a Haar feature, and what is a cascade classifier? Why is the cascade fast? (4)

(b) (i) Compute the integral image of I = [[2, 1, 3], [4, 0, 2], [1, 5, 1]] and use four of its values to
sum the bottom-right 2 × 2 block. (ii) A detector gives TP = 35, FP = 5, FN = 15, TN = 45. Compute
accuracy, precision and recall. (4)

<details><summary>Solution</summary>

**(a)** A **Haar feature** is a pattern of adjacent white and black rectangles (edge, line, centre-
surround); its value is **Σ(white pixels) − Σ(black pixels)**, e.g. the eye region is darker than the
cheeks. A **cascade** is a chain of increasingly complex classifiers (stages): each window must pass
every stage; it is **rejected at the first stage it fails**. Most windows are not faces and are thrown
out by the first cheap stages, so only a few windows reach the expensive ones (L20 S5, 38–40).

**(b)** (i)
```
I = 2 1 3        II = 2  3  6
    4 0 2              6  7 12
    1 5 1              7 13 19
```
Block rows 1–2, cols 1–2 (0, 2, 5, 1): D − B − C + A = II(2,2) − II(0,2) − II(2,0) + II(0,0) =
19 − 6 − 7 + 2 = **8** ✓ (0 + 2 + 5 + 1).
(ii) Accuracy = (35 + 45)/100 = **0.80**; precision = 35/(35 + 5) = **0.875**; recall (TPR) = 35/(35 + 15) =
**0.70**. (FPR = 5/50 = 0.10; F1 = 0.778.)
</details>

### Q8 (L21 Feature matching) ★

(a) What are the limitations of template matching? (4)

(b) List the four steps of SIFT with their key numbers. A keypoint's nearest and second-nearest
descriptor distances are (60, 200); another's are (90, 100). Which matches does the 0.8 ratio test
keep? (4)

<details><summary>Solution</summary>

**(a)** Template matching slides a fixed template over the image and scores every position (result map
(W − w + 1) × (H − h + 1)). Limitations (L21 S6): **not scale invariant** (the object must be the same size),
**not rotation invariant**, needs a **well-formed template** of the exact object; also sensitive to
lighting (non-normalised scores pick bright areas), occlusion, deformation and viewpoint, and it is slow
(every position, every size, every angle).

**(b)** (1) **Scale-space extrema** of the Difference of Gaussians (≈ LoG) across octaves, compared with
**26 neighbours**; (2) **keypoint localisation**: drop low contrast (**< 0.03**) and edge responses;
(3) **orientation**: **36-bin** gradient histogram, extra keypoint for peaks ≥ **80%**; (4) **descriptor**:
16 × 16 window → **4 × 4 cells × 8 bins = 128** values, unit length (S56–62).
Ratio test: 60/200 = 0.30 < 0.8 → **keep**; 90/100 = 0.90 → **reject** (ambiguous).
</details>

### Q9 (L22–L23 Deep learning, CNNs) ★

(a) What is a CNN? Define convolution, stride and padding. (4)

(b) (i) Convolve the 4 × 4 image with the 3 × 3 kernel (no padding, stride 1). (ii) Give the output size
formula and the output size for a 7 × 7 input, 3 × 3 kernel, P = 1, S = 2. (iii) Softmax of the logits
(1, 2, 3). (4)

```
image = 1 0 2 1        kernel = 0  1  0
        3 1 0 2                 1 −4  1
        0 2 1 3                 0  1  0
        1 1 0 1
```

<details><summary>Solution</summary>

**(a)** A **CNN** is a neural network for images: convolution + pooling layers extract features, then
fully connected layers and softmax classify (L23 S3). **Convolution**: a small kernel (filter) of
learned weights slides over the input; at each position multiply element by element and sum → one value
of the feature map. **Stride**: how many pixels the kernel moves each step (stride 2 roughly halves the
output). **Padding**: adding a border of zeros so the output does not shrink (P = 1 keeps a 3 × 3
convolution "same" size) (L22 S79–81).

**(b)** (i) Each output = 1·(up + left + right + down) − 4·centre.
Top-left (centre 1): 0 + 3 + 0 + 2 − 4 = **1**; top-right (centre 0): 2 + 1 + 2 + 1 − 0 = **6**;
bottom-left (centre 2): 1 + 0 + 1 + 1 − 8 = **−5**; bottom-right (centre 1): 0 + 2 + 3 + 0 − 4 = **1** →
**[[1, 6], [−5, 1]]** (2 × 2).
(ii) `out = ⌊(N − K + 2P)/S⌋ + 1 = ⌊(7 − 3 + 2)/2⌋ + 1 = 3 + 1 = **4** → 4 × 4`.
(iii) e¹ = 2.718, e² = 7.389, e³ = 20.086, sum 30.193 → **(0.090, 0.245, 0.665)**; they sum to 1 and the
largest logit gets the largest probability.
</details>

### Q10 (L24 CNN layers and fine-tuning) ★

(a) What is pooling? Explain max, average, global average and adaptive pooling, and what fine-tuning
is. (4)

(b) Apply 2 × 2 max pooling and 2 × 2 average pooling (stride 2), and global average pooling, to (4)

```
2 8 1 0
4 6 3 5
7 1 9 2
0 3 4 6
```

<details><summary>Solution</summary>

**(a)** Pooling shrinks a feature map with a fixed (unlearned) window operation: fewer computations,
small-shift tolerance, no parameters. **Max**: keep the largest value of each window (strong features).
**Average**: keep the mean (smoother). **Global average**: one mean per whole channel, used before the
classifier instead of Flatten + big dense layers. **Adaptive**: you choose the output size and the window
and stride are computed from the input size, so any input size works (L24 S35–41).
**Fine-tuning**: take a CNN pre-trained on ImageNet, freeze the early layers, add new layers for the new
classes, and train them (plus the last few layers) with a small learning rate; good for small data sets
(S56–60).

**(b)** Max: max(2, 8, 4, 6) = 8, max(1, 0, 3, 5) = 5, max(7, 1, 0, 3) = 7, max(9, 2, 4, 6) = 9 →
**[[8, 5], [7, 9]]**. Average: 20/4 = 5, 9/4 = 2.25, 11/4 = 2.75, 21/4 = 5.25 → **[[5, 2.25], [2.75, 5.25]]**.
Global average: 61/16 = **3.8125**.
</details>

---

## Self-check

Score the MCQs (2 each) and give yourself 0–4 on every (a) and (b). 70+ needs at most 30 lost: the
definitions (40 pts) are the cheapest marks, so make sure every (a) above could be written from memory.
