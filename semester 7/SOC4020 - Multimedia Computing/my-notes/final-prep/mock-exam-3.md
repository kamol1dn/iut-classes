# Multimedia Computing: mock final exam 3 (L14–L24)

Same shape as the real exam and [mock 1](00-mock-exam.md), a little harder (more steps per calculation): 60 minutes, closed book, **100 pts = 10 MCQ × 2 + 10 open questions × 8** (each (a) 4-pt definition + (b) 4-pt practical); write every (a) in 2–3 sentences, show every step of every (b), then open the solutions (all numbers checked in Python, none repeated from mocks 1–2 or the problem sets).

---

## Part 1: Multiple choice (10 × 2 = 20 pts)

1. At 8 bits per sample, 4:1:1 and 4:2:0 video need how many bits per pixel?
   a) 16 and 12  b) 12 and 12  c) 16 and 16  d) 12 and 8
2. In the rendering pipeline, the z-buffer solves:
   a) hidden-surface visibility  b) edge anti-aliasing  c) colour quantisation  d) texture compression
3. Which interpolation kernel is never negative, so its output never needs clipping?
   a) cubic convolution, a = −0.5  b) cubic convolution, a = −0.75  c) the cubic B-spline kernel
   d) the ideal sinc kernel
4. With a moving-average background model, a person who stands still for a long time:
   a) is detected more strongly  b) fades into the background  c) turns into a shadow
   d) triggers a shot cut
5. Otsu's between-class variance σ_b² equals:
   a) ω₀μ₀² + ω₁μ₁²  b) (ω₀ + ω₁)(μ₁ − μ₀)  c) ω₀ω₁(μ₁ + μ₀)²  d) ω₀ω₁(μ₁ − μ₀)²
6. In spectral clustering, k-means is finally run on the rows of:
   a) the similarity matrix S  b) the degree matrix D
   c) the eigenvectors of the k smallest eigenvalues of L  d) the eigenvectors of the k largest eigenvalues of S
7. A cascade has 10 stages, each with detection rate 0.98 and false-positive rate 0.3. The overall
   (D, F) is about:
   a) (0.817, 5.9 × 10⁻⁶)  b) (0.980, 3.0 × 10⁻¹)  c) (0.817, 3.0 × 10⁻³)  d) (0.098, 5.9 × 10⁻⁶)
8. In SIFT step 1, a DoG pixel is a candidate keypoint if it is larger or smaller than how many
   neighbours?
   a) 8  b) 9  c) 18  d) 26
9. A depthwise separable 3 × 3 convolution from 32 to 64 channels has how many weights (no biases)?
   a) 18 432  b) 2 336  c) 2 048  d) 288
10. `nn.AdaptiveAvgPool2d((1, 1))` applied to a 7 × 7 × 512 feature map gives:
    a) 1 × 1 × 1  b) 7 × 7 × 1  c) 1 × 1 × 512  d) 7 × 7 × 512

<details><summary>Answers</summary>

1 **b** (both keep 2 Cb + 2 Cr per 4 × 2 block: 12 samples × 8 bits / 8 px = 12; 4:1:1 quarters chroma horizontally, 4:2:0 halves it both ways) ·
2 **a** (Catmull's z-buffer keeps the nearest depth per pixel: visibility by brute force, L15 S14, 25) ·
3 **c** (B-spline ≥ 0, a weighted average that cannot overshoot; cubic convolution and sinc have negative lobes) ·
4 **b** (the average slowly takes in the still person, so they vanish from the mask and leave a ghost when they leave) ·
5 **d** (the ω₀ω₁(μ₁ − μ₀)² form of ω₀(μ₀ − μt)² + ω₁(μ₁ − μt)²) ·
6 **c** (eigenvectors of L = D − S for the k smallest eigenvalues, one row per point) ·
7 **a** (rates multiply: 0.98¹⁰ = 0.817, 0.3¹⁰ = 5.9 × 10⁻⁶) ·
8 **d** (8 in its own image + 9 above + 9 below) ·
9 **b** (depthwise 3·3·32 = 288 + pointwise 32·64 = 2 048; a standard conv would be 18 432) ·
10 **c** (one average per channel = global average pooling; the depth stays 512).
</details>

---

## Part 2: Open questions (10 × 8 = 80 pts)

### Q1 (L14 Video) ★

(a) Compare component video, S-video and composite video (wires, quality). Which artefacts does composite
video suffer from, and why? Why can chroma get less bandwidth than luma? (4)

(b) (i) For the RGB pixel (200, 100, 50), compute the luma Y = 0.299R + 0.587G + 0.114B and the two
colour differences B − Y and R − Y. (ii) A 1920 × 1080 progressive stream at 25 fps uses **10 bits per
sample**. Give the bits per pixel and raw bit rate for 4:2:2 and 4:2:0, and how many minutes of each fit
on a 64 GB card (1 GB = 10⁹ bytes). (4)

<details><summary>Solution</summary>

**(a)** **Component** (3 wires: R, G, B or Y, Pb, Pr): best colour, no crosstalk, but the most bandwidth
and needs good sync. **S-video** (2 wires: Y and C): less crosstalk. **Composite** (1 wire: Y and C
mixed): worst (L14 S6–11). Composite puts chroma on a **subcarrier at the top of the luma band**, so the
two overlap: fine luma patterns (a herringbone shirt) are decoded as false colour (**cross-colour**) and
chroma leaks into luma (**dot crawl**) (S9–10). Chroma can be cut down because the eye resolves fine
**brightness** detail much better than fine **colour** detail; we see colour only "in fairly large
blobs" (S11), the same reason as chroma subsampling.

**(b)** (i) Y = 0.299·200 + 0.587·100 + 0.114·50 = 59.8 + 58.7 + 5.7 = **124.2**;
B − Y = 50 − 124.2 = **−74.2**; R − Y = 200 − 124.2 = **75.8** (a reddish pixel: Cr positive, Cb negative).
(ii) Samples per 4 × 2 block: 4:2:2 = 8 Y + 4 Cb + 4 Cr = 16 → 16 × 10 / 8 = **20 bpp**;
4:2:0 = 8 + 2 + 2 = 12 → 12 × 10 / 8 = **15 bpp**.
Rate = 1920 × 1080 × bpp × 25: 4:2:2 = **1036.8 Mbit/s** (≈ 1.04 Gbit/s); 4:2:0 = **777.6 Mbit/s**.
Card = 64 × 10⁹ × 8 = 512 × 10⁹ bits. 4:2:2: 512 000/1036.8 = 493.8 s = **8.23 min**;
4:2:0: 512 000/777.6 = 658.4 s = **10.97 min**.
</details>

### Q2 (L15 Graphics) ★

(a) Name the three main areas of computer graphics and explain each in one sentence. Then explain the
difference between emissive and transmissive displays, with an example of each. (4)

(b) A green background (40, 160, 80) is covered first by grey fog (200, 200, 200) with α₁ = 0.4, then by
yellow text (255, 220, 0) with α₂ = 0.7. (i) Compute the final colour of a text pixel. (ii) Compute it
again with the two layers in the opposite order. (iii) A grey result is 120, the foreground was 230 and
the background 30: what was α? (4)

<details><summary>Solution</summary>

**(a)** (L15 S8–9) **Modeling**: a mathematical description of an object's **shape and appearance** (a mug
as 3D points, an interpolation rule and a reflection model). **Rendering**: creating **shaded images from
3D models** (visibility with the z-buffer, lighting, ray tracing). **Animation**: creating the **illusion
of motion** through a sequence of images. They chain as model → animate → render.
**Emissive** pixels make their own light (LED, OLED). **Transmissive** pixels filter a backlight: an LCD
pixel sits between two polarizers and the liquid crystal rotates the light's polarization by an amount
set by the voltage (S36–40).

**(b)** Composite **back to front**, `c = α·c_f + (1 − α)·c_b`.
(i) Fog over green: 0.4·200 + 0.6·(40, 160, 80) = (80 + 24, 80 + 96, 80 + 48) = **(104, 176, 128)**.
Text over that: 0.7·(255, 220, 0) + 0.3·(104, 176, 128) = (178.5 + 31.2, 154 + 52.8, 0 + 38.4) =
**(209.7, 206.8, 38.4)**.
(ii) Text over green: 0.7·(255, 220, 0) + 0.3·(40, 160, 80) = (190.5, 202, 24); fog over that:
0.4·200 + 0.6·(190.5, 202, 24) = **(194.3, 201.2, 94.4)**. Different: "over" is **not commutative**,
the top layer keeps more of its colour.
(iii) α = (c − c_b)/(c_f − c_b) = (120 − 30)/(230 − 30) = 90/200 = **0.45**.
</details>

### Q3 (L16 Geometric processing) ★

(a) Why does geometric processing use homogeneous coordinates? Why does the order of transformations
matter? Why must cubic-convolution (bicubic) results be clipped, while B-spline results need no
clipping? (4)

(b) (i) S scales by (sx, sy) = (2, 0.5), R rotates by 90°, T translates by (−2, 5). Give M = T·R·S and
apply it to P = (2, 4). (ii) An image is rotated by θ about the origin with **inverse mapping**, where
cos θ = 0.8 and sin θ = 0.6. Which source position does destination pixel (x, y) = (2, 2) read from?
(iii) Give the bilinear and the nearest-neighbour value at that source position in image A. (4)

```
        x=0  x=1  x=2  x=3
y=0      12   40   64   90
y=1      30   22   50   70
y=2      55   18   36   80
y=3      20   75   44   10
```

<details><summary>Solution</summary>

**(a)** Scaling and rotation are matrix products in plain (x, y), but **translation is an addition**.
Writing a point as (x, y, 1) makes translation a matrix too, so **every** transform, and any chain of
them, is **one matrix** (L15 S25, L16 S43). Matrix multiplication is not commutative, so the order
matters: translate-then-rotate ≠ rotate-then-translate (S46); M = T·R·S applies S first. The cubic
convolution kernel has **negative lobes** (1 ≤ |x| < 2), so next to a sharp edge it **overshoots** below
0 or above 255 and must be clipped (S23). The **B-spline** kernel is never negative: every output is a
weighted average of its neighbours, so it cannot overshoot, at the price of more smoothing (S27–29).

**(b)** (i)
```
R·S = | 0 −1 | |2  0  |   | 0 −0.5 |        M = T·R·S = | 0  −0.5  −2 |
      | 1  0 | |0 0.5 | = | 2   0  |                    | 2   0     5 |
                                                        | 0   0     1 |
```
Step by step: S·P = (4, 2); R·(4, 2) = (−2, 4); T·(−2, 4) = **(−4, 9)**. Check: M·(2, 4, 1) =
(0 − 2 − 2, 4 + 0 + 5) = (−4, 9) ✓.
(ii) x_s = x_d cos θ + y_d sin θ = 2·0.8 + 2·0.6 = **2.8**; y_s = y_d cos θ − x_d sin θ = 1.6 − 1.2 = **0.4**.
(Forward check: (2.8·0.8 − 0.4·0.6, 2.8·0.6 + 0.4·0.8) = (2, 2) ✓.)
(iii) x₀ = 2, y₀ = 0, dx = 0.8, dy = 0.4. NW = A(0,2) = 64, NE = A(0,3) = 90, SW = A(1,2) = 50,
SE = A(1,3) = 70.
top = 64 + 0.8·(90 − 64) = 64 + 20.8 = **84.8**; bottom = 50 + 0.8·(70 − 50) = **66**;
p = 84.8 + 0.4·(66 − 84.8) = 84.8 − 7.52 = **77.28**.
(Weights 0.12, 0.48, 0.08, 0.32: 7.68 + 43.2 + 4 + 22.4 = 77.28 ✓.)
NN: round(2.8) = 3, round(0.4) = 0 → A(0, 3) = **90**.
</details>

### Q4 (L17 Segmentation I) ★

(a) Explain gradient-based edge detection: what the gradient magnitude and direction are, how Sobel
differs from Prewitt, how the Laplacian finds edges and its two weaknesses, and the two conditions of
edge linking. (4)

(b) For the window below, compute the Sobel Gx (right column − left column, weights 1, 2, 1) and Gy
(bottom row − top row) at the two centre pixels (row 1, col 1) and (row 1, col 2). Give each magnitude
√(Gx² + Gy²) and direction θ = tan⁻¹(Gy/Gx), and describe the edge. Are the two pixels linked with
T = 50 (magnitude) and A = 15° (angle)? (4)

```
10 10 60  90
10 20 80 100
20 30 90 110
```

<details><summary>Solution</summary>

**(a)** The **gradient** (Gx, Gy) points in the direction of fastest intensity increase: **magnitude
√(Gx² + Gy²)** (≈ |Gx| + |Gy|) = edge strength, **direction θ = tan⁻¹(Gy/Gx)**, perpendicular to the edge
(L11 S37). **Sobel** weights the centre row/column by 2 (a little smoothing, less noise-sensitive);
**Prewitt** uses all 1s. The **Laplacian** (second derivative) is zero on flat areas and ramps and
changes sign across an edge, so edges are its **zero crossings**; weaknesses: very **noise-sensitive**
and **no direction** (also double edges). **Edge linking** joins neighbouring edge pixels if
**|∇f(x,y) − ∇f(x′,y′)| ≤ T and |α(x,y) − α(x′,y′)| ≤ A** (similar strength AND direction) (L17 S19–21).

**(b)** Pixel (1, 1), window [10 10 60; 10 20 80; 20 30 90]:
Gx = (60 + 2·80 + 90) − (10 + 2·10 + 20) = 310 − 50 = **260**;
Gy = (20 + 2·30 + 90) − (10 + 2·10 + 60) = 170 − 90 = **80**;
magnitude √(67 600 + 6 400) = √74 000 = **272.0**; θ = tan⁻¹(80/260) = **17.1°**.
Pixel (1, 2), window [10 60 90; 20 80 100; 30 90 110]:
Gx = (90 + 200 + 110) − (10 + 40 + 30) = 400 − 80 = **320**;
Gy = (30 + 180 + 110) − (10 + 120 + 90) = 320 − 220 = **100**;
magnitude √(102 400 + 10 000) = √112 400 = **335.3**; θ = tan⁻¹(100/320) = **17.4°**.
Both gradients point right and slightly down (dark → bright), so the **edge runs almost vertically**,
bright side on the right.
Linking: |17.1° − 17.4°| = 0.25° ≤ 15° ✓, but |272.0 − 335.3| = 63.2 > 50 ✗ → **not linked** (both
conditions must hold).
</details>

### Q5 (L18 Segmentation II) ★

(a) Why does a single global threshold fail on unevenly lit images? Explain the two adaptive
thresholding methods in the deck. Define the five ways (linkages) to measure the distance between two
clusters. (4)

(b) (i) A 3-bit image (levels 0–7) has the histogram n = [4, 9, 3, 2, 1, 2, 6, 3] (N = 30). Using Otsu,
compute ω₀, μ₀, μ₁ and σ_b² = ω₀ω₁(μ₁ − μ₀)² for T = 2, 3 and 4 (class 0 = levels 0…T). Which T wins?
(ii) Clusters P = {(0, 0), (1, 0)} and Q = {(4, 3), (5, 5)}: compute their single, complete, average and
centroid linkage distances. (4)

<details><summary>Solution</summary>

**(a)** Under uneven lighting the histogram is split by the **lighting**, not by the objects: shadowed
background can be darker than lit objects, so no single T separates them (intensity inhomogeneity, L18
S9–16, the sudoku photo). **Adaptive thresholding** uses different thresholds in different places:
(1) split the image into **sub-images** and threshold each one separately (S18); (2) `cv2.adaptiveThreshold`:
for **every pixel**, T = (Gaussian-weighted) **mean of its block neighbourhood − C** (S17).
Linkages (S43): **single** = min distance over pairs; **complete** = max; **average** = mean of all
pairs; **centroid** = distance between the cluster means; **Ward** = increase in total squared error
when the two are merged.

**(b)** (i) Σ i·nᵢ = 92, μt = 92/30 = 3.067.

| T | pixels in class 0 | ω₀ | μ₀ | μ₁ | σ_b² |
|---|---|---|---|---|---|
| 2 | 4 + 9 + 3 = 16 | 0.533 | (9 + 6)/16 = 0.938 | 77/14 = 5.500 | 0.533·0.467·4.563² = **5.181** |
| 3 | 18 | 0.600 | 21/18 = 1.167 | 71/12 = 5.917 | 0.6·0.4·4.75² = **5.415** |
| 4 | 19 | 0.633 | 25/19 = 1.316 | 67/11 = 6.091 | 0.633·0.367·4.775² = **5.295** |

Otsu picks **T = 3** (levels 0–3 vs 4–7). (T = 1 gives 4.311, T = 5 gives 4.573; σ_t² = 6.196, η = 0.874.)
(ii) Cross distances: (0,0)–(4,3) = 5; (0,0)–(5,5) = √50 = 7.071; (1,0)–(4,3) = √18 = 4.243;
(1,0)–(5,5) = √41 = 6.403.
Single = **4.243**; complete = **7.071**; average = (5 + 7.071 + 4.243 + 6.403)/4 = **5.679**;
centroid: means (0.5, 0) and (4.5, 4) → √(16 + 16) = √32 = **5.657**.
</details>

### Q6 (L19 Segmentation III and detection) ★

(a) What is a contour? Describe the OpenCV pipeline from a colour photo to a list of objects with area,
perimeter and centroid (function names, the centroid formula). What is the difference between face
detection and face recognition? (4)

(b) Run k-means (squared Euclidean distance) on A(1, 2), B(2, 1), C(2, 3), D(4, 4), E(6, 6), F(7, 5) with
k = 2 and initial centres c₁ = A, c₂ = C until it converges. Give the assignments and centres of every
iteration and the final SSE. (4)

<details><summary>Solution</summary>

**(a)** A **contour** is the closed boundary (a list of boundary points) of one connected object in a
**binary** image (L19 S27–28). Pipeline: `imread` → `cvtColor` (grey or HSV) → `GaussianBlur` →
`threshold` / `adaptiveThreshold` (or a colour rule) → optional erode/dilate →
`findContours(binary, RETR_TREE, CHAIN_APPROX_SIMPLE)` → per contour `contourArea` (drop small ones),
`arcLength(c, True)` (perimeter), `moments` → **centroid cx = m10/m00, cy = m01/m00** → `drawContours`
(S29–42). **Detection**: is there a face, and **where** (a box)? **Recognition**: **whose** face is it?
Detection comes first; recognition runs on the detected face (S43–45).

**(b)** Iteration 1, centres (1, 2) and (2, 3). Squared distances (to c₁, to c₂):
A (0, 2) → 1; B (2, 4) → 1; C (2, 0) → 2; D (13, 5) → 2; E (41, 25) → 2; F (45, 29) → 2.
Clusters {A, B} and {C, D, E, F} → c₁ = **(1.5, 1.5)**; c₂ = ((2+4+6+7)/4, (3+4+6+5)/4) = **(4.75, 4.5)**.
Iteration 2: A (0.5, 20.31) → 1; B (0.5, 19.81) → 1; **C (2.5, 9.81) → 1** (C switches); D (12.5, 0.81) → 2;
E (40.5, 3.81) → 2; F (42.5, 5.31) → 2. Clusters {A, B, C} and {D, E, F} →
c₁ = (5/3, 6/3) = **(1.67, 2)**; c₂ = (17/3, 15/3) = **(5.67, 5)**.
Iteration 3: A (0.44, 30.78), B (1.11, 29.44), C (1.11, 17.44) → 1; D (9.44, 3.78), E (34.78, 1.11),
F (37.44, 1.78) → 2: same assignments → **converged**.
SSE: cluster 1 = 0.444 + 1.111 + 1.111 = 2.667; cluster 2 = 3.778 + 1.111 + 1.778 = 6.667 →
**SSE = 9.33**.
</details>

### Q7 (L20 Face detection) ★

(a) What is a ROC curve (axes, one point per what, the diagonal, the best corner, AUC)? Why is accuracy a
poor measure for face detection? Why do a cascade's stage rates multiply? (4)

(b) (i) Compute the integral image of I. (ii) A three-rectangle (line) Haar feature covers rows 1–3:
white = column 0, black = column 1, white = column 2. Compute its value Σwhite − Σblack using only II.
(iii) On 500 windows (50 faces) a detector finds 42 faces and puts 12 boxes on non-faces: give TP, FN,
FP, TN, precision, recall, FPR, accuracy and F1. (iv) A 15-stage cascade has d = 0.99 and f = 0.45 per
stage: overall D and F? (4)

```
I = 3 1 2 4
    2 5 1 3
    4 2 6 1
    1 3 2 5
```

<details><summary>Solution</summary>

**(a)** ROC: **x = false-positive rate, y = true-positive rate**, one point per **threshold** of the
detector; the **diagonal** = random guessing; the best detectors bend toward the **top-left** (high TPR,
low FPR); compare whole detectors by the **area under the curve** (L20 S13–14). Almost every window is a
non-face, so a "detector" that always says "no face" already has a very high accuracy while finding
nothing: report TPR/FPR or precision/recall instead. In a cascade a window must pass **every** stage, so
D = Πdᵢ and F = Πfᵢ: weak stages make a strict chain (S5).

**(b)** (i)
```
II =  3  4  6 10
      5 11 14 21
      9 17 26 34
     10 21 32 45
```
(Check II(2,2) = 6 + 14 + 17 − 11 = 26 ✓; II(3,3) = 45 = total ✓.)
(ii) White col 0 (rows 1–3): II(3,0) − II(0,0) = 10 − 3 = **7**.
Black col 1: II(3,1) − II(0,1) − II(3,0) + II(0,0) = 21 − 4 − 10 + 3 = **10**.
White col 2: II(3,2) − II(0,2) − II(3,1) + II(0,1) = 32 − 6 − 21 + 4 = **9**.
Value = (7 + 9) − 10 = **6** (direct: 2+4+1 = 7, 5+2+3 = 10, 1+6+2 = 9 ✓).
(iii) TP = **42**, FN = 50 − 42 = **8**, FP = **12**, TN = 450 − 12 = **438**.
Precision = 42/54 = **0.778**; recall (TPR) = 42/50 = **0.84**; FPR = 12/450 = **0.027**;
accuracy = 480/500 = **0.96**; F1 = 2·42/(84 + 12 + 8) = 84/104 = **0.808**.
(iv) D = 0.99¹⁵ = **0.860**; F = 0.45¹⁵ = **6.3 × 10⁻⁶**.
</details>

### Q8 (L21 Feature matching) ★

(a) Explain the Harris corner idea: what happens to a small window shifted over a flat area, an edge and
a corner, and how the eigenvalues of H tell them apart. Is Harris invariant to rotation, scale and
intensity? How does SIFT get the scale invariance Harris lacks? (4)

(b) (i) For each second-moment matrix H, compute both eigenvalues with
λ± = ½[(a + d) ± √((a − d)² + 4bc)] and classify the point as flat, edge or corner ("large" > 10):
H₁ = [[50, 0], [0, 2]], H₂ = [[40, 10], [10, 30]], H₃ = [[1, 0.5], [0.5, 1]].
(ii) At which σ does the scale-normalised Laplacian respond most strongly to a disc of radius 9 px?
(iii) Ratio test (0.8) on (d₁, d₂) = (45, 50), (30, 75), (70, 90), (20, 26): which matches are kept? (4)

<details><summary>Solution</summary>

**(a)** Shift a small window by (u, v) and measure the change E(u, v) = [u v] H [u v]ᵀ (L21 S21–24):
**flat** = no change in any direction (both eigenvalues small); **edge** = no change along the edge (one
large, one small); **corner** = large change in every direction (**both large**, i.e. λ₋ above a
threshold) (S26–27). **Rotation**: invariant (H's ellipse turns, same eigenvalues). **Scale**: **not**
invariant (zoomed in, a corner looks like a gently curving edge). **Intensity**: partly (I + b no effect,
a·I scales R) (S36–38). SIFT searches **all scales** with a Difference-of-Gaussians pyramid over octaves
and gives each keypoint its own characteristic scale σ (S57–58).

**(b)** (i)

| H | a + d | √((a − d)² + 4bc) | λ₊ | λ₋ | Class |
|---|---|---|---|---|---|
| H₁ | 52 | √(48² + 0) = 48 | **50** | **2** | one large, one small → **edge** |
| H₂ | 70 | √(100 + 400) = 22.36 | **46.18** | **23.82** | both large → **corner** |
| H₃ | 2 | √(0 + 1) = 1 | **1.5** | **0.5** | both small → **flat** |

(ii) σ = r/√2 = 9/√2 = **6.36** (the Laplacian's zero ring lies on the disc's edge, S45).
(iii) 45/50 = 0.90 ✗; 30/75 = 0.40 ✓; 70/90 = 0.778 ✓; 20/26 = 0.769 ✓ → **keep the last three**, reject
(45, 50): its second-best match is almost as close, so it is ambiguous (S62).
</details>

### Q9 (L22–L23 Deep learning, CNNs) ★

(a) Explain receptive field, shared weights (parameter efficiency) and translation invariance in CNNs.
Is a CNN rotation invariant? Explain depthwise, pointwise and depthwise separable convolution in one
sentence each. (4)

(b) (i) Convolve the 5 × 5 image with the 3 × 3 kernel using **padding 1 and stride 2**. Give the output
size first, then all its values. (ii) Give the output shape and parameter count of every layer, and the
total: input 32 × 32 × 3 → Conv2D(8, 5 × 5, P = 0, S = 1) → MaxPool 2 × 2 → Conv2D(16, 3 × 3, P = 1,
S = 2) → GlobalAveragePooling → Dense(10). (4)

```
image = 1 2 0 1 3        kernel =  0 −1  0
        0 1 3 2 1                 −1  5 −1
        2 0 1 0 2                  0 −1  0
        1 3 2 1 0
        0 1 0 2 1
```

<details><summary>Solution</summary>

**(a)** **Receptive field** = the input area that affects one output value; two stacked 3 × 3 layers
see 5 × 5 (L23 S21). **Shared weights**: the same small filter is used at every position, so a conv layer
has far fewer parameters than a dense layer → less overfitting (S15). **Translation invariance**: a
feature is found wherever it is in the image (S16–17). It is **not** rotation invariant: rotations must
be learned from (augmented) data. **Depthwise**: one 2-D kernel per input channel, depth unchanged;
**pointwise** (1 × 1): mixes channels at each pixel and changes the depth only; **depthwise separable** =
depthwise then pointwise, far cheaper (MobileNet) (S28–32).

**(b)** (i) Size: ⌊(5 − 3 + 2)/2⌋ + 1 = 2 + 1 = **3 × 3**. With zero padding, the output positions are
input pixels (0, 2, 4) × (0, 2, 4); each value = 5·centre − (up + down + left + right):
- (0,0): 5·1 − (0 + 0 + 0 + 2) = **3**; (0,2): 5·0 − (0 + 3 + 2 + 1) = **−6**; (0,4): 5·3 − (0 + 1 + 1 + 0) = **13**
- (2,0): 5·2 − (0 + 1 + 0 + 0) = **9**; (2,2): 5·1 − (3 + 2 + 0 + 0) = **0**; (2,4): 5·2 − (1 + 0 + 0 + 0) = **9**
- (4,0): 5·0 − (1 + 0 + 0 + 1) = **−2**; (4,2): 5·0 − (2 + 0 + 1 + 2) = **−5**; (4,4): 5·1 − (0 + 0 + 2 + 0) = **3**
```
 3  −6  13
 9   0   9
−2  −5   3
```
(ii)

| Layer | Output shape | Parameters |
|---|---|---|
| Input | 32 × 32 × 3 | 0 |
| Conv(8, 5 × 5, P 0, S 1) | 32 − 5 + 1 = **28 × 28 × 8** | 5·5·3·8 + 8 = **608** |
| MaxPool 2 × 2 | **14 × 14 × 8** | 0 |
| Conv(16, 3 × 3, P 1, S 2) | ⌊(14 − 3 + 2)/2⌋ + 1 = ⌊6.5⌋ + 1 = **7 × 7 × 16** | 3·3·8·16 + 16 = **1 168** |
| GAP | **16** | 0 |
| Dense(10) | **10** | 16·10 + 10 = **170** |
| **Total** | | **1 946** |
</details>

### Q10 (L24 CNN layers and fine-tuning) ★

(a) Compare ReLU, sigmoid, tanh, GELU, SiLU and ReLU6 (formula or range, and one advantage or problem
each). What do the flatten and fully connected layers do (give the FC formula)? (4)

(b) (i) Apply **adaptive max** and **adaptive average** pooling with output size **2 × 3** (2 rows,
3 columns) to the 6 × 6 map below. State the window and stride each direction comes to. (ii) Using the
PyTorch rule (cell i covers indices floor(i·N/M) up to but not including ceil((i+1)·N/M)), which input
rows do the three output rows of a 7 → 3 adaptive pool cover? (iii) A backbone ends in
`AdaptiveAvgPool2d((2, 2))` on 512 channels, then Flatten and Dense(10). How many parameters does the
Dense layer have, and does that change if the input image size changes? (4)

```
4 1 7 2 0 5
3 8 1 6 2 9
0 2 5 3 7 1
6 1 2 8 4 3
9 3 0 1 5 2
2 7 4 6 1 8
```

<details><summary>Solution</summary>

**(a)** (L24 S42–48) **ReLU** max(0, x): fast, sparse, no vanishing gradient for x > 0; problem: dead
neurons. **Sigmoid** 1/(1 + e⁻ˣ), range (0, 1): smooth, but **vanishing gradient** for large |x|.
**Tanh**, range (−1, 1): **zero-centred**, still saturates. **GELU** ≈ 0.5x(1 + tanh(…)): like ReLU for
large x, slightly negative for negative x, used in **Transformers**. **SiLU** x·σ(x): smooth,
self-gated, dips slightly below 0. **ReLU6** min(max(0, x), 6): bounded, good for **low-precision /
mobile**. **Flatten** unrolls an H × W × C map into one vector of H·W·C (row by row). The **fully
connected** layer computes **y = W·x + b** (W is n × m, b has n entries; both learned), combining all
features into class scores; the output layer applies softmax (S49–55).

**(b)** (i) Rows: N = 6, M = 2 → [0, 3), [3, 6): **window 3, stride 3**. Columns: N = 6, M = 3 →
[0, 2), [2, 4), [4, 6): **window 2, stride 2**. Each cell is a 3 × 2 block:

| Cell | Values | Max | Sum | Average |
|---|---|---|---|---|
| (0,0) | 4 1 / 3 8 / 0 2 | 8 | 18 | 3 |
| (0,1) | 7 2 / 1 6 / 5 3 | 7 | 24 | 4 |
| (0,2) | 0 5 / 2 9 / 7 1 | 9 | 24 | 4 |
| (1,0) | 6 1 / 9 3 / 2 7 | 9 | 28 | 4.667 |
| (1,1) | 2 8 / 0 1 / 4 6 | 8 | 21 | 3.5 |
| (1,2) | 4 3 / 5 2 / 1 8 | 8 | 23 | 3.833 |

Adaptive max → **[[8, 7, 9], [9, 8, 8]]**; adaptive average → **[[3, 4, 4], [4.667, 3.5, 3.833]]**.
(ii) N = 7, M = 3: i = 0 → [0, ceil(2.33) = 3) = **rows 0–2**; i = 1 → [floor(2.33) = 2, ceil(4.67) = 5) =
**rows 2–4**; i = 2 → [floor(4.67) = 4, 7) = **rows 4–6**. Windows of 3 that **overlap** by one row (rows 2
and 4 are used twice).
(iii) Flatten gives 2·2·512 = 2 048 values; Dense(10) = 2 048·10 + 10 = **20 490** parameters. It does
**not** change with the input size: the adaptive pool always outputs 2 × 2 × 512, which is why adaptive
pooling lets one network take images of different sizes (S40).
</details>

---

## Self-check

Score the MCQs (2 each) and give yourself 0–4 on every (a) and (b). The (b) parts here are longer than
the real ones will probably be: if you can do each in about 5 minutes, the exam's calculations will
feel short.
