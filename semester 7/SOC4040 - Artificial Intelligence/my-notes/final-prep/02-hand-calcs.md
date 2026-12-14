# Artificial Intelligence final: hand calculations

Wed 2026-12-16, 15:30. Exam-shaped problems with small numbers, one per calculable topic of weeks 7–13. Try each
one on paper first, then open the solution. Every number below was checked with Python. Formulas are in
[01-formula-sheet.md](01-formula-sheet.md).

Rounding: intermediate values are shown to 4 decimals, but the next step uses the unrounded value, so the last digit
can differ by 1 if you round as you go. That is fine on an exam.

Useful values: σ(0) = 0.5, σ(1) = 0.7311, σ(2) = 0.8808, σ(−1) = 0.2689, tanh(1) = 0.7616, tanh(2) = 0.9640,
e = 2.7183, e^0.5 = 1.6487, ln 2 = 0.6931, ln 3 = 1.0986, ln 1.5 = 0.4055.

---

## 7.1 Deep neural networks

### Problem 1. One backprop step on the deck's 2-2-1 network (sigmoid everywhere, MSE)

Network as on pages 16–23: `a1 = σ(x1·w11 + x2·w13 + b11)`, `a2 = σ(x1·w12 + x2·w14 + b12)`,
`ŷ = σ(a1·w21 + a2·w22 + b2)`, loss `L = (ŷ − y)²`.

Given: x1 = 1, x2 = 0.5, y = 1, learning rate α = 0.5,
w11 = 0.2, w12 = −0.3, w13 = 0.4, w14 = 0.1, b11 = 0, b12 = 0.1, w21 = 0.5, w22 = −0.4, b2 = 0.1.

(a) Forward pass: z1, z2, a1, a2, ŷ and L. (b) All nine gradients. (c) All nine updated parameters. (d) Does the loss
go down?

<details><summary>Solution</summary>

**(a) Forward**

```
z1 = 1·0.2 + 0.5·0.4 + 0      = 0.4        a1 = σ(0.4)   = 0.5987
z2 = 1·(−0.3) + 0.5·0.1 + 0.1 = −0.15      a2 = σ(−0.15) = 0.4626
zo = 0.5987·0.5 + 0.4626·(−0.4) + 0.1 = 0.2993 − 0.1850 + 0.1 = 0.2143
ŷ  = σ(0.2143) = 0.5534
L  = (0.5534 − 1)² = 0.1995
```

**(b) Gradients.** Output error signal:

```
∂L/∂ŷ  = 2(ŷ − y) = 2(0.5534 − 1) = −0.8933
σ′(zo) = ŷ(1 − ŷ) = 0.5534 · 0.4466 = 0.2472
δ      = −0.8933 · 0.2472 = −0.2208
```

Hidden error signals (through w21 and w22):

```
σ′(z1) = a1(1 − a1) = 0.2403        δ1 = δ · w21 · σ′(z1) = −0.2208 · 0.5 · 0.2403   = −0.02652
σ′(z2) = a2(1 − a2) = 0.2486        δ2 = δ · w22 · σ′(z2) = −0.2208 · (−0.4) · 0.2486 = +0.02195
```

| Parameter | Gradient | Value |
|---|---|---|
| w21 | δ·a1 | −0.1322 |
| w22 | δ·a2 | −0.1021 |
| b2 | δ | −0.2208 |
| w11 | δ1·x1 | −0.0265 |
| w13 | δ1·x2 | −0.0133 |
| b11 | δ1 | −0.0265 |
| w12 | δ2·x1 | +0.0220 |
| w14 | δ2·x2 | +0.0110 |
| b12 | δ2 | +0.0220 |

**(c) Update** `w := w − 0.5 · gradient`:

| w11 | w12 | w13 | w14 | b11 | b12 | w21 | w22 | b2 |
|---|---|---|---|---|---|---|---|---|
| 0.2133 | −0.3110 | 0.4066 | 0.0945 | 0.0133 | 0.0890 | 0.5661 | −0.3489 | 0.2104 |

**(d)** Forward again with the new weights: ŷ = 0.5973, L = 0.1622 < 0.1995. Yes. The target is 1, so every update
pushes ŷ up: w21 grows (a1 is positive), w22 becomes less negative.

Sign check you can do in your head: ŷ < y, so ∂L/∂ŷ < 0; every gradient of a weight on a positive path is negative,
and the weight grows. w12, w14, b12 feed a2, which reaches ŷ through the **negative** w22, so their gradients are
positive and they shrink.
</details>

### Problem 2. Same network, ReLU hidden layer, linear output (clean numbers)

`a = ReLU(z)`, `ŷ = a1·w21 + a2·w22 + b2` (no activation, regression), `L = (ŷ − y)²`.
x1 = 2, x2 = 1, y = 3, α = 0.05, w11 = 0.5, w12 = −1, w13 = 1, w14 = 0.5, all biases 0, w21 = 1, w22 = 2.

Compute ŷ, L, all gradients, the updated weights and the new loss.

<details><summary>Solution</summary>

```
z1 = 2·0.5 + 1·1 = 2        a1 = 2
z2 = 2·(−1) + 1·0.5 = −1.5  a2 = 0          (ReLU: dead for this input)
ŷ  = 2·1 + 0·2 + 0 = 2      L = (2 − 3)² = 1
δ  = 2(ŷ − y) · 1 = −2      (linear output: g′ = 1)
```

| Parameter | Gradient | New value (− 0.05 × grad) |
|---|---|---|
| w21 | δ·a1 = −4 | 1.2 |
| w22 | δ·a2 = 0 | 2 (unchanged) |
| b2 | δ = −2 | 0.1 |
| w11 | δ·w21·ReLU′(z1)·x1 = −2·1·1·2 = −4 | 0.7 |
| w13 | −2·1·1·1 = −2 | 1.1 |
| b11 | −2 | 0.1 |
| w12, w14, b12 | ReLU′(z2) = 0 → 0 | unchanged |

New forward: z1 = 2·0.7 + 1.1 + 0.1 = 2.6, ŷ = 2.6·1.2 + 0.1 = 3.22, L = 0.0484.

The a2 branch learns nothing this step, because ReLU′ = 0 for z2 < 0. That is the "dying ReLU" problem; Leaky ReLU
would pass a small gradient. (With α = 0.1 the step overshoots: ŷ = 4.68, L = 2.82. Too large a learning rate makes
the loss go up.)
</details>

### Problem 3. Losses and activations

(a) Three samples, labels y = (1, 0, 1), predicted probabilities ŷ = (0.9, 0.2, 0.6). Compute the BCE and the MSE.
(b) Fill in σ, tanh, ReLU, Leaky ReLU (slope 0.01) and ELU (α = 1) at z = −2, 0, 2.

<details><summary>Solution</summary>

(a) Per-sample BCE terms: −ln 0.9 = 0.1054, −ln(1 − 0.2) = 0.2231, −ln 0.6 = 0.5108.
**BCE = (0.1054 + 0.2231 + 0.5108)/3 = 0.2798.** MSE = (0.01 + 0.04 + 0.16)/3 = **0.07**.
The third sample (only 0.6 sure of the right answer) contributes most to BCE.

(b)

| z | σ | tanh | ReLU | Leaky ReLU | ELU |
|---|---|---|---|---|---|
| −2 | 0.1192 | −0.9640 | 0 | −0.02 | −0.8647 |
| 0 | 0.5 | 0 | 0 | 0 | 0 |
| 2 | 0.8808 | 0.9640 | 2 | 2 | 2 |

σ′(0) = 0.25 is the largest the sigmoid's derivative ever gets, so ten sigmoid layers multiply the gradient by at most
0.25¹⁰ ≈ 10⁻⁶: vanishing gradients.
</details>

---

## 9.1 CNN

### Problem 4. Output sizes and parameters of a 3-layer stack

Input 32×32×3 (RGB).
- Conv1: 8 filters, 5×5, stride 1, padding 0
- Conv2: 16 filters, 3×3, stride 1, padding 1
- Conv3: 32 filters, 4×4, stride 2, padding 0
- Max pool 3×3, stride 2
- Fully connected to 10 classes

(a) The output volume after each layer. (b) The parameters of each layer and the total. (c) Would Conv3 fit with a
3×3 filter, stride 2, padding 0? (d) How many weights would a fully connected layer need to map 32×32×3 to Conv1's
output volume?

<details><summary>Solution</summary>

| Layer | Output size | Volume | Parameters |
|---|---|---|---|
| Conv1 | (32 − 5 + 0)/1 + 1 = 28 | 28×28×8 | 5·5·3·8 + 8 = **608** |
| Conv2 | (28 − 3 + 2)/1 + 1 = 28 ("same" padding) | 28×28×16 | 3·3·8·16 + 16 = **1,168** |
| Conv3 | (28 − 4 + 0)/2 + 1 = 13 | 13×13×32 | 4·4·16·32 + 32 = **8,224** |
| Max pool | (13 − 3)/2 + 1 = 6 | 6×6×32 | **0** |
| FC | 6·6·32 = 1,152 inputs | 10 | 1,152·10 + 10 = **11,530** |
| **Total** | | | 10,000 (convs) + 11,530 = **21,530** |

(c) (28 − 3)/2 + 1 = 13.5, not a whole number: **doesn't fit**. (PyTorch would silently round down to 13.)

(d) 32·32·3 = 3,072 inputs, 28·28·8 = 6,272 outputs → 3,072 × 6,272 = **19,267,584** weights, against 600 for Conv1.
That is local connectivity plus weight sharing.

Note how the depth of each filter is the **previous layer's depth** (3, then 8, then 16), not the filter count of the
same layer.
</details>

### Problem 5. A convolution and pooling by hand

(a) Input X (4×4) and filter Kf (3×3), stride 1, no padding, bias b = 1. Compute the 2×2 output, then apply ReLU.

```
X:  1 2 0 1        Kf:  1 0 −1
    0 1 3 1             1 0 −1
    2 1 0 2             1 0 −1
    1 0 1 1
```

(b) Max pool and average pool (2×2, stride 2) of

```
3 1 2 0
4 8 1 5
0 2 7 6
1 3 2 9
```

<details><summary>Solution</summary>

(a) The filter is (left column sum) − (right column sum) of each 3×3 window.

```
top-left    window rows 1–3, cols 1–3: left 1+0+2 = 3, right 0+3+0 = 3 → 0
top-right   cols 2–4:                  left 2+1+1 = 4, right 1+1+2 = 4 → 0
bottom-left rows 2–4, cols 1–3:        left 0+2+1 = 3, right 3+0+1 = 4 → −1
bottom-right rows 2–4, cols 2–4:       left 1+1+0 = 2, right 1+2+1 = 4 → −2
```

Plus bias 1: **[[1, 1], [0, −1]]**. After ReLU: **[[1, 1], [0, 0]]**.
Output size check: (4 − 3)/1 + 1 = 2. With padding 1 the output would be 4×4.

(b) Windows: {3,1,4,8}, {2,0,1,5}, {0,2,1,3}, {7,6,2,9}.
Max pool **[[8, 5], [3, 9]]**, average pool **[[4, 2], [1.5, 6]]**. Output (4 − 2)/2 + 1 = 2, depth unchanged,
0 parameters.
</details>

---

## 9.2 Lightweight CNN

### Problem 6. Standard vs grouped vs depthwise separable

A layer takes 64 channels to 128 channels with 3×3 filters, stride 1, "same" padding, on a 56×56 feature map.

(a) Weights of a standard conv. (b) A grouped conv with g = 4. (c) A depthwise separable conv (depthwise + pointwise).
(d) The ratio separable/standard and the formula that predicts it. (e) Multiply-adds of (a) and (c).

<details><summary>Solution</summary>

```
(a) standard:  F²·C_in·C_out = 9·64·128            = 73,728      (+128 biases = 73,856)
(b) grouped:   F²·(C_in/g)·C_out = 9·16·128        = 18,432      (4× fewer)
(c) depthwise: F²·C_in = 9·64                      =    576
    pointwise: C_in·C_out = 64·128                 =  8,192
    separable total                                =  8,768      (with biases 64 + 128: 8,960)
(d) 8,768 / 73,728 = 0.119 → 8.4× fewer.   1/C_out + 1/F² = 1/128 + 1/9 = 0.0078 + 0.1111 = 0.119 ✓
(e) output positions 56·56 = 3,136
    standard  73,728 · 3,136 = 231,211,008 ≈ 231M multiply-adds
    separable  8,768 · 3,136 =  27,496,448 ≈ 27.5M
```

The deck's animation setting (7×7×8 input, 8 filters, 3×3, no biases): standard **576**, groups = 2 **288**,
depthwise **72**, depthwise separable 72 + 8·8 = **136**.
</details>

### Problem 7. BatchNorm by hand

One channel, a mini-batch of four values x = (2, 4, 6, 8), ε = 0, learned γ = 2, β = 1. Compute μ, σ², x̂ and y.

<details><summary>Solution</summary>

```
μ  = (2 + 4 + 6 + 8)/4 = 5
σ² = (9 + 1 + 1 + 9)/4 = 5            (divide by m, not m − 1)        √5 = 2.2361
x̂  = (−3, −1, 1, 3)/2.2361 = (−1.3416, −0.4472, 0.4472, 1.3416)      mean 0, variance 1
y  = 2·x̂ + 1 = (−1.6833, 0.1056, 1.8944, 3.6833)                     mean β = 1, std γ = 2
```

γ and β let the network undo the standardisation if that helps. A BatchNorm layer over 64 channels has 2·64 = 128
learned parameters (plus 128 running statistics that are not learned).
</details>

---

## 10.1 Object detection

### Problem 8. IoU

(a) Corner format (x₁, y₁, x₂, y₂): A = (1, 1, 5, 4), B = (3, 2, 7, 6). Is it a correct detection at threshold 0.5?
(b) Centre format (b_x, b_y, b_w, b_h): box 1 = (3, 3, 4, 4), box 2 = (4, 4, 4, 4).
(c) A = (0, 0, 4, 4), B = (1, 1, 3, 3) (B inside A).

<details><summary>Solution</summary>

(a) Intersection: x from max(1, 3) = 3 to min(5, 7) = 5 → 2; y from max(1, 2) = 2 to min(4, 6) = 4 → 2; area 4.
Areas: A = 4·3 = 12, B = 4·4 = 16. Union = 12 + 16 − 4 = 24. **IoU = 4/24 = 0.167 → not correct.**

(b) Convert to corners first: centre ± half the size. Box 1 = (1, 1, 5, 5), box 2 = (2, 2, 6, 6).
Intersection 3·3 = 9, union 16 + 16 − 9 = 23, **IoU = 9/23 = 0.391**.

(c) Intersection = B's area = 4, union = A's area = 16, **IoU = 0.25**, even though B is completely inside A.
</details>

### Problem 9. Non-max suppression

One class. Confidence threshold 0.6, IoU threshold 0.5. Boxes (x₁, y₁, x₂, y₂) and scores:

| Box | Coordinates | P_c |
|---|---|---|
| A | (10, 10, 50, 50) | 0.90 |
| B | (12, 12, 52, 52) | 0.75 |
| C | (30, 30, 70, 70) | 0.65 |
| D | (100, 100, 140, 150) | 0.85 |
| E | (105, 102, 145, 152) | 0.55 |
| F | (98, 96, 138, 146) | 0.70 |

Given IoU(A, C) = 0.143, IoU(B, C) = 0.178, and boxes in different corners have IoU 0. Compute IoU(A, B) and
IoU(D, F) yourself, then run NMS. Which boxes are kept?

<details><summary>Solution</summary>

IoU(A, B): intersection (12..50) × (12..50) = 38·38 = 1,444; union 1,600 + 1,600 − 1,444 = 1,756 → **0.822**.
IoU(D, F): x 100..138 = 38, y 100..146 = 46 → 1,748; D = 40·50 = 2,000, F = 40·50 = 2,000;
union 4,000 − 1,748 = 2,252 → **0.776**.

1. Drop P_c ≤ 0.6: **E (0.55) goes.** Sorted: A 0.90, D 0.85, B 0.75, F 0.70, C 0.65.
2. Take **A**. Discard boxes with IoU ≥ 0.5 against A: B (0.822) goes. D (0), F (0), C (0.143) stay.
3. Take **D**. F (0.776) goes. C (0) stays.
4. Take **C**. Nothing left.

**Kept: A, D, C.** C is a third object that only partly overlaps A, so it survives. With the deck's misprinted rule
(discard IoU ≤ 0.5) you would keep B and F, the duplicates, and throw away D and C: that is why the rule must be ≥.
</details>

### Problem 10. YOLO output, decoding, encoding, anchors

(a) Output volume for a 13×13 grid, 5 anchors and 20 classes (and 19×19, 5 anchors, 80 classes).
(b) Decode: cell corner (c_x, c_y) = (4, 6), anchor p_w = 1.5, p_h = 3, prediction t_x = 0, σ(t_y) = 0.75 (t_y = ln 3),
t_w = ln 2, t_h = 0.
(c) Encode: ground-truth box centre (2.3, 1.8), w = 2, h = 1, in the cell with corner (2, 1), anchor p_w = 1, p_h = 2.
(d) The object has size 2 × 1. Anchors 1×1, 2×1 (wide), 1×2 (tall), all centred on the object. Which anchor gets it?
(e) R-CNN: proposal centre (50, 40), w_p = 20, h_p = 10, regressor output d_x = 0.1, d_y = −0.2, d_w = ln 1.5,
d_h = 0. Final box?

<details><summary>Solution</summary>

(a) `S × S × A × (5 + C)` = 13 × 13 × 5 × 25 = 13 × 13 × 125 = **21,125 numbers**. 19×19×5×85 = 153,425.

(b) b_x = σ(0) + 4 = **4.5**, b_y = 0.75 + 6 = **6.75**, b_w = 1.5·e^(ln 2) = **3**, b_h = 3·e⁰ = **3**.
The σ keeps the centre inside its own cell (between 4 and 5, and 6 and 7).

(c) σ(t_x) = 2.3 − 2 = **0.3**, σ(t_y) = 1.8 − 1 = **0.8**, t_w = ln(2/1) = **0.693**, t_h = ln(1/2) = **−0.693**.

(d) Same centre, so intersection = min widths × min heights.
1×1: I = 1, U = 2 + 1 − 1 = 2 → 0.5. **2×1: identical → 1.0.** 1×2: I = 1, U = 2 + 2 − 1 = 3 → 0.333.
The wide anchor (anchor 2) gets the object; its target P_c = 1, the other two get P_c = 0.

(e) b_x = 50 + 0.1·20 = **52**, b_y = 40 − 0.2·10 = **38**, b_w = 20·1.5 = **30**, b_h = 10·1 = **10**.
Centre shifts are in units of the proposal's size; width and height scale on a log scale.
</details>

---

## 11.1 RNN, LSTM, GRU

### Problem 11. Two steps of a vanilla RNN

Hidden size 2, scalar input. `h_t = tanh(W_h h_{t−1} + W_x x_t)`, `y_t = W_y h_t`, h₀ = 0, no biases.

```
W_x = [1, −0.5]ᵀ     W_h = [[0.5, 0], [1, 0.5]]     W_y = [1, 2]       inputs x₁ = 1, x₂ = 2
```

Compute h₁, y₁, h₂, y₂.

<details><summary>Solution</summary>

```
t = 1: z₁ = W_h·0 + W_x·1 = (1, −0.5)          h₁ = tanh → (0.7616, −0.4621)
       y₁ = 1·0.7616 + 2·(−0.4621) = −0.1626
t = 2: W_h h₁ = (0.5·0.7616, 1·0.7616 + 0.5·(−0.4621)) = (0.3808, 0.5306)
       W_x x₂ = (2, −1)
       z₂ = (2.3808, −0.4694)                   h₂ = (0.9830, −0.4378)
       y₂ = 0.9830 + 2·(−0.4378) = 0.1075
```

The same W_x, W_h, W_y are used at both steps. h₂ depends on x₁ through h₁: that is the memory.

Scalar version to practise: W_x = 1, W_h = 0.8, inputs (1, 0, −1): h = 0.7616, 0.5436, −0.5118.
</details>

### Problem 12. Exploding and vanishing

The deck's toy RNN: only W_h matters. (a) 10 cells, W_h = 2: by how much is x₁ multiplied when it reaches the last
cell? (b) Same with W_h = 0.5. (c) 20 cells with W_h = 1.5 and with W_h = 0.9.

<details><summary>Solution</summary>

10 cells have 9 links between them, so the factor is W_h⁹ (the slides' "W_h^(number of cells)" is off by one).

(a) 2⁹ = **512** (exploding). (b) 0.5⁹ = **0.00195** (vanishing). (c) 1.5¹⁹ = **2,217**, 0.9¹⁹ = **0.135**.
Even 0.9, close to 1, loses 87% over 20 steps. In a real RNN each step also multiplies by tanh′ ≤ 1, which makes
vanishing even more likely. Fixes: gradient clipping (exploding), LSTM/GRU (vanishing).
</details>

### Problem 13. One LSTM step and one GRU step

(a) LSTM, one unit, c_{t−1} = 0.5. The pre-activations are: forget 1, input −1, output 0, candidate 2.
Compute f, i, o, g, c_t, h_t.
(b) GRU, one unit, h_{t−1} = 0.5, x_t = 0.4. Update-gate pre-activation 0, reset-gate pre-activation 2. Candidate:
`ĥ = tanh(1·x_t + 1·(r ⊙ h_{t−1}))`. Compute z, r, ĥ, h_t.

<details><summary>Solution</summary>

(a)

```
f = σ(1) = 0.7311    i = σ(−1) = 0.2689    o = σ(0) = 0.5    g = tanh(2) = 0.9640
c_t = f·c_{t−1} + i·g = 0.7311·0.5 + 0.2689·0.9640 = 0.3655 + 0.2593 = 0.6248
h_t = o·tanh(c_t) = 0.5·tanh(0.6248) = 0.5·0.5545 = 0.2772
```

73% of the old memory is kept, and 27% of the new candidate is written.

(b)

```
z = σ(0) = 0.5      r = σ(2) = 0.8808      r·h_{t−1} = 0.4404
ĥ = tanh(0.4 + 0.4404) = tanh(0.8404) = 0.6860
h_t = (1 − z)·h_{t−1} + z·ĥ = 0.5·0.5 + 0.5·0.6860 = 0.5930
```

With z = 0.9 instead: h_t = 0.1·0.5 + 0.9·0.686 = 0.6674, much closer to the candidate.
</details>

### Problem 14. Parameter count

Input size d = 10, hidden size h = 20. How many parameters in a vanilla RNN layer, a GRU layer and an LSTM layer
(one bias per block)?

<details><summary>Solution</summary>

One block = h·(h + d) + h = 20·30 + 20 = **620**. RNN 1 block = **620**, GRU 3 blocks = **1,860**, LSTM 4 blocks =
**2,480**. The Keras example (d = 128, h = 64): 12,352 / 37,056 / 49,408.
</details>

---

## 12 NLP intro

### Problem 15. Bag of words and TF-IDF on three documents

D1 = "deep learning is fun", D2 = "deep learning is hard", D3 = "learning is fun fun". Use `IDF = ln(N/df)`.

(a) The vocabulary (in order of first appearance) and the BoW vector of each document. (b) TF, IDF and TF-IDF.
(c) Which word is the most characteristic of each document?

<details><summary>Solution</summary>

(a) Vocabulary: [deep, learning, is, fun, hard].
D1 = [1, 1, 1, 1, 0], D2 = [1, 1, 1, 0, 1], D3 = [0, 1, 1, 2, 0].

(b) Every document has 4 terms, so TF = count/4.

| Word | df | IDF = ln(3/df) | TF D1 | TF D2 | TF D3 | TF-IDF D1 | TF-IDF D2 | TF-IDF D3 |
|---|---|---|---|---|---|---|---|---|
| deep | 2 | ln 1.5 = 0.4055 | 0.25 | 0.25 | 0 | 0.1014 | 0.1014 | 0 |
| learning | 3 | ln 1 = 0 | 0.25 | 0.25 | 0.25 | 0 | 0 | 0 |
| is | 3 | 0 | 0.25 | 0.25 | 0.25 | 0 | 0 | 0 |
| fun | 2 | 0.4055 | 0.25 | 0 | 0.5 | 0.1014 | 0 | **0.2027** |
| hard | 1 | ln 3 = 1.0986 | 0 | 0.25 | 0 | 0 | **0.2747** | 0 |

```
D1 = [0.1014, 0, 0, 0.1014, 0]
D2 = [0.1014, 0, 0, 0, 0.2747]
D3 = [0, 0, 0, 0.2027, 0]
```

(c) "learning" and "is" are in every document, so they get 0. D2's "hard" (only in D2) is the highest weight of all.
D3's "fun" is doubled by TF = 2/4. D1 ties between "deep" and "fun".

The deck's own example (D1 = "Hi, I love NLP", D2 = "I am learning NLP now"): Hi and love 0.25·0.69 = 0.1725 in D1;
am, learning, now 0.2·0.69 = 0.138 in D2; I and NLP 0.
</details>

---

## 12.2 Tokenization for LLMs

### Problem 16. BPE merges, encoding, and one WordPiece score

Corpus (word: count): hug 10, pug 5, pun 12, bun 4, hugs 5. Start from characters, no space marker.

(a) Run four BPE merges (weighted pair counts). (b) Encode "bugs" and "hun" with the merge list.
(c) WordPiece on the same corpus: unit counts, and the score of the first merge.

<details><summary>Solution</summary>

(a) Character counts: u 36, g 20, p 17, n 16, h 15, s 5, b 4.

| Merge | Pair counts (top ones) | Winner |
|---|---|---|
| 1 | u g = 10 + 5 + 5 = **20**, p u = 5 + 12 = 17, u n = 12 + 4 = 16, h u = 15 | **u g → ug** |
| 2 | u n = **16**, h ug = 15, p u = 12 (only "pun" now), p ug = 5, ug s = 5 | **u n → un** |
| 3 | h ug = **15**, p un = 12, p ug = 5, ug s = 5, b un = 4 | **h ug → hug** |
| 4 | p un = **12**, p ug = 5, hug s = 5, b un = 4 | **p un → pun** |

Corpus after 4 merges: `hug ×10, p ug ×5, pun ×12, b un ×4, hug s ×5`. Merge list: 1. u g, 2. u n, 3. h ug, 4. p un.
The vocabulary grew from 7 characters to 11.

(b) Replay the merges in order:
- "bugs": b u g s → rule 1 → b ug s → no other rule fits → **[b, ug, s]**.
- "hun": h u n → rule 1 doesn't apply → rule 2 → h un → rule 3 needs "ug" → **[h, un]**.

(c) WordPiece splits as h ##u ##g, p ##u ##g, p ##u ##n, b ##u ##n, h ##u ##g ##s.
Unit counts: h 15, p 17, b 4, ##u 36, ##g 20, ##n 16, ##s 5.

```
##g ##s : 5 / (20·5)   = 0.0500   ← winner
h ##u   : 15 / (15·36) = 0.0278
##u ##g : 20 / (36·20) = 0.0278   (BPE's choice, count 20)
p ##u, ##u ##n, b ##u : all 0.0278
```

WordPiece merges **##g ##s → ##gs** first: ##s only ever appears after ##g, while ##u appears everywhere and is
penalised. BPE picks the most frequent pair; WordPiece picks the pair whose parts rarely appear apart.
</details>

### Problem 17. Unigram segmentation

Token probabilities: h 0.10, u 0.20, g 0.15, s 0.15, hu 0.05, ug 0.10, gs 0.05, hug 0.15, ugs 0.05 (sum 1).
(a) List the segmentations of "hugs", their probabilities and costs (−ln P). Which does Viterbi pick?
(b) What share of the probability does the best one get (for α = 1 sampling)?

<details><summary>Solution</summary>

| Segmentation | P | −ln P | Share |
|---|---|---|---|
| **hug \| s** | 0.15·0.15 = **0.0225** | **3.794** | **66.0%** |
| h \| ugs | 0.10·0.05 = 0.0050 | 5.298 | 14.7% |
| hu \| gs | 0.05·0.05 = 0.0025 | 5.991 | 7.3% |
| h \| ug \| s | 0.10·0.10·0.15 = 0.0015 | 6.502 | 4.4% |
| hu \| g \| s | 0.05·0.15·0.15 = 0.001125 | 6.790 | 3.3% |
| h \| u \| gs | 0.10·0.20·0.05 = 0.0010 | 6.908 | 2.9% |
| h \| u \| g \| s | 0.10·0.20·0.15·0.15 = 0.00045 | 7.706 | 1.3% |

Sum = 0.034075. Viterbi picks **hug|s** (lowest cost). Costs add: −ln 0.15 + −ln 0.15 = 1.897 + 1.897 = 3.794.
More pieces usually means a higher cost, because every factor is below 1.
</details>

---

## 13 Transformers

### Problem 18. One attention row with three tokens

d_k = 4 (so √d_k = 2). Queries, keys and values:

```
q₁ = [1, 0, 1, 0]   q₂ = [0, 2, 0, 2]   q₃ = [1, 1, 1, 1]
k₁ = [1, 0, 1, 0]   k₂ = [0, 1, 0, 1]   k₃ = [1, 1, 0, 0]
v₁ = [1, 0]         v₂ = [0, 1]         v₃ = [2, 2]
```

(a) The output for token 1: scores, scaled scores, softmax weights, context vector.
(b) The output for token 2 with a **causal mask**.

<details><summary>Solution</summary>

(a)

```
scores   q₁·k₁ = 1+0+1+0 = 2     q₁·k₂ = 0     q₁·k₃ = 1+0+0+0 = 1
scaled   ÷ √4 = 2  →  (1, 0, 0.5)
exp      e¹ = 2.7183   e⁰ = 1   e^0.5 = 1.6487      sum = 5.3670
weights  (0.5065, 0.1863, 0.3072)                    adds to 1
output   0.5065·[1, 0] + 0.1863·[0, 1] + 0.3072·[2, 2] = [0.5065 + 0.6144, 0.1863 + 0.6144] = [1.1209, 0.8007]
```

(b) Token 2 may only see tokens 1 and 2 (score of token 3 set to −∞).

```
scores   q₂·k₁ = 0,  q₂·k₂ = 2+2 = 4   → scaled (0, 2),  token 3 → −∞
weights  e⁰ = 1, e² = 7.3891, e^−∞ = 0   → (0.1192, 0.8808, 0)
output   0.1192·[1, 0] + 0.8808·[0, 1] = [0.1192, 0.8808]
```

Without the mask token 2's weights would be (0.0900, 0.6652, 0.2447) and its output [0.5795, 1.1547]. Token 3's
scores are all 1 after scaling, so its weights are (1/3, 1/3, 1/3) and its output is the plain average [1, 1].
The full scaled score matrix QKᵀ/2 is [[1, 0, 0.5], [0, 2, 1], [1, 1, 1]].
</details>

### Problem 19. Why √d_k, and positional encoding values

(a) Softmax of the scores (16, 8, 0), and of the same scores divided by √64.
(b) Sinusoidal positional encoding with d = 4 for positions 0, 1, 2, 3. (c) Add PE(1) to the embedding
[0.5, 0.3, −0.8, 0.2].

<details><summary>Solution</summary>

(a) (16, 8, 0) → (0.9997, 0.0003, 0.0000), almost one-hot: the gradient through softmax is almost 0.
÷ 8 → (2, 1, 0) → (0.6652, 0.2447, 0.0900): soft, so every key still gets some gradient.

(b) Dimension 0, 1 use 10000^(0/4) = 1; dimensions 2, 3 use 10000^(2/4) = 100.

| pos | sin(pos) | cos(pos) | sin(pos/100) | cos(pos/100) |
|---|---|---|---|---|
| 0 | 0 | 1 | 0 | 1 |
| 1 | 0.8415 | 0.5403 | 0.0100 | 1.0000 |
| 2 | 0.9093 | −0.4161 | 0.0200 | 0.9998 |
| 3 | 0.1411 | −0.9900 | 0.0300 | 0.9996 |

(c) [0.5 + 0.8415, 0.3 + 0.5403, −0.8 + 0.0100, 0.2 + 1.0000] = **[1.3415, 0.8403, −0.7900, 1.2000]**.
The deck's page 18 example: [0.5, 0.3, −0.8] + [0.1, −0.2, 0.05] = [0.6, 0.1, −0.75].
</details>

---

## 13.2 GPT-2 training

### Problem 20. Cross-entropy and perplexity

(a) A training loss of 2.0: what is the perplexity? Loss 3.0? (b) Four positions where the model gives the true next
token probabilities 0.5, 0.2, 0.8, 0.1: the loss and the perplexity. (c) The expected first loss of an untrained
GPT-2 (V = 50,257) and of a model with V = 1,000. (d) Logits (2.0, 1.0, 0.1) over three tokens: the cross-entropy if
the true token is the first one, and if it is the third.

<details><summary>Solution</summary>

(a) e² = **7.39**, e³ = **20.1** (about 20 equally likely choices).

(b) −ln 0.5 = 0.6931, −ln 0.2 = 1.6094, −ln 0.8 = 0.2231, −ln 0.1 = 2.3026. Mean = **1.2071**. Perplexity
e^1.2071 = **3.34**.

(c) Uniform guessing gives p = 1/V for the true token: loss = **ln 50,257 = 10.82** (perplexity 50,257).
V = 1,000: ln 1,000 = **6.91**. The notebook's untrained model gives 10.99, close to 10.82.

(d) Softmax: e² = 7.389, e¹ = 2.718, e^0.1 = 1.105, sum 11.212 → (0.6590, 0.2424, 0.0986).
True = first: −ln 0.659 = **0.417**. True = third: −ln 0.0986 = **2.317**.
</details>

### Problem 21. LayerNorm by hand

x = (2, 4, 4, 6), γ = 1, β = 0, ε = 0. (Then x = (1, 2, 3, 6).)

<details><summary>Solution</summary>

μ = 16/4 = 4, σ² = (4 + 0 + 0 + 4)/4 = 2, √2 = 1.4142 → LN(x) = **(−1.4142, 0, 0, 1.4142)**.
x = (1, 2, 3, 6): μ = 3, σ² = 14/4 = 3.5 → **(−1.069, −0.535, 0, 1.604)**.

LayerNorm averages over **one token's features**; BatchNorm (Problem 7) averages one feature over **the batch**.
</details>

### Problem 22. GPT parameter pieces and shapes

A mini GPT: vocabulary V = 1,000, context 64, D = 128, 4 heads, 2 layers, feed-forward 4×, no Q/K/V bias, LayerNorm
with γ and β, no weight tying. Batch B = 4, T = 64.

(a) Head size. (b) Every parameter piece and the total. (c) The total with weight tying. (d) Shapes of Q, the heads,
the attention scores and the logits. (e) Check the GPT-2 small totals.

<details><summary>Solution</summary>

(a) 128 / 4 = **32**.

(b)

| Piece | Calculation | Count |
|---|---|---|
| Token embedding | 1,000 × 128 | 128,000 |
| Positional embedding | 64 × 128 | 8,192 |
| W_q, W_k, W_v | 3 × 128 × 128 | 49,152 |
| out_proj | 128 × 128 + 128 | 16,512 |
| Feed-forward | (128 × 512 + 512) + (512 × 128 + 128) | 131,712 |
| 2 LayerNorms | 2 × (128 + 128) | 512 |
| **One block** | | **197,888** |
| 2 blocks | | 395,776 |
| Final LayerNorm | 128 + 128 | 256 |
| Output head | 128 × 1,000 | 128,000 |
| **Total** | | **660,224** |

(c) 660,224 − 128,000 = **532,224**.

(d) Q = [4, 64, 128] → heads [4, 4, 64, 32] → scores [4, 4, 64, 64] (65,536 numbers) → merged [4, 64, 128] →
logits [4, 64, 1,000] → flattened for the loss [256, 1,000] with targets [256].

(e) GPT-2 small (D = 768, V = 50,257, context 1,024, 12 blocks): token 38,597,376 + positional 786,432 + 12 ×
7,085,568 + final LN 1,536 + head 38,597,376 = **163,009,536**; tied **124,412,160**. One block = 12D² + 10D.
</details>

### Problem 23. Sliding-window input/target pairs

Token IDs [10, 11, 12, 13, 14, 15, 16, 17, 18, 19], max_length 4, stride 2. Write every (input, target) pair as the
deck's loop `for i in range(0, len(ids) − max_length, stride)` makes them. How many predictions in total?

<details><summary>Solution</summary>

range(0, 6, 2) → i = 0, 2, 4.

| i | input | target |
|---|---|---|
| 0 | 10 11 12 13 | 11 12 13 14 |
| 2 | 12 13 14 15 | 13 14 15 16 |
| 4 | 14 15 16 17 | 15 16 17 18 |

3 windows × 4 = **12 predictions**. Stride 2 < max_length 4, so the windows overlap by 2. Target = input shifted left
by one; each target position is the token after the same input position.
</details>
