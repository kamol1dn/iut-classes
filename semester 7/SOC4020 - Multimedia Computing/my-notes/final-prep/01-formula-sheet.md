# Multimedia Computing final: formula and procedure sheet (L14–L24)

**Final exam: Tue 2026-12-15, 17:00** (one board photo said "Friday 9am"; check). Format from the
professor's board on 12-09: **multiple choice 20 marks, open-ended 80 marks, every question has
sub-questions.** So most of the marks are "explain / compare" plus small hand calculations.
A classmate's guide (12-14) gives a finer guess: 10 MCQ × 2 + 10 open questions × 8, each open question =
(a) a 4-pt definition + (b) a 4-pt practical part, about one per lecture. A full mock in that shape:
[00-mock-exam.md](00-mock-exam.md).

What he wrote on the board, lecture by lecture (★ = on the board):

| Lecture | ★ Board topics | Problems |
|---|---|---|
| L14 Video | compare **PAL, SECAM (and NTSC)** | [02](02-problems-L14-L17.md) P1–P2 |
| L15 Graphics | **modeling, rendering, vector vs raster, alpha compositing** | 02 P3 |
| L16 Geometric processing | **interpolation (bilinear, bicubic), scale, rotation, translation** | 02 P4–P6 |
| L17 Segmentation I | **line, point, edge detection, background subtraction** | 02 P7–P9 |
| L18 Segmentation II | **thresholding, binary, adaptive, hierarchical clustering, dendrogram, agglomerative** | [03](03-problems-L18-L21.md) P1–P3 |
| L19 Segmentation III + detection | **spectral clustering, mean shift, k-means, contour, detection, recognition** | 03 P4–P6 |
| L20 Face detection | **Haar features, integral image, accuracy, FP, TP, FN, TN** | 03 P7–P8 |
| L21 Feature matching | **basic SIFT** | 03 P9 |
| L22–L24 Deep learning, CNNs | **limitation of template matching; softmax; CNN layers, fine-tuning** | [04](04-problems-L22-L24.md) P1–P8 |

Every number in this folder was checked in Python. *(mine)* = not on the slides, added because a
calculation needs it. "S12" = slide 12 of that lecture's deck.

Conventions for the exam (write them in one line at the top of a calculation answer):

- Image coordinates: **x = column (to the right), y = row (down)**, both from 0 at the top-left.
  `I(y, x)` or "row y, column x".
- "Apply a mask" = lay it on the pixel, multiply overlapping entries, add (correlation, as in L11/L17).
- Rounding: keep 2–3 decimals; say which rounding you used for nearest neighbour.

---

## L14: Video (★ PAL vs SECAM vs NTSC)

| What | Formula / fact | Source |
|---|---|---|
| Luma | `Y = 0.299R + 0.587G + 0.114B` | S7 |
| Colour difference | Cb (Pb) from B − Y, Cr (Pr) from R − Y | S7 |
| Composite signal | `V(t) = Y(t) + U(t)·sin(ω_sc t) + V(t)·cos(ω_sc t) + S(t)` (S = sync) | S9 |
| Interlace | 2 fields (odd lines, then even lines) = 1 frame | S15–18 |
| Line time *(mine)* | `1 / (lines × fps)`: NTSC 1/(525 × 29.97) = **63.6 µs** (= 10.9 retrace + 52.7 active); PAL 1/(625 × 25) = **64 µs** | S26 |
| Lines per field | NTSC 525/2 = **262.5**; PAL/SECAM 625/2 = **312.5** | S26 |
| Rec. 601 | SD luma sampled at **13.5 MHz** (→ 858 samples per NTSC line, 864 per PAL line *(mine)*) | S20 |
| J:a:b subsampling | block J wide × 2 rows: a = chroma samples in row 1, b = new ones in row 2 | S21–25 |
| Bits per pixel (8-bit) | 4:4:4 = 24 · 4:2:2 = 16 · 4:1:1 = 12 · **4:2:0 = 12** (JPEG/MPEG) | S21–25 |
| Raw bit rate *(mine)* | `W × H × bpp × fps`: 720 × 576 × 16 × 25 = **165.9 Mbit/s** (PAL 4:2:2) | |

### The comparison table (S26–30) ★

| | **NTSC** | **PAL** | **SECAM** |
|---|---|---|---|
| Name | National Television System Committee | Phase Alternating Line | Système Électronique Couleur Avec Mémoire (S29; also written Séquentiel Couleur À Mémoire) |
| Frame rate | **29.97** fps | **25** fps | **25** fps |
| Lines per frame | **525** | **625** | **625** |
| Aspect / scan | 4:3, interlaced | 4:3, interlaced | 4:3, interlaced |
| Channel width | **6 MHz** | **8 MHz** | **8 MHz** |
| Bandwidth Y / C1 / C2 (MHz) | 4.2 / 1.6 (I) / 0.6 (Q) | 5.5 / 1.8 (U) / 1.8 (V) | 6.0 / 2.0 / 2.0 |
| Colour model | **YIQ** | **YUV** | **YUV** |
| How chroma is sent | I and Q quadrature-modulated on one subcarrier ≈ **3.58 MHz** | U and V on one subcarrier ≈ **4.43 MHz**, the V phase **flips sign every line** | **U and V on alternate lines** (one per line), two subcarriers ≈ 4.25 / 4.41 MHz (FM *(mine)*); the receiver remembers the previous line's colour ("mémoire") |
| Why | first colour system, compatible with B/W TV | phase flip lets a comb filter average two lines and **cancel phase (hue) errors** | sending one colour difference per line avoids crosstalk between U and V |
| Where | North America, Japan | Western Europe, China, India, … | France, Eastern Europe, … *(mine)* |

One-line memory hook: **NTSC = 525/30/6 MHz; PAL and SECAM = 625/25/8 MHz; PAL flips the phase each line,
SECAM sends U and V on alternate lines.**

---

## L15: Graphics (★ modeling, rendering, vector vs raster, alpha)

| What | Formula / fact | Source |
|---|---|---|
| Three areas | **Modeling** (math description of shape + appearance) → **Rendering** (make shaded images from 3D models) → **Animation** (illusion of motion through a sequence of images) | S8–9 |
| Pipeline | 3D triangle vertices → 2D screen positions, shaded; visibility by **z-buffer**; geometry in **4D homogeneous** coordinates | S24–25 |
| Alpha "over" | **`c = α·c_f + (1 − α)·c_b`**; α = fraction of the pixel covered by the foreground; α = 1 → foreground only, α = 0 → background only | S45–46 |
| Solve for α *(mine)* | `α = (c − c_b) / (c_f − c_b)` | |
| Layers *(mine)* | composite back to front: first `c₁ = α₁f₁ + (1 − α₁)b`, then `c = α₂f₂ + (1 − α₂)c₁` | |
| Raster size *(mine)* | `W × H × channels × bytes`: 1920 × 1080 × 3 = 6,220,800 B | |
| History | Sketchpad (Sutherland 1963), Catmull z-buffer, Gouraud diffuse, Phong specular, Whitted 1980 ray tracing, 1984 radiosity, Kajiya 1986 rendering equation | S4–15 |
| Displays | **Emissive** = makes light (LED, OLED). **Transmissive** = filters a backlight (LCD: 2 polarizers, liquid crystal rotates polarization) | S36–40 |
| Formats | JPEG lossy · PNG lossless · TIFF lossless · PPM uncompressed | S47 |

| ★ Raster (bitmap) | ★ Vector |
|---|---|
| a colour value for every pixel on a grid | a list of shapes (lines, curves, fills) as instructions |
| enlarging → blocky / blurry | resolution independent, stays sharp |
| drives the screen directly | must be **rasterized** to display |
| size grows with W × H | size grows with the number of shapes |
| photos; paint programs (Photoshop, GIMP); Pillow → PNG | logos, diagrams, fonts; `svgwrite` → SVG |

---

## L16: Geometric processing (★ bilinear, bicubic, scale, rotation, translation)

| What | Formula / fact | Source |
|---|---|---|
| Forward mapping | for each **source** pixel compute its destination → **holes** and **overlaps** | S6–8 |
| Reverse (inverse) mapping | for each **destination** pixel compute where it comes from in the source → no holes, but the source address is fractional → interpolate | S6–8 |
| Zoom ×s source address | `x_src = x_dst / s`, `y_src = y_dst / s` | S9–10 |
| Nearest neighbour | `u₀ = round(x) = ⌊x + 0.5⌋`; 1 neighbour; blocky; box kernel | S11–14, 19 |
| **Bilinear** | `top = NW + dx(NE − NW)`, `bottom = SW + dx(SE − SW)`, **`p = top + dy(bottom − top)`** | S15–17 |
| Bilinear, one line | `p = (1−dx)(1−dy)NW + dx(1−dy)NE + (1−dx)dy·SW + dx·dy·SE` (weights sum to 1; closer pixel = bigger weight) | S15 |
| **Bicubic / cubic convolution** | **4 × 4 = 16** neighbours, cubic `a₀ + a₁x + a₂x² + a₃x³`; negative kernel lobes → overshoot → **clip** to 0–255 | S21–26 |
| B-spline | 16 neighbours, smoothest, a low-pass filter, never needs clipping | S27–29 |
| Quality / cost order | NN < bilinear < bicubic (< B-spline smoothness); slower in the same order | S11–29 |
| OpenCV | `cv2.resize(img, size, interpolation=INTER_NEAREST / INTER_LINEAR / INTER_CUBIC)` | S30–31 |
| Minification | replace each n × n block by its **average** or **median** (median ignores outliers) | S33–34 |
| **Scale** (homogeneous 2-D) *(3 × 3 form mine)* | `S = [[sx, 0, 0], [0, sy, 0], [0, 0, 1]]` | |
| **Rotation** about the origin | `R = [[cos θ, −sin θ, 0], [sin θ, cos θ, 0], [0, 0, 1]]` | S37 |
| Rotation, inverse map | `x_s = x_d cos θ + y_d sin θ`, `y_s = y_d cos θ − x_d sin θ` | S37 |
| Rotation about centre (cx, cy) | subtract the centre, rotate, add it back: `x_s = (x_d − cx)cos θ + (y_d − cy)sin θ + cx`, `y_s = −(x_d − cx)sin θ + (y_d − cy)cos θ + cy` | S37 (fixed) |
| **Translation** (deck, 4 × 4) | `[X*, Y*, Z*, 1]ᵀ = [[1,0,0,X₀],[0,1,0,Y₀],[0,0,1,Z₀],[0,0,0,1]] · [X, Y, Z, 1]ᵀ` | S43 |
| Translation (2-D, 3 × 3) | `T = [[1, 0, tx], [0, 1, ty], [0, 0, 1]]` | |
| Combined | apply S, then R, then T: **`M = T · R · S`** (rightmost acts first). **Order matters**: T·R ≠ R·T | S46 |
| Backward map, all three | `[x, y]ᵀ = (1/S)·[[cos θ, sin θ], [−sin θ, cos θ]]·[x′ − Tx, y′ − Ty]ᵀ` | S15 |
| Mirror | horizontal `(x, y) → (W − 1 − x, y)`; vertical `(x, y) → (x, H − 1 − y)` | S48–50 |
| Why homogeneous | translation is not a matrix product in plain (x, y); adding the 1 makes **every** transform one matrix, so a chain is one product | S43, L15 S25 |
| Rules | upscaling never adds real resolution; every resampling degrades the image | S32 |

---

## L17: Segmentation I (★ point, line, edge detection, background subtraction)

| What | Formula / fact | Source |
|---|---|---|
| Two approaches | **discontinuity** (point, line, edge) vs **similarity** (thresholding, region growing, split & merge) | S8 |
| Mask response | `R = w₁z₁ + … + w₉z₉` | S7 |
| **Point** | `[−1 −1 −1; −1 8 −1; −1 −1 −1]`, point if **\|R\| ≥ T** (sums to 0 → flat = 0) | S7, 12 |
| **Line** (largest response wins) | horizontal `[−1 −1 −1; 2 2 2; −1 −1 −1]` · +45° `[−1 −1 2; −1 2 −1; 2 −1 −1]` · vertical `[−1 2 −1; −1 2 −1; −1 2 −1]` · −45° `[2 −1 −1; −1 2 −1; −1 −1 2]` | S15 |
| **Sobel** | Gx `[−1 0 1; −2 0 2; −1 0 1]` (deck prints it as `[1 0 −1; …]`, same magnitude), Gy `[−1 −2 −1; 0 0 0; 1 2 1]` | S17, L11 |
| Prewitt | same with 1s instead of 2s | L11 |
| Gradient | magnitude `√(Gx² + Gy²)` ≈ `\|Gx\| + \|Gy\|`; direction `θ = tan⁻¹(Gy / Gx)` (perpendicular to the edge) | L11 S37 |
| Laplacian | `[0 −1 0; −1 4 −1; 0 −1 0]` or the 8-neighbour one; edge = zero crossing; noisy, no direction | L11 S45 |
| Edge linking | link neighbours if `\|∇f(x,y) − ∇f(x′,y′)\| ≤ T` **and** `\|α(x,y) − α(x′,y′)\| ≤ A` | S21 |
| Segmentation conditions | `∪Rᵢ = R`; each Rᵢ connected; `Rᵢ ∩ Rⱼ = ∅`; `P(Rᵢ) = TRUE`; `P(Rᵢ ∪ Rⱼ) = FALSE` for **adjacent** Rᵢ, Rⱼ | S10 |
| **Background subtraction** | `d(x,t) = \|I(x,t) − I₀(x,t)\|`; foreground where `d > T`; then **erode** (morphology) to clean | S41 |
| Background models | **offline average** `I₀ = (1/T) Σₜ I(x,t)` · **previous frame** `I₀ = I(x, t−1)` · **moving average** of recent frames (weighted) | S42 |
| Problems | shadows, gradual / sudden lighting change, camera motion, dynamic background (trees, water); MOG2 models each pixel as a mixture of Gaussians | S39–46 |
| Shot boundary | distance between consecutive frames (pixel, **histogram**, block, edge) > threshold → **cut** | S37–38 |
| Gestalt factors | proximity, similarity, common fate, common region, parallelism, symmetry, continuity, closure | S29–33 |

---

## L18: Segmentation II (★ thresholding, binary, adaptive, hierarchical, dendrogram, agglomerative)

| What | Formula / fact | Source |
|---|---|---|
| Global (fixed) threshold | `g(x,y) = 1 if f(x,y) ≥ T else 0` → **binary** image | S19 |
| Choose T | valley of a **bimodal** histogram | S5–8 |
| **Iterative (basic global)** | 1. T₀ = mean. 2. split G1 (> T), G2 (≤ T). 3. means m1, m2. 4. **T = (m1 + m2)/2**. 5. repeat until T changes < T₀ | S21–23, 32 |
| **Otsu** | `ω₀ = Σ_{i≤T} P(i)`, `ω₁ = 1 − ω₀`, `μ₀`, `μ₁` = class means; **`σ_b² = ω₀ω₁(μ₁ − μ₀)²`**; pick the T that **maximises** σ_b² (= minimises within-class variance); `η = σ_b²/σ_t²` | S27–29 |
| MATLAB | `graythresh` → level in [0, 1] (× 255); `im2bw(I, level)` | S30 |
| Multi-level | background if f ≤ T1, class A if T1 < f ≤ T2, class B if f > T2 | S34 |
| **Adaptive** | different T in different parts: split into sub-images and threshold each (S18), or per pixel `T = (Gaussian-)weighted mean of the block − C` (`cv2.adaptiveThreshold`, S17). For **uneven lighting** | S15–18 |
| Hierarchical vs flat | flat (k-means) needs k first; hierarchical builds partitions P1 (1 cluster) … Pn (n clusters) | S39–42 |
| **Agglomerative** | bottom-up: every point alone → merge the **closest pair** of clusters → update distances → repeat | S41, 47–53 |
| Divisive | top-down: one cluster → split recursively | S41, 44–45 |
| **Linkage** | **single = min** distance · **complete = max** · average = mean of all pairs · centroid = distance of means · Ward = increase in squared error | S43 |
| Single linkage = MST | build the minimum spanning tree, cut the longest edges | S44 |
| **Dendrogram** | leaves = points, joins drawn at the **merge distance**; cut horizontally to get k clusters (k = number of vertical lines the cut crosses) | S46–48 |
| Pros / cons | no k up front, any cluster shape, gives a hierarchy · O(n²) memory, merges can't be undone, unbalanced clusters, still choose where to cut | S59–60 |

---

## L19: Segmentation III and detection (★ spectral, mean shift, k-means, contour, detection, recognition)

| What | Formula / fact | Source |
|---|---|---|
| **K-means (Lloyd)** | choose k → pick k centres → **assign** every point to the nearest centre → **update** each centre to the mean of its points → repeat until no change | L17 S48–53 |
| K-means objective | minimise **within-cluster SSE** `Σᵢ Σ_{x∈Sᵢ} ‖x − μᵢ‖²`; finds a **local** minimum, depends on the start; NP-hard in general | L17 S50–51 |
| K-means on images | features = grey, (R,G,B) or (R,G,B,x,y); colour only = speckled, adding x, y = spatially coherent | L17 S54–60 |
| **Mean shift** | put a window of radius **h (bandwidth)** on a point, move it to the **mean** of the points inside, repeat until it stops = a **mode**; points ending at the same mode = one cluster | S3–4 |
| Mean shift vector | `m(x) − x` with `m(x) = Σ K(xᵢ − x)xᵢ / Σ K(xᵢ − x)` (flat kernel: plain mean of neighbours) | S4 |
| Bandwidth | small h → many clusters; large h → few. Choose h, **not k** | S5–8 |
| **Spectral** | 1. similarity `S(i,j) = exp(−‖xᵢ − xⱼ‖²/2σ²)` 2. degree `Dᵢᵢ = Σⱼ S(i,j)`, **Laplacian `L = D − S`** 3. eigenvectors of the **k smallest eigenvalues** 4. k-means on the rows 5. assign | S9–12 |
| Spectral facts | smallest eigenvalue 0 with the constant vector; the 2nd (Fiedler) vector's **signs** split the graph; handles **non-convex** shapes (concentric circles) where k-means fails | S9, 13–14 |
| Which to use | k-means: summarisation, quantisation · agglomerative: segmentation, hierarchy · spectral: segmentation, non-convex | S15–17 |
| Skin detection | HSV, **S > 40 AND H ≤ 15** (OpenCV H is 0–179) | S18–22 |
| **Contours** | closed boundary of each connected object in a binary image: `findContours(thresh, RETR_TREE, CHAIN_APPROX_SIMPLE)`; area `contourArea`, perimeter `arcLength`; centroid **cx = m10/m00, cy = m01/m00** | S27–31 |
| Contour tracing | needs a start point, a direction rule, and a stop rule (back at the start) | S25 |
| Pipeline | segment (threshold / colour / edges) → contours → filter by area → draw / centroid | S32–42 |
| **Detection vs recognition** | **detection**: is there a face, and where? **recognition / identification**: whose face is it? Detection comes first | S43–45 |
| Detection scheme | train offline on face / non-face → slide a window over **every location and scale** → features → classify | S49 |
| Invariance | to **external** parameters (pose, illumination); for detection also **internal** (identity, expression) | S46 |

---

## L20: Face detection (★ Haar features, integral image, accuracy, TP / FP / FN / TN)

| What | Formula / fact | Source |
|---|---|---|
| Viola–Jones ingredients | **Haar features** + **integral image** + **AdaBoost** + **cascade** | S39 |
| Haar feature | adjacent white and dark rectangles: edge (2-rect), line (3-rect), centre-surround (4-rect); **value = Σ(white) − Σ(black)** | S38–40, 46 |
| **Integral image** | `II(x, y)` = sum of all pixels **above and to the left, inclusive** | S41–44 |
| Build in one pass | `II(y,x) = I(y,x) + II(y−1,x) + II(y,x−1) − II(y−1,x−1)` | S47 |
| **Rectangle sum** | `sum = D − B − C + A` (D = bottom-right inside; B = just above the top-right; C = just left of the bottom-left; A = diagonally above-left) → **4 look-ups, 3 operations, any size** | S40, 45 |
| 2-rect Haar | 8 look-ups (6 distinct), 7 operations | S46 |
| AdaBoost | weak classifier (decision stump) slightly better than chance; misclassified examples get **heavier**; `β = e/(1 − e)`, **`α = log((1 − e)/e)`**; strong = `sign(Σ αⱼhⱼ(x))` | S23–26, 48 |
| Cascade | stages: early fast and general, late slow and precise; **reject at the first failed stage**. Overall `D = Πdᵢ`, `F = Πfᵢ` (0.995²⁰ ≈ 0.90, 0.5²⁰ ≈ 10⁻⁶) | S5 |
| **Confusion matrix** | TP = correct detections · FN = missed real ones · FP = false alarms · TN = non-objects correctly ignored | S15–16 |
| **TPR (recall, sensitivity)** | `TP / (TP + FN)` | S16 |
| **FPR** | `FP / (FP + TN)` | S16 |
| **PPV (precision)** | `TP / (TP + FP)` | S16 |
| **Accuracy** | `(TP + TN) / (TP + FN + FP + TN)` | S16 |
| Extra *(mine)* | specificity `TN/(TN+FP) = 1 − FPR`; error rate `1 − ACC`; **F1 = 2·P·R/(P + R) = 2TP/(2TP + FP + FN)** | |
| Slide example | TP 18, FN 2, FP 4, TN 76 → TPR 0.90, FPR 0.05, PPV 0.82, ACC 0.94 | S15 |
| **ROC** | x = FPR, y = TPR, one point per threshold; diagonal = guessing; top-left = best; compare by **AUC** | S13–14 |
| `detectMultiScale` | `scaleFactor` 1.1 (smaller = more scales, slower, finds more); `minNeighbors` 3 (higher = fewer false boxes, more misses); `minSize`; use a **greyscale** image | S49–50 |

---

## L21: Feature matching (★ basic SIFT; template matching limits are in 04)

| What | Formula / fact | Source |
|---|---|---|
| Template matching | slide template w × h over image W × H; result map **(W − w + 1) × (H − h + 1)**; `TM_SQDIFF` = Σ(T − I)², **best = min**; `TM_CCORR` = ΣT·I, best = max; `TM_CCOEFF_NORMED` ∈ [−1, 1], best = max | S3–8 |
| **Limitations** | **not scale invariant, not rotation invariant**, needs a well-formed template; also brightness (non-normalised), occlusion, cost | S6 |
| 3 matching problems | repeatable **detector**, distinctive **descriptor**, robust transformation estimate | S16–18 |
| Good features | **repeatability, saliency, compactness, locality** | S19 |
| Harris | `H = Σ w[[Ix², IxIy],[IxIy, Iy²]]`; eigenvalues: both small flat, one big edge, both big corner; `R = det − k·trace²` *(mine)*; rotation invariant, **not scale** invariant | S21–38 |
| Scale selection | scale-normalised Laplacian `σ²∇²G`; characteristic scale; disc radius r → **σ = r/√2** | S43–47 |
| **SIFT step 1** | scale-space extrema of **DoG** (≈ LoG) over octaves; a pixel is a candidate if it is larger/smaller than its **26 neighbours** (8 + 9 + 9) | S57–58 |
| **SIFT step 2** | keypoint localisation: refine position, drop **low contrast** (< 0.03; OpenCV 0.04) and **edge** responses (edgeThreshold 10) | S59 |
| **SIFT step 3** | orientation: **36-bin** histogram (10° each) of gradient directions; peak = orientation; extra keypoint for every peak ≥ **80%** | S60 |
| **SIFT step 4** | descriptor: 16 × 16 window → **4 × 4 cells × 8 bins = 128** values, normalised to unit length | S53, 61 |
| Matching | nearest neighbour (Euclidean); **ratio test d₁/d₂ < 0.8** (removes ~90% false, loses ~5% correct) | S50, 62 |
| OpenCV | `cv2.SIFT_create()`, `detectAndCompute(img, None)`; defaults nOctaveLayers 3, contrastThreshold 0.04, edgeThreshold 10, sigma 1.6 | S63–67 |

Why SIFT is invariant: **scale** (searches all scales, keypoint gets its own σ), **rotation** (descriptor
measured relative to the dominant orientation), **lighting** (gradients ignore +b; unit-length vector
ignores ×a), small deformations (histograms over cells).

---

## L22–L24: Deep learning and CNNs (★ softmax, CNN layers, fine-tuning)

| What | Formula / fact | Source |
|---|---|---|
| Perceptron | `y = f(w₁x₁ + … + wₙxₙ + b)`, step `f(z) = 1 if z > 0 else 0` | L22 S28 |
| One layer | `Y = WᵀX + B`, then the activation `A = f(WᵀX + B)` (L24: `y = Wx + b`, W is n × m) | L22 S45, L24 S52–53 |
| Parameters (dense) | weights = inputs × nodes, biases = nodes | L22 S44 |
| Sigmoid | `1/(1 + e⁻ˣ)`, range (0, 1); σ(0) = 0.5; vanishing gradient | L22 S53, L24 S43 |
| Tanh | range (−1, 1), zero-centred | L24 S44 |
| ReLU | `max(0, x)`; sparse, fast, no vanishing gradient for x > 0; "dead neurons" | L24 S42 |
| Leaky ReLU / ELU / GELU / SiLU / ReLU6 | `max(0.01x, x)` · `α(eˣ − 1)` for x < 0 · `≈ 0.5x(1 + tanh(√(2/π)(x + 0.044715x³)))` · `x·σ(x)` · `min(max(0, x), 6)` | L22 S53, L24 S45–47 |
| **Softmax** *(formula mine; deck: "probabilities that sum to 1")* | **`pᵢ = e^{zᵢ} / Σⱼ e^{zⱼ}`**; all pᵢ in (0, 1), Σ = 1; adding a constant to every z changes nothing; largest z → largest p | L22 S47–49, L24 S54 |
| Output layer | **softmax for multi-class** (n neurons for n classes); 1 neuron (sigmoid) for binary; 1 linear for regression | L22 S48–49 |
| Loss / cost | loss = one sample, cost = a set. MSE/RMSE regression; binary cross-entropy; **categorical cross-entropy `−Σ yᵢ ln pᵢ = −ln p_true`** *(formula mine)* | L22 S61–63 |
| Training loop | forward → loss → **backpropagation** (chain rule, from the output layer back) → gradient descent `w ← w − η ∂L/∂w` *(formula mine)* | L22 S59–70 |
| Batch / epoch | batches per epoch = **⌈N / batch⌉**; iterations = batches × epochs (1000, 128, 50 → 8 × 50 = 400) | L22 S71–74 |
| Data split | train / validation / test, typically 80 : 10 : 10; test used **once** at the end | L22 S55, 75–76 |
| **Conv output size** *(mine)* | **`⌊(N − K + 2P) / S⌋ + 1`** | L22 S79–81, L23 S24 |
| Conv parameters *(mine)* | `K × K × C_in × C_out + C_out`; filter depth = input depth; **number of filters = output depth** | L23 S19, 23 |
| Pooling | 2 × 2 stride 2 halves H and W; **no parameters**; max (strong features), average (smooth), **GAP** (one number per channel), adaptive (choose output size) | L24 S35–41 |
| Flatten | H × W × C → one vector of H·W·C | L23 S9, L24 S51 |
| CNN order | input → [conv → ReLU → pool] × n → flatten → FC → softmax. Conv + pool = **feature extraction**; FC + softmax = **classification** | L23 S3 |
| Receptive field | n stacked 3 × 3 (stride 1) see `2n + 1`: two 3 × 3 = 5 × 5 with 18C² vs 25C² weights *(count mine)* | L23 S21 |
| Conv types | depthwise (one kernel per channel, depth kept) · pointwise 1 × 1 (changes depth only) · depthwise separable = depthwise + pointwise (MobileNet; `K²C_in + C_in C_out`) · dilated (gaps, bigger receptive field, same weights) · transposed (upsamples) | L23 S27–37 |
| Why CNN | local patterns, **shared weights** (far fewer parameters, less overfitting), translation invariance (position, **not** rotation), feature hierarchy (edges → parts → objects) | L23 S14–20 |
| **Fine-tuning** | 1. take a model pre-trained on **ImageNet** (VGG, ResNet, Inception) 2. **freeze** early layers (generic edges, textures) 3. **add new layers** (head) for the new classes 4. train the head + last few layers with a **small learning rate** | L24 S56–60 |
| When | small data set, similar task, little compute; watch data size, task similarity, LR, data augmentation | L24 S56, 60 |
| Famous CNNs | AlexNet 2012 (5 conv + 3 FC, GPUs) · VGG 2014 (deep stack of 3 × 3) · GoogLeNet 2014 (Inception modules) · ResNet 2015 (skip connections) | L22 S83–86 |
| YOLO | one network, **one pass** over the whole image (vs a sliding window) | L24 S68 |

---

## Where the decks are loose (write the correct version, mention the slide in one line)

- **L14 S29**: SECAM's 4.25 and 4.41 MHz are SECAM's *two* subcarriers; PAL's is 4.43 MHz.
- **L16 S15** says the bilinear weight is "proportional to the distance"; it is the reverse (closer = bigger).
- **L16 S37** rotation-about-centre formula has slips (`+128`, wrong centre, sign flip). Use the one above.
- **L17 S10** writes Rᵢ ∩ R₁ and drops "adjacent" in the last condition.
- **L18 S27** says Otsu picks "the lowest point between the peaks". Otsu **maximises between-class variance**.
- **L19 S14**: the spectral clustering demo (gamma = 10) actually splits the circles left/right; a larger gamma is needed.
- **L20 S42** calls the rectangle sum an "Area"; it is a **sum of pixel values**.
- **L21 S5** "brightest spot = best match" is wrong for `TM_SQDIFF` (best = darkest/min).
- **L22 S80 / L23 S26**: three entries of the padded convolution output are wrong.
- **L23 S22**: Sobel product 2 × 80 = 160, so the sum is **315**, not 235.
- **L24 S38–39**: average pooling 1.25 shown as 1; GAP 4.5 shown as 4.
- **L23 S16–17**: CNNs are translation (position) invariant, **not** rotation invariant.
