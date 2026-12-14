# Artificial Intelligence final: formula sheet

Wed 2026-12-16, 15:30. Weeks 7–13 (7.1 DNN → 13.2 GPT-2 training).

The professor withheld some formulas at the midterm, so **everything here is to be memorised**. Each line says
what every symbol means. Worked numbers for each formula are in [02-hand-calcs.md](02-hand-calcs.md), and the
"explain / compare" answers are in [03-open-questions.md](03-open-questions.md). The full working is in the
[lecture summaries](../../lectures/summaries/).

Notation used throughout: `σ` = sigmoid, `⊙` = element-by-element product, `ln` = natural log, `[a; b]` = the
two vectors stacked into one.

---

## 7.1 Deep neural networks

| Formula | Symbols |
|---|---|
| Neuron: `ŷ = g(w₀ + Σᵢ xᵢwᵢ)`, or `z = w₀ + Σ xᵢwᵢ`, `ŷ = g(z)` | `xᵢ` inputs, `wᵢ` weights, `w₀` bias, `z` pre-activation, `g` non-linear activation |
| Layer in matrix form: `z = W x + b`, `a = g(z)` | one row of `W` per neuron of the layer |
| **BCE**: `J(W) = −(1/m) Σᵢ [ yᵢ ln ŷᵢ + (1 − yᵢ) ln(1 − ŷᵢ) ]` | `m` samples, `yᵢ ∈ {0, 1}`, `ŷᵢ ∈ (0, 1)`. Use with a **sigmoid output** (classification). Both terms are inside the sum |
| **MSE**: `J(W) = (1/m) Σᵢ (ŷᵢ − yᵢ)²` | Use with a **linear output** (regression). The deck's per-sample version is `L = (ŷ − y)²` |
| **Gradient descent**: `W := W − α · ∂J/∂W` | `α` learning rate. Algorithm: random init → loop {compute gradient, update} until convergence → return weights |
| **Chain rule (backprop)**: `∂L/∂w = ∂L/∂ŷ · ∂ŷ/∂z · ∂z/∂w` | applied from the output back towards the input |

**The 2-2-1 network** (deck names): `w11: x₁→a₁`, `w12: x₁→a₂`, `w13: x₂→a₁`, `w14: x₂→a₂`, `w21: a₁→ŷ`,
`w22: a₂→ŷ`, biases `b11, b12, b2`. Nine parameters.

```
z1 = x1·w11 + x2·w13 + b11        a1 = g(z1)
z2 = x1·w12 + x2·w14 + b12        a2 = g(z2)          (page 18 misprints x2·w12 here)
zo = a1·w21 + a2·w22 + b2         ŷ  = g(zo)
L  = (ŷ − y)²                     ∂L/∂ŷ = 2(ŷ − y)

δ  = ∂L/∂zo = 2(ŷ − y) · g′(zo)                    (g′(zo) = 1 if the output is linear)
∂L/∂w21 = δ·a1     ∂L/∂w22 = δ·a2     ∂L/∂b2 = δ
δ1 = δ · w21 · g′(z1)      ∂L/∂w11 = δ1·x1    ∂L/∂w13 = δ1·x2    ∂L/∂b11 = δ1
δ2 = δ · w22 · g′(z2)      ∂L/∂w12 = δ2·x1    ∂L/∂w14 = δ2·x2    ∂L/∂b12 = δ2
```

Rule of thumb: **a weight's gradient = (error signal arriving at its neuron) × (the input that weight multiplies)**.

**Activations**

| Name | Formula | Range | Derivative |
|---|---|---|---|
| Sigmoid | `σ(z) = 1 / (1 + e⁻ᶻ)` | (0, 1), σ(0) = 0.5 | `σ(1 − σ)`, at most **0.25** |
| Tanh | `(eᶻ − e⁻ᶻ)/(eᶻ + e⁻ᶻ)` | (−1, 1), zero-centred | `1 − tanh²`, at most 1 |
| ReLU | `max(0, z)` | [0, ∞) | 1 for z > 0, 0 for z < 0 ("dead" units) |
| Leaky ReLU | `max(0.1z, z)` on the slide (PyTorch default slope 0.01) | (−∞, ∞) | 1 or the small slope |
| ELU | `z` if z > 0, `α(eᶻ − 1)` if z ≤ 0 | (−α, ∞) | smooth |
| SELU | `λ · ELU` with fixed `α ≈ 1.6733`, `λ ≈ 1.0507` | self-normalising | |

Without a non-linear `g`, any stack of layers collapses into one linear map.

---

## 9.1 Convolutional neural networks

| Formula | Symbols |
|---|---|
| **Conv output size**: `W₂ = (W₁ − F + 2P)/S + 1`, `H₂` the same, depth = `K` | `W₁` input width, `F` filter size, `P` zero padding, `S` stride, `K` number of filters |
| **Conv parameters**: `F²·C·K + K` | `C` input depth (every filter spans the full depth), `+K` one bias per filter |
| "Same" padding (stride 1): `P = (F − 1)/2` | F = 3 → P = 1, F = 5 → P = 2, F = 7 → P = 3 |
| **Pool output size**: `W₂ = (W₁ − F)/S + 1`, depth unchanged | pooling usually has no padding |
| Pool parameters: **0** | max = largest in each window, average = mean |
| One conv output: `wᵀx + b` | a dot product of the filter with one F × F × C patch (5×5×3 → 75 numbers) |
| Batch shapes: in `N × C_in × H × W`, out `N × C_out × H′ × W′`, weights `C_out × C_in × K_h × K_w` | PyTorch order |

If `(W₁ − F + 2P)/S + 1` is not a whole number, the setting **doesn't fit** (7×7, F = 3, S = 3 → 2.33).

Anchor numbers: 32×32×3, ten 5×5 filters, S 1, P 2 → **32×32×10, 760 parameters**. AlexNet conv1: 227, F 11,
S 4 → 55×55×96, 34,944 parameters. LeNet-5: 32 → 28 → 14 → 10 → 5 (16·5·5 = 400 into the 120-unit layer).

---

## 9.2 Lightweight CNN

`F` filter size, `C_in`/`C_out` channels, `g` groups. Weights only; add `C_out` biases for each conv.

| Layer | Parameters | What each filter sees |
|---|---|---|
| Standard (g = 1) | `F²·C_in·C_out` | all `C_in` channels |
| Grouped | `F²·(C_in/g)·C_out` (g times fewer) | only its group's `C_in/g` channels |
| Depthwise (g = C_in) | `F²·C_in` (C_out = C_in) | one channel |
| **Depthwise separable** | `F²·C_in + C_in·C_out` | depthwise F × F, then pointwise 1 × 1 × C_in |

- **Ratio** separable / standard = `1/C_out + 1/F²` ≈ 1/9 for 3 × 3 and many channels (**8–9× cheaper**).
- **Multiply-adds** = parameters (weights) × `H_out · W_out` for each layer type.

**BatchNorm** (per channel, over a mini-batch B):

```
μ_B  = (1/m) Σ xᵢ                     batch mean (for conv layers: over N, H and W)
σ²_B = (1/m) Σ (xᵢ − μ_B)²             batch variance
x̂ᵢ   = (xᵢ − μ_B) / √(σ²_B + ε)         ε (e.g. 1e-5) avoids division by zero
yᵢ   = γ·x̂ᵢ + β                         γ (scale), β (shift) learned: 2 per channel
```

At test time it uses **running averages** of μ and σ² from training (`model.eval()`).

ImageNet top-5 error: AlexNet **16.4%** (2012) → GoogLeNet/VGG 6.7% (2014) → human **~5%** → ResNet **3.6%** (2015).

---

## 10.1 Object detection

| Formula | Symbols |
|---|---|
| Target `y = [P_c, b_x, b_y, b_h, b_w, c₁, c₂, c₃]` | `P_c` object present (1/0), `(b_x, b_y)` box **centre**, `b_h, b_w` height and width (image from (0,0) to (1,1)), `cᵢ` class one-hot |
| Loss: if `P_c = 1`: `Σᵢ (ŷᵢ − yᵢ)²` over all 8; if `P_c = 0`: `(ŷ₁ − y₁)²` only | the other 7 are "don't care". In practice: log loss for `P_c`, MSE for the box, softmax CE for the classes |
| **IoU** = area of intersection / area of union | union = A + B − intersection. "Correct" if IoU ≥ 0.5 |
| Intersection of corner boxes: `w = min(x₂) − max(x₁)`, `h = min(y₂) − max(y₁)`, clipped at 0 | `(x₁, y₁)` top-left, `(x₂, y₂)` bottom-right |
| **YOLO output**: `S × S × A × (5 + C)` | S × S grid, A anchors per cell, C classes, 5 = P_c + 4 box numbers. 3×3, 2 anchors, 3 classes → 3×3×2×8 |
| **YOLO decode**: `b_x = σ(t_x) + c_x`, `b_y = σ(t_y) + c_y`, `b_w = p_w·e^(t_w)`, `b_h = p_h·e^(t_h)` | `(c_x, c_y)` the cell's top-left corner, `(p_w, p_h)` the anchor's size, all in grid units |
| **YOLO encode**: `σ(t_x) = b_x − c_x`, `σ(t_y) = b_y − c_y`, `t_w = ln(b_w/p_w)`, `t_h = ln(b_h/p_h)` | page 40 drops the σ |
| **R-CNN box regression**: `b_x = x_p + d_x·w_p`, `b_y = y_p + d_y·h_p`, `b_w = w_p·e^(d_w)`, `b_h = h_p·e^(d_h)` | `(x_p, y_p, w_p, h_p)` the region proposal (page 58 swaps w and h) |

**NMS**: (1) drop boxes with `P_c ≤ 0.6`; (2) take the box with the **largest P_c**; (3) discard every remaining box
with **IoU ≥ 0.5** against it (page 24 misprints ≤); (4) repeat; per class if there are several classes.

**Anchor assignment (training)**: object → the grid cell holding its **midpoint** → that cell's anchor with the
**highest IoU** with the object's box.

**mAP50** (notebook): AP = area under one class's precision–recall curve, a detection counts if IoU ≥ 0.5; mAP = mean
over classes. mAP50-95 averages over IoU 0.50, 0.55, …, 0.95.

---

## 11.1 RNN, LSTM, GRU

**Vanilla RNN** (slides put a comma where the `+` goes):

```
h_t = tanh(W_h · h_{t−1} + W_x · x_t + b)        h_0 = 0
y_t = f(W_y · h_t)                               f = nothing (regression) or softmax (classes)
same W_x, W_h, W_y at every time step
```

Compact form: `h_t = tanh(W · [h_{t−1}; x_t])` with `W = [W_h  W_x]`.

**Many-to-many loss**: `L = L₁ + L₂ + … + L_T`. Training = backpropagation through time (BPTT); each shared weight's
gradient is the **sum** over steps.

**Exploding / vanishing**: one step back multiplies the gradient by `∂h_t/∂h_{t−1} = tanh′(…) · W_hh`. Over T steps:
`W_hh^(T−1)` and `T − 1` factors of `tanh′ ≤ 1`. Toy picture: `W_h = 2`, 4 cells → `2³ = 8`; 50 cells → `2⁴⁹`
(slides: 2⁵⁰). `W_h = 0.5` → `0.5⁴⁹ ≈ 0`. Fix exploding with **gradient clipping**, vanishing with **LSTM/GRU**.

**LSTM** (all four from `[h_{t−1}; x_t]`):

```
f = σ(W_f [h_{t−1}; x_t] + b_f)        forget gate: how much old memory to keep (1 keep, 0 erase)
i = σ(W_i [h_{t−1}; x_t] + b_i)        input gate: how much of the candidate to write
o = σ(W_o [h_{t−1}; x_t] + b_o)        output gate: how much memory to show as h_t
g = tanh(W_g [h_{t−1}; x_t] + b_g)     candidate memory, in (−1, 1)
c_t = f ⊙ c_{t−1} + i ⊙ g              cell state ("conveyor belt")
h_t = o ⊙ tanh(c_t)                    hidden state / output
∂c_t/∂c_{t−1} = f                      no W, no tanh′ → uninterrupted gradient flow
```

**GRU** (φ = tanh, deck's convention):

```
z_t = σ(W_z x_t + U_z h_{t−1} + b_z)              update gate
r_t = σ(W_r x_t + U_r h_{t−1} + b_r)              reset gate
ĥ_t = tanh(W_h x_t + U_h (r_t ⊙ h_{t−1}) + b_h)   candidate
h_t = (1 − z_t) ⊙ h_{t−1} + z_t ⊙ ĥ_t             z = 0 keep old, z = 1 take candidate
```

`W` is `e × d` (input), `U` is `e × e` (state). PyTorch swaps the roles of z and 1 − z; use the deck's version.

**Parameter count** (input d, hidden h): one block = `h·(h + d) + h`. RNN 1 block, **GRU 3**, **LSTM 4**.
d = 128, h = 64: 12,352 / 37,056 / 49,408.

---

## 12 NLP intro

| Formula | Symbols |
|---|---|
| One-hot: vector of length \|V\| with one 1 | \|V\| vocabulary size |
| Bag of words: vector of **counts** of each vocabulary word in the document | order is lost |
| `TF(t, d) = count(t in d) / (total terms in d)` | |
| `IDF(t) = ln(N / df(t))` | `N` documents, `df(t)` documents that contain t. A word in every document gets IDF = ln 1 = **0** |
| `TF-IDF(t, d) = TF(t, d) × IDF(t)` | high = frequent here, rare elsewhere |
| Cosine similarity: `cos θ = a·b / (‖a‖‖b‖)` | used to find the word nearest to king − man + woman |
| `king − man + woman ≈ queen` | analogy by vector arithmetic (static embeddings) |

Five tokenization kinds: **word, subword, sentence, character, whitespace**. Pipeline (8 steps): data acquisition →
text extraction & cleanup → preprocessing → feature engineering → model building → evaluation → deployment →
monitoring & update.

scikit-learn's TF-IDF is different (`ln((1 + N)/(1 + df)) + 1`, rows scaled to length 1), so it won't match the hand
version.

---

## 12.2 Tokenization for LLMs

| Formula | Symbols |
|---|---|
| **BPE**: merge the adjacent pair with the **highest count**, counts weighted by word frequency | output = ordered merge list. `V = 256 + merges + special tokens` (GPT-2: 256 + 50,000 + 1 = 50,257) |
| **WordPiece score**: `score(a, b) = count(ab) / (count(a) × count(b))` | recount units after every merge. `##` = continues a word |
| **Unigram segmentation**: `P(x₁…x_m) = Π p(xᵢ)`, `p(t) = freq(t) / Σ freq` | tokens independent |
| Cost: `−ln P = Σ −ln p(xᵢ)`; best `x*` = lowest cost (Viterbi) | |
| Corpus loss `L = Σ_words freq(w) · (−ln P(x*(w)))` | lower = vocabulary explains the text better |
| Removal score `score(t) = L(without t) − L` | remove the lowest; **single characters are never removed** |
| Viterbi: `best[i] = min over j < i of best[j] + (−ln p(word[j:i]))` | O(n²) per word |
| Subword regularization: sample a segmentation with probability ∝ `P(x)^α` | α → 0 uniform, α = 1 proportional, α → ∞ Viterbi |
| Embedding and output layers: `V × d` each; attention cost ∝ `n²` | bigger V → shorter sequences but bigger layers |

Markers: **Ġ** = leading space (byte-level BPE), **##** = inside a word (WordPiece), **▁** = space (SentencePiece, every
word including the first). Encode BPE: replay the merges **in learned order**. Encode WordPiece: **greedy
longest-match-first**; one unmatched piece → whole word `[UNK]`.

---

## 13 Transformers

| Formula | Symbols |
|---|---|
| **`Attention(Q, K, V) = softmax(Q Kᵀ / √d_k) V`** | Q queries (N × d_k), K keys (N × d_k), V values (N × d_v), `QKᵀ` scores N × N, softmax over each **row**, output N × d_v |
| `Q = X W_q`, `K = X W_k`, `V = X W_v` | X is N × D; W_q, W_k are D × d_k; W_v is D × d_v |
| `softmax(z)ᵢ = e^{zᵢ} / Σⱼ e^{zⱼ}` | positive weights that add to 1 |
| `MultiHead(X) = Concat(head₁, …, head_H) · W_O`, `head_h = Attention(X W_q^h, X W_k^h, X W_v^h)` | H heads of `D/H` each; `W_O` is D × D and mixes the heads |
| **Causal mask**: score = −∞ above the diagonal (`triu(…, diagonal=1)`) before softmax | `e^−∞ = 0`, rows still add to 1 |
| `PE(pos, 2i) = sin(pos / 10000^(2i/d))`, `PE(pos, 2i+1) = cos(pos / 10000^(2i/d))` | pos = token position from 0, i = index of the sin/cos pair, d = embedding size. **Added** to the embedding |
| Add & Norm: `LayerNorm(x + Sublayer(x))` (post-LN, original) | GPT-2 is pre-LN: `x + Sublayer(LayerNorm(x))` |
| Feed-forward: `FFN(x) = max(0, x W₁ + b₁) W₂ + b₂` | per token; paper 512 → 2048 → 512, GPT-2 768 → 3072 → 768 with GELU |

Why √d_k: a dot product of d_k terms grows with d_k → huge scores → softmax almost one-hot → near-zero gradients.
Scores (16, 8, 0) → (0.9997, 0.0003, 0.0000); divided by 8 → (2, 1, 0) → (0.665, 0.245, 0.090).

---

## 13.2 GPT-2 training

| Formula | Symbols |
|---|---|
| Sliding window: `input = ids[i : i + L]`, `target = ids[i + 1 : i + L + 1]`, next `i += stride` | L = max_length (1024 in training). One window of L → L predictions |
| n tokens of one sentence → **n − 1** training examples | |
| `LN(x) = γ·(x − μ)/√(σ² + ε) + β` | μ, σ² over **one token's** 768 numbers (divide by 768), ε = 1e-5, γ = 1 and β = 0 at start |
| `GELU(x) ≈ 0.5x(1 + tanh(√(2/π)(x + 0.044715x³)))` | smooth, slightly negative for small negative x |
| **Cross-entropy**: `loss = (1/N) Σ −ln p(correct next token)` over N = B·T positions | logits `[B, T, V]` flattened to `[B·T, V]` |
| Random-guess loss: `ln V` = ln 50,257 = **10.82** | sanity check for the first loss |
| **Perplexity** = `e^loss` | "how many tokens it is choosing between". e³ ≈ 20 |
| Linear layer: `in × out + out` (bias) | FF per block: 768·3072 + 3072 + 3072·768 + 768 = 4,722,432 |

**GPT-2 small config**: vocab **50,257**, context **1,024**, emb_dim **768**, heads **12** (head size **64**), layers
**12**, dropout **0.1**, qkv_bias **False**. `<|endoftext|>` = ID **50256**.

**Shapes**: ids `[B, T]` → tok + pos embedding `[B, T, 768]` → 12 blocks `[B, T, 768]` → final LN → head → logits
`[B, T, 50257]`. Inside attention: Q, K, V `[B, T, 768]` → heads `[B, 12, T, 64]` → scores `[B, 12, T, T]` → merge
`[B, T, 768]`.

**Parameter pieces** (D = 768, V = 50,257, T_max = 1,024, L = 12):

| Piece | Formula | Count |
|---|---|---|
| Token embedding | V·D | 38,597,376 |
| Positional embedding | T_max·D | 786,432 |
| Q, K, V (no bias) | 3·D² | 1,769,472 |
| out_proj | D² + D | 590,592 |
| Feed-forward | 8D² + 5D | 4,722,432 |
| 2 LayerNorms | 4D | 3,072 |
| **One block** | 12D² + 10D (no qkv bias) | **7,085,568** |
| 12 blocks | | 85,026,816 |
| Final LayerNorm | 2D | 1,536 |
| Output head (no bias) | D·V | 38,597,376 |
| **Total** | | **163,009,536** |
| **Weight tying** (head = embedding) | − D·V | **124,412,160** ("124M") |

Training step, in order: `zero_grad → forward → loss → backward → step`. Optimizer **AdamW**, lr 4e-4, weight decay
0.1. `model.train()` turns dropout on, `model.eval()` turns it off.
