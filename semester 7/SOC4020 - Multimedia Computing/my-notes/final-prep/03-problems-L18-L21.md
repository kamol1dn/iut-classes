# Final practice: L18–L21 (thresholding, clustering, detection, Viola–Jones, SIFT)

Exam shape: a stem, then (a)(b)(c)… mixing "explain/compare" with a small calculation. Try each on paper
before opening the solution. Formulas: [01-formula-sheet.md](01-formula-sheet.md). Every number was
checked in Python (numpy / scipy). ★ = topic written on the professor's final-exam board.

Conventions: x = column (right), y = row (down), from 0 at the top-left. Binary images: 1 = object.

---

## Problem 1 ★: Global thresholding, the iterative method and Otsu (15 pts)

A 4 × 4 grey image:

```
 20   30  200  190
 25  130  210  180
 35   40  150  245
 30   90  170  195
```

(a) Use the **iterative (basic global) threshold** algorithm, starting from the mean. Show each
iteration (G1, G2, m1, m2, new T) until it converges.

(b) Write the **binary** image for the final T (1 = brighter than T).

(c) A 3-bit image (levels 0–7) has the histogram n = [2, 6, 5, 1, 1, 2, 7, 4] (N = 28). Use **Otsu's
method**: compute ω₀, μ₀, μ₁ and σ_b² = ω₀ω₁(μ₁ − μ₀)² for T = 2, 3 and 4 (class 0 = levels 0…T).
Which T does Otsu choose?

(d) What does Otsu maximise, and why is that the same as minimising the within-class variance? Is Otsu
"finding the valley"?

<details><summary>Solution</summary>

**(a)** Sum of all 16 pixels = 1940, mean **T₀ = 121.25**.

| Iter | T | G1 (> T) | m1 | G2 (≤ T) | m2 | new T = (m1 + m2)/2 |
|---|---|---|---|---|---|---|
| 1 | 121.25 | 130, 150, 170, 180, 190, 195, 200, 210, 245 (9 px, sum 1670) | 185.56 | 20, 25, 30, 30, 35, 40, 90 (7 px, sum 270) | 38.57 | **112.06** |
| 2 | 112.06 | same 9 pixels (nothing lies between 112 and 121) | 185.56 | same 7 | 38.57 | 112.06 → **converged** |

Final **T ≈ 112**.

**(b)**
```
0 0 1 1
0 1 1 1
0 0 1 1
0 0 1 1
```
(The 130 is object, the 90 is background.)

**(c)** P(i) = nᵢ/28. Global mean μt = Σ i·nᵢ / N = 103/28 = **3.679**.

| T | pixels in class 0 | ω₀ | μ₀ | μ₁ | σ_b² |
|---|---|---|---|---|---|
| 2 | 2 + 6 + 5 = 13 | 13/28 = 0.464 | (0·2 + 1·6 + 2·5)/13 = 16/13 = 1.231 | (103 − 16)/15 = 5.800 | 0.464 · 0.536 · 4.569² = **5.193** |
| 3 | 14 | 0.500 | 19/14 = 1.357 | 84/14 = 6.000 | 0.5 · 0.5 · 4.643² = **5.389** |
| 4 | 15 | 0.536 | 23/15 = 1.533 | 80/13 = 6.154 | 0.536 · 0.464 · 4.621² = **5.310** |

(The other T values give smaller σ_b²: T = 1 → 3.43, T = 5 → 4.67.) Otsu picks **T = 3** (levels 0–3 vs
4–7). Total variance σt² = 6.075, so η = 5.389/6.075 = 0.887.

**(d)** Otsu maximises the **between-class variance** σ_b² (how far apart the two class means are,
weighted by class sizes). The total variance σt² = σ_within² + σ_b² does not depend on T, so maximising
σ_b² is the same as **minimising the within-class variance** (S26–29). It does **not** search for the
valley (S27 says so, but that is loose): it works even when the histogram has no clear valley, and it
only lands near the valley for clean bimodal histograms.
</details>

---

## Problem 2 ★: Why adaptive thresholding (10 pts)

A page of text is half in shadow. Left 4 × 4 block: paper 200, ink 120. Right 4 × 4 block: paper 100,
ink 30.

```
200 200 200 200 | 100  30 100 100
200 120 120 200 | 100  30 100 100
200 120 120 200 | 100  30 100 100
200 200 200 200 | 100  30 100 100
```

(a) The iterative global method gives T = 145 for this image. Check this (one iteration from the mean
131.25). Write the binary result (1 = paper). What goes wrong?

(b) Now threshold each 4 × 4 block separately with `T = block mean − C`, C = 10. Compute both T values
and the result.

(c) Explain the two adaptive methods in the deck (sub-images, and `cv2.adaptiveThreshold`). What kind of
image needs them?

<details><summary>Solution</summary>

**(a)** Mean = (12·200 + 4·120 + 12·100 + 4·30)/32 = 4200/32 = 131.25. G1 (> 131.25) = the 12 lit-paper
pixels, m1 = 200. G2 = everything else (4·120 + 12·100 + 4·30 = 1800 over 20 pixels), m2 = 90.
T = (200 + 90)/2 = **145**; next iteration gives the same groups → converged.

```
1 1 1 1 0 0 0 0
1 0 0 1 0 0 0 0
1 0 0 1 0 0 0 0
1 1 1 1 0 0 0 0
```
The left half is correct, but **the whole shadowed half becomes "ink"**: shadowed paper (100) is darker
than lit ink (120), so no single global T can separate ink from paper on both sides. The histogram is
split by the **lighting**, not by the objects (intensity inhomogeneity, S9–16).

**(b)** Left block mean = (12·200 + 4·120)/16 = **180** → T = **170**: paper 200 → 1, ink 120 → 0 ✓.
Right block mean = (12·100 + 4·30)/16 = **82.5** → T = **72.5**: paper 100 → 1, ink 30 → 0 ✓.

```
1 1 1 1 1 0 1 1
1 0 0 1 1 0 1 1
1 0 0 1 1 0 1 1
1 1 1 1 1 0 1 1
```
Both halves are now right.

**(c)** **Sub-image method** (S18, Gonzalez): divide the image into sub-images and pick a threshold for
each (e.g. by the iterative method or Otsu). **`cv2.adaptiveThreshold`** (S17): for **every pixel**,
T = Gaussian-weighted (or plain) mean of its block × block neighbourhood minus a constant C; the block
size must be odd. Both are for **uneven illumination**: shadows, a lamp on one side, the sudoku photo on
S16–17. A global threshold works only when the lighting is uniform and the histogram is cleanly bimodal.
</details>

---

## Problem 3 ★: Agglomerative clustering and the dendrogram (15 pts)

Five 2-D points: A(1, 1), B(2, 1), C(5, 4), D(6, 5), E(6, 8).

(a) Compute the Euclidean distance matrix.

(b) Run agglomerative clustering with **single linkage**. List each merge and its distance, and draw the
dendrogram.

(c) Repeat with **complete linkage**. Which merge heights change?

(d) Cut each dendrogram to get **2 clusters**. Where would you cut to get 3 clusters?

(e) Give two advantages of hierarchical clustering over k-means and two disadvantages.

<details><summary>Solution</summary>

**(a)** d = √(Δx² + Δy²):

|   | A | B | C | D | E |
|---|---|---|---|---|---|
| A | 0 | 1.00 | 5.00 | 6.40 | 8.60 |
| B |   | 0 | 4.24 | 5.66 | 8.06 |
| C |   |   | 0 | 1.41 | 4.12 |
| D |   |   |   | 0 | 3.00 |
| E |   |   |   |   | 0 |

(e.g. BC = √(3² + 3²) = √18 = 4.24; CE = √(1 + 16) = √17 = 4.12.)

**(b) Single linkage** (cluster distance = **minimum** over pairs, S43):

| Step | Merge | Distance | Updated distances |
|---|---|---|---|
| 1 | A + B | **1.00** | {AB}–C = min(5, 4.24) = 4.24; {AB}–D = 5.66; {AB}–E = 8.06 |
| 2 | C + D | **1.41** | {AB}–{CD} = 4.24; {CD}–E = min(4.12, 3) = 3.00 |
| 3 | {CD} + E | **3.00** | {AB}–{CDE} = min(4.24, 8.06) = 4.24 |
| 4 | {AB} + {CDE} | **4.24** | done |

```
height
 4.24 |      ┌──────────┴──────────┐
      |      │                     │
 3.00 |      │               ┌─────┴────┐
      |      │               │          │
 1.41 |      │           ┌───┴───┐      │
 1.00 |  ┌───┴───┐       │       │      │
      |  A       B       C       D      E
```

**(c) Complete linkage** (**maximum** over pairs):

| Step | Merge | Distance |
|---|---|---|
| 1 | A + B | 1.00 |
| 2 | C + D | 1.41 |
| 3 | {CD} + E | max(CE 4.12, DE 3.00) = **4.12** |
| 4 | {AB} + {CDE} | max of all six cross pairs = AE = **8.60** |

Same merge order here, but the last two heights grow (3.00 → 4.12, 4.24 → 8.60): complete linkage
measures the farthest members, so clusters look farther apart. (Average linkage would give 3.56 and
6.33.) Single linkage tends to build long chains; complete linkage builds compact groups.

**(d)** 2 clusters: cut between the last two merges (single: between 3.00 and 4.24, e.g. at 4;
complete: between 4.12 and 8.60) → **{A, B} and {C, D, E}** in both. 3 clusters: cut between 1.41 and
the next merge (e.g. at height 2) → **{A, B}, {C, D}, {E}**. The number of clusters = the number of
vertical lines the horizontal cut crosses (S46–48).

**(e)** Advantages: no need to choose k beforehand (choose the cut afterwards); gives a whole **hierarchy**
(dendrogram) that can be read at any level; works with any distance and finds non-spherical shapes
(single linkage). Disadvantages: O(n²) distances (slow, memory-hungry for many points); a merge can never
be undone; single linkage chains, clusters can be unbalanced; you still choose where to cut (S59–60).
</details>

---

## Problem 4 ★: K-means by hand (15 pts)

Six 2-D points: A(1, 1), B(2, 1), C(1, 3), D(6, 5), E(7, 7), F(8, 6). k = 2, initial centres
c₁ = (1, 1), c₂ = (2, 1).

(a) Run k-means (Lloyd's algorithm). For each iteration give the assignments and the new centres, until
nothing changes. Use squared Euclidean distance.

(b) Compute the final within-cluster sum of squares (SSE).

(c) 1-D data 1, 2, 4, 7, 8, 12, 13, 15 with k = 2. Run k-means from centres (1, 2) and from (2, 15).
Compare the final SSE. What does this show?

(d) For colour image segmentation, what is the feature vector of a pixel, and why does adding (x, y)
change the result?

<details><summary>Solution</summary>

**(a)** Iteration 1, centres (1, 1) and (2, 1). Squared distances (to c₁, to c₂):
A (0, 1) → c₁; B (1, 0) → c₂; C (4, 5) → c₁; D (41, 32) → c₂; E (72, 61) → c₂; F (74, 61) → c₂.
Clusters {A, C} and {B, D, E, F}. New centres: c₁ = ((1+1)/2, (1+3)/2) = **(1, 2)**;
c₂ = ((2+6+7+8)/4, (1+5+7+6)/4) = **(5.75, 4.75)**.

Iteration 2: A (1, 36.6) → c₁; **B (2, 28.1) → c₁** (B switches); C (1, 25.6) → c₁; D (34, 0.13) → c₂;
E (61, 6.6) → c₂; F (65, 6.6) → c₂. Clusters {A, B, C} and {D, E, F}. New centres:
c₁ = (4/3, 5/3) = **(1.33, 1.67)**; c₂ = (21/3, 18/3) = **(7, 6)**.

Iteration 3: same assignments → centres don't move → **converged**.

**(b)** Cluster 1 around (1.33, 1.67): A 0.11 + 0.44 = 0.56; B 0.44 + 0.44 = 0.89; C 0.11 + 1.78 = 1.89
→ 3.33. Cluster 2 around (7, 6): D 1 + 1 = 2; E 0 + 1 = 1; F 1 + 0 = 1 → 4. **SSE = 7.33**.

**(c)** From (1, 2): iteration 1 gives {1} and {2, 4, 7, 8, 12, 13, 15} (mean 8.71); iteration 2 gives
**{1, 2, 4} and {7, 8, 12, 13, 15}**, centres **2.33 and 11**, which is stable. SSE = 4.67 + 46 = **50.67**.
From (2, 15): **{1, 2, 4, 7, 8} and {12, 13, 15}**, centres **4.4 and 13.33**, stable. SSE = 37.2 + 4.67 =
**41.87**.
Two different stable answers: **k-means only finds a local minimum and depends on the initial centres**
(L17 S51–53). In practice run it several times and keep the lowest SSE (`cv2.kmeans(..., attempts=10)`).

**(d)** Each pixel is a point in feature space: grey (1-D), (R, G, B) (3-D) or (R, G, B, x, y) (5-D).
Colour alone groups pixels of similar colour wherever they are, so segments are scattered and speckled
(really colour quantisation). Adding x, y makes nearby pixels prefer the same cluster, so segments
become **spatially coherent** regions. Scale the features so colour and position are comparable
(L17 S54–60).
</details>

---

## Problem 5 ★: Mean shift and spectral clustering (15 pts)

(a) 1-D points: 1, 2, 3, 4, 8, 9, 10, 20. Run mean shift with a **flat kernel of bandwidth h = 3**
(window = all points within distance 3). Start windows at 4, 8 and 20. Where does each stop? How many
clusters?

(b) Repeat with h = 6, starting at 4, 8 and 20. What changes, and what does this say about choosing h?

(c) Four points have the similarity matrix

```
S = | 0    0.9  0.2  0   |
    | 0.9  0    0.1  0   |
    | 0.2  0.1  0    0.8 |
    | 0    0    0.8  0   |
```
Compute the degree matrix D and the Laplacian L = D − S. Show that (1, 1, 1, 1) is an eigenvector with
eigenvalue 0.

(d) The second-smallest eigenvalue is 0.267 with eigenvector (0.47, 0.52, −0.40, −0.59). How does
spectral clustering split the points into 2 clusters? Which edges are cut?

(e) Why does spectral clustering separate two concentric rings when k-means cannot? Give one pro and one
con of mean shift.

<details><summary>Solution</summary>

**(a)** h = 3:
- Start 4: window [1, 7] → {1, 2, 3, 4}, mean **2.5**; window [−0.5, 5.5] → same points → stop at **2.5**.
- Start 8: window [5, 11] → {8, 9, 10}, mean **9**; window [6, 12] → same → stop at **9**.
- Start 20: window [17, 23] → {20} → stays at **20**.

Every point's window ends at one of the modes 2.5, 9, 20 → **3 clusters**: {1, 2, 3, 4}, {8, 9, 10}, {20}.

**(b)** h = 6:
- Start 4: [−2, 10] → {1, 2, 3, 4, 8, 9, 10}, mean 37/7 = **5.29**; [−0.7, 11.3] → same → stop.
- Start 8: [2, 14] → {2, 3, 4, 8, 9, 10}, mean 6; [0, 12] → all 7 → 5.29 → stop at **5.29**.
- Start 20: [14, 26] → {20} → **20**.

Only **2 clusters**: {1 … 10} and {20}. The bandwidth plays the role of k: **small h → many clusters
(over-segmentation), large h → few**. You choose h instead of k, and the number of clusters comes out of
the data (S3–8).

**(c)** Row sums: D = diag(1.1, 1.0, 1.1, 0.8).
```
L = D − S = |  1.1  −0.9  −0.2   0   |
            | −0.9   1.0  −0.1   0   |
            | −0.2  −0.1   1.1  −0.8 |
            |  0     0    −0.8   0.8 |
```
Every row of L sums to 0 (diagonal = row sum of S), so L·(1, 1, 1, 1)ᵀ = (0, 0, 0, 0)ᵀ = 0·(1, 1, 1, 1)ᵀ.
The constant vector is always an eigenvector with eigenvalue 0, which is why it cannot split anything.

**(d)** Look at the **signs** of the second eigenvector (the Fiedler vector): + + − − → clusters
**{1, 2}** and **{3, 4}**. (For k = 2 the full method puts each point's row (v₁, v₂) through k-means and
gets the same split.) The cut edges are 1–3 (0.2) and 2–3 (0.1): total cut weight 0.3, the cheapest way
to cut the graph in two. A small second eigenvalue (0.267) means the graph almost falls apart there.

**(e)** k-means assigns each point to the nearest **centre**, so it can only produce convex, blob-shaped
clusters; for two rings it cuts both rings in half (left/right). Spectral clustering works on the
**similarity graph**: neighbouring points on the same ring are strongly connected, the rings are weakly
connected, so the cheapest cut separates the rings. It is good for **non-convex** shapes (S9, 13–14)
(with a small enough σ).
Mean shift pros: no k needed, any number and shape of clusters, robust to outliers. Cons: you must
choose the bandwidth, and it is slow / poor in high dimensions (S7–8).
</details>

---

## Problem 6 ★: Contours, skin detection, detection vs recognition (10 pts)

(a) A binary image (1 = object):

```
      x=0 1 2 3 4 5
y=0     0 0 0 0 0 0
y=1     0 1 1 1 0 0
y=2     0 1 1 1 1 0
y=3     0 1 1 1 1 0
y=4     0 0 1 1 0 0
y=5     0 0 0 0 0 0
```
Compute the moments m00, m10, m01 and the centroid (cx, cy). How many pixels lie on the contour (have a
4-neighbour that is background)?

(b) Describe the steps from a colour photo to a list of objects with area and centroid, using OpenCV
function names. What do `RETR_TREE` and `CHAIN_APPROX_SIMPLE` mean?

(c) The deck's skin rule is `S > 40 AND H ≤ 15` (OpenCV HSV, H 0–179). Classify the pixels (H, S):
(10, 120), (12, 30), (25, 150), (5, 200), (170, 140). Why are two filters combined?

(d) Explain the difference between face **detection** and face **recognition**, and the basic sliding
window detection scheme.

<details><summary>Solution</summary>

**(a)** m00 = number of object pixels = 3 + 4 + 4 + 2 = **13**.
m10 = Σx = (1+2+3) + (1+2+3+4) + (1+2+3+4) + (2+3) = 6 + 10 + 10 + 5 = **31**.
m01 = Σy = 1·3 + 2·4 + 3·4 + 4·2 = 3 + 8 + 12 + 8 = **31**.
Centroid cx = m10/m00 = 31/13 = **2.38**, cy = m01/m00 = 31/13 = **2.38**.
Interior pixels (all four neighbours = 1): (x2, y2), (x3, y2), (x2, y3), (x3, y3) → 4; so **9 contour
pixels**. (`cv2.contourArea` uses the polygon through the boundary pixel centres, so it reports less
than 13.)

**(b)** `cv2.imread` → `cvtColor` to grey (or HSV) → blur (`GaussianBlur`) → **threshold** (`threshold`,
Otsu, or `adaptiveThreshold`, or a colour rule) → optional morphology (erode/dilate) →
`findContours(binary, RETR_TREE, CHAIN_APPROX_SIMPLE)` → for each contour: `contourArea(c)` (skip small
ones), `arcLength(c, True)` (perimeter), `moments(c)` → centroid m10/m00, m01/m00 → `drawContours`.
`RETR_TREE` keeps the full nesting (outer contours and the holes inside them);
`CHAIN_APPROX_SIMPLE` stores only the end points of straight runs instead of every boundary pixel (S27–31).

**(c)** (10, 120) → **skin** (S 120 > 40, H 10 ≤ 15). (12, 30) → no (S too low: grey/white).
(25, 150) → no (hue too yellow). (5, 200) → **skin**. (170, 140) → no: pinkish red wraps round to
H ≈ 170–179, which the rule drops (lips, red clothes).
No single threshold works for all skin tones and backgrounds: the saturation filter removes greys,
whites, teeth and eye whites; the hue filter keeps reds/oranges. ANDing them ("composite filtering")
is stricter than either (S18–22). Hair and beige walls still pass: hue alone cannot tell skin from hair.

**(d)** **Detection**: is there a face in the image, and **where** (a bounding box)? **Recognition /
identification**: **whose** face is it (Jane or Erik)? Detection comes first; recognition runs on the
detected face (S43–45). Basic scheme (S49): train a face / non-face classifier offline on labelled
examples; at test time **slide a window over every location and at several scales**, extract a feature
vector from each window and classify it. It is hard because the "non-face" class is everything else, so
the false-positive rate per window must be tiny (S47–48).
</details>

---

## Problem 7 ★: Integral image and Haar features (15 pts)

```
I =  3  1  4  1
     5  9  2  6
     5  3  5  8
     9  7  9  3
```

(a) Compute the integral image II. Check one entry with the one-pass formula
`II(y,x) = I(y,x) + II(y−1,x) + II(y,x−1) − II(y−1,x−1)`.

(b) Using **only four values of II**, compute the sum of the 2 × 2 block at rows 1–2, columns 1–2. Check
it directly.

(c) A two-rectangle (edge) Haar feature covers rows 1–3: the **white** rectangle is columns 0–1 and the
**black** rectangle is columns 2–3. Compute the feature value with the integral image.

(d) A horizontal two-rectangle feature over the whole image: white = rows 0–1, black = rows 2–3.
Compute its value. What kind of face structure does such a feature respond to?

(e) How many look-ups and operations does a rectangle sum cost, and why does that make Viola–Jones
fast? Name the other three ingredients of Viola–Jones and what each contributes.

<details><summary>Solution</summary>

**(a)** II(y, x) = sum of everything above and to the left, inclusive. Row by row (running sums of the
rows, then add the row above):

```
II =  3   4   8   9
      8  18  24  31
     13  26  37  52
     22  42  62  80
```
Check II(2,2) = I(2,2) + II(1,2) + II(2,1) − II(1,1) = 5 + 24 + 26 − 18 = **37** ✓.
II(3,3) = 80 = sum of the whole image ✓.

**(b)** Block rows 1–2, cols 1–2: D = II(2,2) = 37 (bottom-right), B = II(0,2) = 8 (above the top-right),
C = II(2,0) = 13 (left of the bottom-left), A = II(0,0) = 3 (diagonally above-left).
Sum = D − B − C + A = 37 − 8 − 13 + 3 = **19**. Direct: 9 + 2 + 3 + 5 = 19 ✓.

**(c)** White (rows 1–3, cols 0–1): II(3,1) − II(0,1) = 42 − 4 = **38** (no column to the left, so C = A = 0).
Black (rows 1–3, cols 2–3): II(3,3) − II(0,3) − II(3,1) + II(0,1) = 80 − 9 − 42 + 4 = **33**.
Feature value = white − black = 38 − 33 = **5** (direct: 5+9+5+3+9+7 = 38; 2+6+5+8+9+3 = 33 ✓).
The two rectangles share the corners II(0,1) and II(3,1): 6 distinct look-ups, 7 operations (S46).

**(d)** White rows 0–1 = II(1,3) = **31**; black rows 2–3 = II(3,3) − II(1,3) = 80 − 31 = **49**.
Value = 31 − 49 = **−18**. A horizontal light/dark pair responds to horizontal brightness edges, e.g.
**the eye region is darker than the cheeks below it** (the first feature OpenCV's face cascade picks,
S53). If the value passes the learned threshold, the feature is "present".

**(e)** Any rectangle, of any size: **4 look-ups and 3 additions/subtractions** (S40, 45); building II
costs one pass over the image. So thousands of features per window, at every position and scale, are
affordable. Other ingredients: **Haar features** (simple rectangle contrasts), **AdaBoost** (picks the
few useful features out of thousands and weights them into a strong classifier), and the **cascade**
(cheap early stages reject most non-face windows at once; only face-like windows reach the expensive
later stages) (S39).
</details>

---

## Problem 8 ★: TP, FP, FN, TN, accuracy and the ROC (15 pts)

A face detector is tested on 1000 windows: 60 contain a face, 940 do not. It finds 51 of the faces and
puts 19 boxes on non-faces.

(a) Fill in the confusion matrix (TP, FN, FP, TN).

(b) Compute TPR (recall), FPR, PPV (precision), accuracy and F1.

(c) A lazy "detector" that always says "no face" has what accuracy? What does this tell you about
accuracy as a measure for detection?

(d) A second detector has TP = 57, FN = 3, FP = 60, TN = 880. Compute its TPR, FPR, precision and
accuracy. Plot both as points on an ROC graph. Which is better for a phone camera's face focus, and
which for a security system that must not miss anyone?

(e) A cascade has 10 stages, each with detection rate 0.99 and false-positive rate 0.4. What are the
overall detection and false-positive rates?

<details><summary>Solution</summary>

**(a)** TP = 51 (faces found), **FN = 60 − 51 = 9** (faces missed), FP = 19 (false boxes),
**TN = 940 − 19 = 921** (non-faces correctly ignored).

|  | predicted face | predicted non-face | total |
|---|---|---|---|
| actual face | TP = 51 | FN = 9 | P = 60 |
| actual non-face | FP = 19 | TN = 921 | N = 940 |

**(b)**
- TPR = TP/(TP + FN) = 51/60 = **0.850**
- FPR = FP/(FP + TN) = 19/940 = **0.0202**
- PPV = TP/(TP + FP) = 51/70 = **0.729**
- ACC = (TP + TN)/total = 972/1000 = **0.972**
- F1 = 2·P·R/(P + R) = 2·0.729·0.850/(0.729 + 0.850) = **0.785** (= 2TP/(2TP + FP + FN) = 102/130)

**(c)** Always "no": TP = 0, TN = 940 → accuracy = **0.94**, almost as high as the real detector, yet it
finds no faces (TPR = 0). With very unbalanced classes (most windows are not faces) **accuracy is
misleading**; report TPR and FPR (ROC) or precision and recall instead.

**(d)** Detector B: TPR = 57/60 = **0.95**, FPR = 60/940 = **0.064**, precision = 57/117 = **0.487**,
accuracy = 937/1000 = **0.937** (F1 0.644).
ROC points (x = FPR, y = TPR): A = (0.020, 0.85), B = (0.064, 0.95). Neither dominates: B finds more
faces but raises 3× as many false alarms. Phone camera focus: **A** (a false box is annoying, a missed
face just means default focus). Security: **B** (missing a person is worse than a false alarm). On one
detector these are two thresholds (e.g. two `minNeighbors` values) on the same ROC curve; to compare
whole detectors use the **area under the curve**.

**(e)** A window must pass every stage, so rates multiply:
D = 0.99¹⁰ = **0.904**; F = 0.4¹⁰ = **1.05 × 10⁻⁴** (about 1 false window in 10 000). Each stage is weak,
the chain is strict. (OpenCV default: 0.995²⁰ ≈ 0.90 and 0.5²⁰ ≈ 10⁻⁶.)
</details>

---

## Problem 9 ★: Basic SIFT (15 pts)

(a) List the four steps of SIFT and say in one sentence what each does.

(b) Explain why SIFT features are invariant to **scale**, to **rotation** and to **brightness changes**.
Why is the Harris corner detector not scale invariant?

(c) Explain where each number comes from: 128, 36, 26, 0.03, 80%.

(d) A keypoint in image 1 is compared with all keypoints of image 2. For four keypoints the nearest and
second-nearest descriptor distances (d₁, d₂) are: (120, 400), (300, 330), (80, 95), (150, 250). Which
matches does the ratio test (threshold 0.8) keep? Why is (80, 95) rejected although it has the smallest
distance?

(e) A dark disc has radius 6 pixels. At which σ does the scale-normalised Laplacian respond most
strongly?

<details><summary>Solution</summary>

**(a)** (S56–62)
1. **Scale-space extrema detection**: blur the image with increasing σ, subtract neighbours to get
   **Difference-of-Gaussians** (a cheap approximation of the Laplacian of Gaussian), repeat on half-size
   images (octaves); keep pixels that are larger or smaller than all **26 neighbours** in space and scale.
2. **Keypoint localisation**: refine each candidate's position and scale; reject **low-contrast** points
   and points lying on **edges**.
3. **Orientation assignment**: histogram the gradient directions around the keypoint (36 bins); the
   highest peak is the keypoint's orientation.
4. **Keypoint descriptor**: 16 × 16 window around it, split into 4 × 4 cells, an 8-bin orientation
   histogram per cell → 128 numbers, normalised to unit length.

(Matching by nearest neighbour + ratio test is a separate step after SIFT.)

**(b)** **Scale**: the detector searches all scales (the DoG pyramid) and gives every keypoint its own
characteristic scale σ; the descriptor window is sized by that σ, so a bigger object gives the same
descriptor computed over a bigger window. **Rotation**: the descriptor is computed **relative to the
keypoint's dominant orientation**, so rotating the image rotates the reference direction too.
**Brightness**: it uses gradients, which ignore an added constant (I + b), and the descriptor is
normalised to unit length, which removes a contrast factor (a·I). Small shifts and deformations are
tolerated because each cell is a histogram.
**Harris** uses a fixed-size window: zoom in on a corner and every small window sees only a gently
curving edge, so the corner is classified as an edge (S37). It is rotation invariant but **not scale**
invariant.

**(c)** **128** = 4 × 4 cells × 8 orientation bins. **36** = orientation bins of 10° each (360°).
**26** = neighbours in the DoG scale space: 8 in the same image + 9 in the scale above + 9 below.
**0.03** = contrast threshold for rejecting weak extrema (Lowe; OpenCV's contrastThreshold = 0.04).
**80%** = any orientation peak ≥ 80% of the highest creates an extra keypoint with that orientation.

**(d)** Ratio d₁/d₂: 120/400 = 0.30 ✓ keep; 300/330 = 0.91 ✗; 80/95 = 0.84 ✗; 150/250 = 0.60 ✓ keep.
**Kept: the first and the last.** (80, 95) is rejected because the second-best candidate is almost as
close: the match is **ambiguous** (e.g. a repeated pattern such as windows on a building), so it is
likely wrong. The ratio test removes about 90% of false matches while losing only about 5% of correct
ones (S62).

**(e)** **σ = r/√2 = 6/√2 = 4.24** (S45): the Laplacian's zero ring then lies on the disc's edge. This σ
is the blob's characteristic scale.
</details>

---

## Which of these are most likely 10-pointers

1. **Integral image + rectangle sum + Haar value** on a 4 × 4 or 5 × 5 grid: Problem 7.
2. **Confusion matrix → TPR, FPR, precision, accuracy**: Problem 8.
3. **Agglomerative clustering with a dendrogram** (single vs complete): Problem 3.
4. **K-means iterations** and the local-minimum point: Problem 4.
5. **Iterative / Otsu threshold** on a small image or histogram, and why adaptive: Problems 1–2.
6. **SIFT steps and invariances** (explain question): Problem 9.
