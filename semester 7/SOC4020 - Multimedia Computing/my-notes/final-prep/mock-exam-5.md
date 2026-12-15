# Multimedia Computing: mock final exam 5 (L14–L24)

60 minutes, closed book, 100 pts (10 MCQ × 2 + 10 open × 8); the "exam-day realistic" one: each open question is the most likely question for its lecture from the classmate's guide, with fresh numbers, so do it last, timed, then mark it with the solutions (all numbers checked in Python).

---

## Part 1: Multiple choice (10 × 2 = 20 pts)

1. Which scheme halves the chroma **horizontally only**?
   a) 4:4:4  b) 4:2:0  c) 4:2:2  d) 4:1:1
2. In `c = α·c_f + (1 − α)·c_b`, what does α = 0 give?
   a) the background only  b) the foreground only  c) half of each  d) a black pixel
3. How many neighbouring pixels does **bilinear** interpolation use?
   a) 1  b) 2  c) 9  d) 4
4. The background model `I₀(x, t) = I(x, t − 1)` is called:
   a) offline averaging  b) the previous frame  c) a moving average  d) a mixture of Gaussians
5. In the iterative global threshold method, the next T is:
   a) the image median  b) (m₁ + m₂)/2  c) the histogram peak  d) m₁ − m₂
6. K-means minimises:
   a) the between-class variance  b) the number of clusters  c) the within-cluster squared distances
   d) the bandwidth
7. In Viola–Jones, which part throws out most non-face windows early?
   a) the cascade  b) the integral image  c) the ROC curve  d) the softmax
8. In SIFT step 1, each candidate pixel is compared with how many neighbours?
   a) 8  b) 9  c) 18  d) 26
9. Conv2D with 32 filters of 3 × 3, P = 1, S = 1 on a 64 × 64 × 16 input gives:
   a) 64 × 64 × 16  b) 62 × 62 × 32  c) 64 × 64 × 32  d) 32 × 32 × 32
10. Global average pooling of a 7 × 7 × 512 feature map gives:
    a) a 7 × 7 map  b) 49 values  c) a 3 × 3 × 512 map  d) 512 values

<details><summary>Answers</summary>

1 **c** (4:2:0 halves both ways; 4:1:1 quarters horizontally) ·
2 **a** (0·c_f + 1·c_b) ·
3 **d** (2 × 2; nearest = 1, bicubic = 16) ·
4 **b** (offline = mean of many frames; moving average = weighted recent frames) ·
5 **b** (mean of the two class means; repeat until T stops changing) ·
6 **c** (SSE = Σ‖x − μ‖²; Otsu is the one that maximises between-class variance) ·
7 **a** (rejects at the first failed stage; the integral image only makes features fast) ·
8 **d** (8 in its own DoG level + 9 above + 9 below) ·
9 **c** ((64 − 3 + 2)/1 + 1 = 64; depth = number of filters = 32) ·
10 **d** (one mean per channel).
</details>

---

## Part 2: Open questions (10 × 8 = 80 pts)

### Q1 (L14 Video) ★

(a) Explain how PAL and SECAM transmit colour. What does "Phase Alternating Line" mean and what does it fix?
Give two numbers where PAL and SECAM agree and NTSC differs. (4)

(b) Digital NTSC video is 720 × 480 at 29.97 fps, 8 bits per sample. (i) Count the Y, Cb and Cr samples in a
4 × 2 pixel block for 4:2:2 and 4:1:1, and give the bits per pixel. (ii) Compute the raw data rate for
4:4:4, 4:2:2 and 4:1:1. (iii) What percentage of the data do 4:2:2 and 4:1:1 save compared with 4:4:4? (4)

<details><summary>Solution</summary>

**(a)** Both use **YUV** on an 8 MHz channel. **PAL** sends U and V together on one subcarrier (≈ 4.43 MHz),
and the sign (phase) of the V component is **inverted on every other line**: a phase error that shifts the
hue one way on one line shifts it the other way on the next, so averaging two lines (comb filter)
**cancels hue errors** (NTSC's weakness). **SECAM** sends **U and V on alternate lines**, only one per
line; the receiver **remembers** the previous line to rebuild the colour ("mémoire"), so U and V never
interfere. Agree, NTSC differs: **625 lines vs 525**, **25 fps vs 29.97**, (8 MHz vs 6 MHz) (L14 S26–30).

**(b)** (i) A 4 × 2 block has 8 pixels.
- 4:2:2: 8 Y + 4 Cb + 4 Cr = 16 samples × 8 bits / 8 px = **16 bpp**
- 4:1:1: 8 Y + 2 Cb + 2 Cr = 12 samples × 8 bits / 8 px = **12 bpp** (4:4:4 = 24 bpp)

(ii) Pixels = 720 × 480 = 345,600. Rate = pixels × bpp × 29.97:
- 4:4:4: 345,600 × 24 × 29.97 = **248.6 Mbit/s**
- 4:2:2: 345,600 × 16 × 29.97 = **165.7 Mbit/s**
- 4:1:1: 345,600 × 12 × 29.97 = **124.3 Mbit/s**

(iii) 4:2:2 saves 1 − 16/24 = **33.3%**; 4:1:1 saves 1 − 12/24 = **50%**, with almost no visible loss
because the eye sees fine detail in brightness, not in colour.
</details>

### Q2 (L15 Graphics) ★

(a) Define modeling and rendering. What does α mean in alpha compositing, and what do α = 0 and α = 1
give? (4)

(b) (i) A foreground pixel F = (60, 180, 240) with α = 0.7 is composited **over** a background
B = (220, 40, 100). Compute the result. (ii) A grey foreground of 30 over a background of 190 gives 126.
What was α? (4)

<details><summary>Solution</summary>

**(a)** **Modeling**: the mathematical description of an object's **shape and appearance** stored in the
computer (vertices, surfaces, a reflection model). **Rendering**: computing **shaded 2D images from 3D
models** (visibility with the z-buffer, lighting, ray tracing) (L15 S8–15). **α** = the fraction of the
pixel **covered** by the foreground (its opacity). `c = α·c_f + (1 − α)·c_b`: α = 1 → foreground only
(opaque), α = 0 → background only (fully transparent); in between, a weighted mix (S45–46).

**(b)** (i) `c = 0.7·F + 0.3·B`, per channel:
- R: 0.7·60 + 0.3·220 = 42 + 66 = **108**
- G: 0.7·180 + 0.3·40 = 126 + 12 = **138**
- B: 0.7·240 + 0.3·100 = 168 + 30 = **198**

Result **(108, 138, 198)**, closer to the foreground because α > 0.5.
(ii) 126 = α·30 + (1 − α)·190 → 126 − 190 = α(30 − 190) → −64 = −160α → **α = 0.4**.
</details>

### Q3 (L16 Geometric processing) ★

(a) What is interpolation? Explain forward and reverse mapping and why reverse mapping needs
interpolation. (4)

(b) For the 3 × 3 image below: (i) bilinear value at (x, y) = (1.4, 0.6), showing top, bottom and the result;
(ii) the nearest-neighbour value at the same point; (iii) the image is zoomed ×2 by reverse mapping
(`x_s = x_d/2`, `y_s = y_d/2`). Which source position does destination (3, 1) read, and what is its
bilinear value? (4)

```
      x=0  x=1  x=2
y=0    40   80  120
y=1   100   20   60
y=2    70  150   90
```

<details><summary>Solution</summary>

**(a)** **Interpolation** = estimating a value between known pixels from the pixels around it (nearest
neighbour, bilinear, bicubic). **Forward mapping** takes each **source** pixel and computes where it goes:
enlarging leaves **holes**, shrinking makes **overlaps**. **Reverse mapping** takes each **destination**
pixel and computes where it comes from in the source: every destination pixel gets a value, but the source
position is usually **fractional** (e.g. (1.5, 0.5) for a ×2 zoom), so its value must be interpolated
(L16 S6–10).

**(b)** (i) x₀ = 1, y₀ = 0, dx = 0.4, dy = 0.6. NW = I(0,1) = 80, NE = I(0,2) = 120, SW = I(1,1) = 20,
SE = I(1,2) = 60.
top = 80 + 0.4·(120 − 80) = 80 + 16 = **96**
bottom = 20 + 0.4·(60 − 20) = 20 + 16 = **36**
p = 96 + 0.6·(36 − 96) = 96 − 36 = **60**
(Check with weights: 0.24·80 + 0.16·120 + 0.36·20 + 0.24·60 = 19.2 + 19.2 + 7.2 + 14.4 = 60 ✓.)
(ii) round(1.4) = 1, round(0.6) = 1 → pixel (x = 1, y = 1) = **20**. Very different from 60: NN copies one
pixel, bilinear blends four.
(iii) Source = (3/2, 1/2) = **(1.5, 0.5)**: same four pixels, dx = dy = 0.5 → top = 80 + 0.5·40 = 100,
bottom = 20 + 0.5·40 = 40, p = 100 + 0.5·(40 − 100) = **70** (= the mean of the four).
</details>

### Q4 (L17 Segmentation I) ★

(a) Explain point detection (the mask, why its weights sum to 0, the decision rule) and list the steps of
background subtraction with the three ways to build the background. (4)

(b) (i) Apply the point mask `[−1 −1 −1; −1 8 −1; −1 −1 −1]` at (row 1, col 2), (row 1, col 1) and
(row 2, col 1) of the image below. With T = 600, which are isolated points? (ii) The background of a
1 × 6 strip is I₀ = [50, 52, 51, 49, 50, 120] and the new frame is I = [51, 90, 95, 50, 48, 121]. With
T = 25, compute d and the foreground mask. (4)

```
40  40  45  40
40  45 200  40
40  40  40  45
45  40  40  40
```

<details><summary>Solution</summary>

**(a)** Point mask `[−1 −1 −1; −1 8 −1; −1 −1 −1]`, response `R = Σ wᵢzᵢ = 8·centre − Σ neighbours`. The
weights **sum to 0**, so a flat region gives R = 0; only a pixel very different from all its neighbours
gives a large |R|. Rule: **point if |R| ≥ T** (L17 S7, 12).
Background subtraction (S41–42): (1) build a background model I₀; (2) for each frame compute
**d = |I − I₀|**; (3) foreground where **d > T**; (4) clean the mask with erosion (morphology); (5) update
the background. Models: **offline average** of many frames, **previous frame** (I₀ = I(t − 1)),
**moving (weighted) average** of recent frames.

**(b)** (i) `R = 8·centre − (sum of the 8 neighbours)`:
- (1, 2), centre 200: neighbours 40 + 45 + 40 + 45 + 40 + 40 + 40 + 45 = 335 → 1600 − 335 = **1265**
- (1, 1), centre 45: neighbours 40 + 40 + 45 + 40 + 200 + 40 + 40 + 40 = 485 → 360 − 485 = **−125**
- (2, 1), centre 40: neighbours 40 + 45 + 200 + 40 + 40 + 45 + 40 + 40 = 490 → 320 − 490 = **−170**

|1265| ≥ 600 → **(1, 2) is a point**; |−125| and |−170| < 600 → not points (they are only next to it).
(ii) d = |I − I₀| = **[1, 38, 44, 1, 2, 1]** → d > 25 → mask **[0, 1, 1, 0, 0, 0]**: pixels 1 and 2 are
foreground (a moving object); the small differences elsewhere are noise.
</details>

### Q5 (L18 Segmentation II) ★

(a) What is thresholding, and what is a binary image? Describe the iterative global method. When does a
global threshold fail, and what is used instead? What is a dendrogram? (4)

(b) Run the iterative global threshold on the 4 × 4 image (start from the mean, stop when T no longer
changes). Show every iteration and write the binary image (1 = brighter than T). (4)

```
 12   18   25  155
 20  160   80   28
 15  170   30  145
 10   22  165   40
```

<details><summary>Solution</summary>

**(a)** **Thresholding** turns a grey image into a **binary** image (only 0 and 1): `g = 1 if f > T, else
0`. **Iterative method** (S21–23): (1) T₀ = the mean grey level; (2) split pixels into G1 (> T) and
G2 (≤ T); (3) compute the means m₁, m₂; (4) **T = (m₁ + m₂)/2**; (5) repeat until T changes by less than a
small ΔT. A global T **fails under uneven lighting or shadows** (the histogram is not bimodal);
**adaptive thresholding** uses a different T per region or pixel (block mean − C). A **dendrogram** is the
tree drawn by hierarchical clustering: leaves = points, each join drawn at the merge distance; cutting it
horizontally gives the clusters (S46–48).

**(b)** Sum = 1095, **T₀ = 1095/16 = 68.44**.

| Iter | T | G1 (> T) | m₁ | G2 (≤ T) | m₂ | new T |
|---|---|---|---|---|---|---|
| 1 | 68.44 | 80, 145, 155, 160, 165, 170 | 875/6 = 145.83 | the ten values 10…40 | 220/10 = 22.00 | (145.83 + 22)/2 = **83.92** |
| 2 | 83.92 | 145, 155, 160, 165, 170 | 795/5 = 159.00 | ten values + 80 | 300/11 = 27.27 | (159 + 27.27)/2 = **93.14** |
| 3 | 93.14 | same groups | 159.00 | same | 27.27 | **93.14** → stop |

The 80 moved from G1 to G2 in iteration 2; after that nothing changes, so **T = 93.14**.
```
0 0 0 1
0 1 0 0
0 1 0 1
0 0 1 0
```
</details>

### Q6 (L19 Segmentation III and detection) ★

(a) Describe the k-means algorithm and what it minimises. Give two weaknesses. What is a contour, and how
is an object's centroid found from it? (4)

(b) Run k-means with k = 2 on A(1, 1), B(2, 2), C(4, 3), D(8, 7), E(9, 9), F(7, 9), starting from centres
c₁ = A and c₂ = C. Show two iterations (squared distances, assignments, new centres) and say whether it has
converged. (4)

<details><summary>Solution</summary>

**(a)** **k-means**: choose k → pick k starting centres → **assign** every point to the nearest centre →
**update** each centre to the mean of its points → repeat until the assignments stop changing. It
minimises the **within-cluster sum of squared distances** `Σᵢ Σ_{x∈Sᵢ} ‖x − μᵢ‖²`. Weaknesses: you must
choose **k**; the result depends on the **start** (local minimum); only **round/convex** clusters;
sensitive to outliers (L17 S48–53). A **contour** is the closed boundary curve of a connected object in a
binary image (`cv2.findContours`); centroid **cx = m10/m00, cy = m01/m00** from the moments (L19 S27–31).

**(b)** Iteration 1, centres c₁ = (1, 1), c₂ = (4, 3). Squared distances (to c₁, to c₂):
A (0, 13) → 1; B (2, 5) → 1; C (13, 0) → 2; D (85, 32) → 2; E (128, 61) → 2; F (100, 45) → 2.
Clusters {A, B} and {C, D, E, F}. New centres: c₁ = ((1 + 2)/2, (1 + 2)/2) = **(1.5, 1.5)**;
c₂ = ((4 + 8 + 9 + 7)/4, (3 + 7 + 9 + 9)/4) = **(7, 7)**.

Iteration 2, centres (1.5, 1.5), (7, 7):
A (0.5, 72) → 1; B (0.5, 50) → 1; **C (8.5, 25) → 1** (C switches); D (72.5, 1) → 2; E (112.5, 8) → 2;
F (86.5, 4) → 2.
Clusters {A, B, C} and {D, E, F}. New centres: c₁ = (7/3, 6/3) = **(2.33, 2)**; c₂ = (24/3, 25/3) =
**(8, 8.33)**.

Iteration 3 with these centres gives the same assignment (C: 3.78 vs 44.44), so it has **converged**:
{A, B, C} and {D, E, F} (SSE = 11.33).
</details>

### Q7 (L20 Face detection) ★

(a) What is a Haar feature (name the types)? What is the integral image, and why does it make Viola–Jones
fast? (4)

(b) (i) Compute the integral image of I and use **four** of its values to find the sum of rows 1–3,
columns 1–2. (ii) A detector gives TP = 42, FP = 8, FN = 6, TN = 144. Compute accuracy, precision and
recall. (4)

```
I = 1  4  2  3
    5  2  0  6
    3  1  7  2
    2  6  4  1
```

<details><summary>Solution</summary>

**(a)** A **Haar feature** is a pattern of adjacent white and black rectangles: **edge** (2 rectangles),
**line** (3), **centre-surround / four-rectangle** (4). Its value is **Σ(white pixels) − Σ(black pixels)**,
e.g. the eye band is darker than the cheeks below it. The **integral image** II(y, x) = sum of all pixels
above and to the left, inclusive; built in one pass. Then **any rectangle sum takes 4 look-ups and 3
operations, whatever its size** (D − B − C + A), so thousands of features per window are cheap; with
AdaBoost picking the best features and the cascade rejecting most windows early, detection runs in real
time (L20 S38–47).

**(b)** (i) Running sums along rows, then down columns:
```
II =  1   5   7  10
      6  12  14  23
      9  16  25  36
     11  24  37  49
```
Check II(2, 2) = I(2, 2) + II(1, 2) + II(2, 1) − II(1, 1) = 7 + 14 + 16 − 12 = 25 ✓.
Rows 1–3, cols 1–2: D = II(3, 2) = 37, B = II(0, 2) = 7, C = II(3, 0) = 11, A = II(0, 0) = 1 →
37 − 7 − 11 + 1 = **20** ✓ (direct: 2 + 0 + 1 + 7 + 6 + 4 = 20).
(ii) Total = 200. Accuracy = (42 + 144)/200 = **0.93**; precision = 42/(42 + 8) = **0.84**;
recall = 42/(42 + 6) = **0.875**. (FPR = 8/152 = 0.053, F1 = 0.857.)
</details>

### Q8 (L21 Feature matching) ★

(a) What are the limitations of template matching? (4)

(b) List the four steps of SIFT with their key numbers, and explain where the 128 comes from. Four keypoints
have (nearest, second-nearest) descriptor distances (50, 180), (130, 145), (84, 100) and (72, 96). Which
matches does the ratio test (0.8) keep? (4)

<details><summary>Solution</summary>

**(a)** Template matching slides a fixed template over the image and scores every position (map size
(W − w + 1) × (H − h + 1)). Limitations (L21 S6): **not scale invariant** (the object must be the same size
as the template), **not rotation invariant**, needs a **well-formed template** of exactly that object;
non-normalised scores change with **brightness** (bright areas win `TM_CCORR`); fails with **occlusion**,
deformation and viewpoint change; **slow** (every position, and again for every size and angle).

**(b)** (S56–62)
- (1) **Scale-space extrema**: Difference of Gaussians (≈ LoG) over octaves; a candidate must beat its
   **26 neighbours** (8 + 9 + 9).
- (2) **Keypoint localisation**: refine the position, drop **low-contrast** points (< **0.03**) and edge
   responses.
- (3) **Orientation**: **36-bin** gradient histogram (10° each); the peak is the orientation, extra keypoint
   for any peak ≥ **80%**.
- (4) **Descriptor**: 16 × 16 window → **4 × 4 cells × 8 orientation bins = 128** values, normalised to unit
   length.

Ratio test d₁/d₂ < 0.8: 50/180 = 0.28 → **keep**; 130/145 = 0.90 → reject; 84/100 = 0.84 → reject;
72/96 = 0.75 → **keep**. Two matches survive; the rejected ones are ambiguous (two candidates almost
equally close).
</details>

### Q9 (L22–L23 Deep learning, CNNs) ★

(a) What is a CNN? Define convolution, stride, padding and softmax. (4)

(b) (i) Convolve the 4 × 4 image with the 3 × 3 kernel (no padding, stride 1). (ii) Give the output-size
formula and the output size for a 28 × 28 input, 5 × 5 kernel, P = 2, S = 2, and for 224 × 224, 7 × 7,
P = 3, S = 2. (iii) Compute softmax of the logits (0.5, 2.5, 1.0). (4)

```
image = 3 1 0 2        kernel = 1  0  −1
        1 4 2 1                 2  0  −2
        0 2 5 1                 1  0  −1
        2 1 1 3
```

<details><summary>Solution</summary>

**(a)** A **CNN** is a neural network for images: convolution (+ ReLU) and pooling layers extract features,
then fully connected layers and softmax classify (L23 S3). **Convolution**: a small kernel of learned
weights slides over the input; at each position multiply element by element and add → one value of the
feature map. **Stride**: how many pixels the kernel moves per step (2 roughly halves the output).
**Padding**: zeros added round the border so the output does not shrink (P = 1 keeps a 3 × 3 conv "same").
**Softmax**: `pᵢ = e^{zᵢ}/Σⱼ e^{zⱼ}` turns the output scores into probabilities in (0, 1) that sum to 1
(L22 S47–49, S79–81).

**(b)** (i) The kernel = (left column, weights 1 2 1) − (right column, weights 1 2 1). Output 4 − 3 + 1 = 2.
- top-left [3 1 0; 1 4 2; 0 2 5]: (3 + 2 + 0) − (0 + 4 + 5) = 5 − 9 = **−4**
- top-right [1 0 2; 4 2 1; 2 5 1]: (1 + 8 + 2) − (2 + 2 + 1) = 11 − 5 = **6**
- bottom-left [1 4 2; 0 2 5; 2 1 1]: (1 + 0 + 2) − (2 + 10 + 1) = 3 − 13 = **−10**
- bottom-right [4 2 1; 2 5 1; 1 1 3]: (4 + 4 + 1) − (1 + 2 + 3) = 9 − 6 = **3**

→ **[[−4, 6], [−10, 3]]** (2 × 2), a vertical-edge (Sobel-x-like) response.
(ii) `out = ⌊(N − K + 2P)/S⌋ + 1`. 28: ⌊(28 − 5 + 4)/2⌋ + 1 = ⌊13.5⌋ + 1 = **14 → 14 × 14**.
224: ⌊(224 − 7 + 6)/2⌋ + 1 = ⌊111.5⌋ + 1 = **112 → 112 × 112**.
(iii) e^0.5 = 1.649, e^2.5 = 12.182, e^1.0 = 2.718; sum = 16.549 → **(0.100, 0.736, 0.164)**; sums to 1,
the largest logit (2.5) gets the largest probability.
</details>

### Q10 (L24 CNN layers and fine-tuning) ★

(a) What is pooling? Explain max, average, global average and adaptive pooling, and what fine-tuning is
(its steps). (4)

(b) (i) Apply 2 × 2 max pooling and 2 × 2 average pooling (stride 2), and global average pooling, to the
map below. (ii) Adaptive average pooling with output 2 × 2 on this map: which window and stride? And on an
8 × 8 map? (4)

```
6 2 1 5
3 9 4 0
1 4 8 2
7 0 3 3
```

<details><summary>Solution</summary>

**(a)** **Pooling** shrinks a feature map with a fixed window operation: fewer computations, tolerance to
small shifts, **no parameters**. **Max**: largest value per window (keeps the strongest features).
**Average**: mean per window (smoother). **Global average (GAP)**: one mean per whole channel
(H × W × C → C), used before the classifier instead of Flatten + big Dense layers. **Adaptive**: you set
the **output size** and the window and stride are computed from the input size, so any input size works
(L24 S35–41). **Fine-tuning**: (1) take a CNN pre-trained on ImageNet (VGG, ResNet); (2) **freeze** the
early layers (generic edges, textures); (3) **add a new head** for the new classes; (4) train the head and
the last few layers with a **small learning rate**. Good for small data sets and similar tasks (S56–60).

**(b)** (i) Windows: top-left 6 2 / 3 9, top-right 1 5 / 4 0, bottom-left 1 4 / 7 0, bottom-right 8 2 / 3 3.
Max: **[[9, 5], [7, 8]]**. Average: 20/4 = 5, 10/4 = 2.5, 12/4 = 3, 16/4 = 4 → **[[5, 2.5], [3, 4]]**.
Global average: 58/16 = **3.625**.
(ii) N = 4, M = 2 → cells 0–1 and 2–3: **window 2, stride 2**, the same result as the average pooling in
(i). N = 8, M = 2 → 0–3 and 4–7: **window 4, stride 4**. (Output 1 × 1 = GAP.)
</details>

---

## Self-check

Score the MCQs (2 each) and give yourself 0–4 on every (a) and (b). This is the closest to the real paper:
if you are under 70, redo the (b) parts you lost (they are the same recipes every time) before 17:00.
