# Final practice: L22–L24 (template matching limits, softmax, neural networks, CNN layers, fine-tuning)

The board grouped these as "L22, L23, L24: limitation of template matching; softmax". Template matching
itself is taught in **L21** (S3–8, limits on S6); it is the "why we need learned features" starting point
for the deep-learning lectures, so it is here. Formulas: [01-formula-sheet.md](01-formula-sheet.md).
Every number was checked in Python. ★ = topic written on the professor's final-exam board.

The softmax **formula** is not printed in the decks (L22 S47 only says "a vector of probabilities that
sums to 1"; S48–49 and L24 S54 say "use softmax in the output layer for classification"). Learn
`pᵢ = e^{zᵢ} / Σ e^{zⱼ}` anyway: a softmax calculation is the obvious way to examine it.

---

## Problem 1 ★: Template matching and its limitations (15 pts)

Image I (4 rows × 5 columns) and template T (2 × 2):

```
I =  10  10  10  10  10          T =  50  90
     10  50  90  10  10               90  50
     10  90  50  10 200
     10  10  10 200 200
```

(a) What is the size of the result map? What does each entry of it mean?

(b) Compute the full `TM_SQDIFF` map, `Σ (T − patch)²`. Where is the best match?

(c) Compute the full `TM_CCORR` map, `Σ T · patch`. Where is its maximum? Is that a correct match? Why,
and which method fixes it?

(d) A 1-D template [0, 9, 0] is searched in the signal [0, 0, 9, 9, 0, 0], which contains the same shape
**scaled ×2**. Compute the SQDIFF values. What happens?

(e) List the limitations of template matching.

(f) Explain how SIFT features and CNNs each overcome these limitations.

<details><summary>Solution</summary>

**(a)** (W − w + 1) × (H − h + 1) = (5 − 2 + 1) × (4 − 2 + 1) = **4 columns × 3 rows**. Each entry is the
score of the template placed with its **top-left corner** at that position (L21 S3–5). (For a 640 × 480
image and a 64 × 48 template: 577 × 433.)

**(b)** e.g. at (x=0, y=0): patch [10 10; 10 50] → (50−10)² + (90−10)² + (90−10)² + (50−50)² =
1600 + 6400 + 6400 + 0 = 14 400.

```
SQDIFF   x=0     x=1     x=2     x=3
y=0    14400   11200    9600   16000
y=1    11200       0   11200   36900
y=2     9600   11200   35300   48300
```
Best = **minimum = 0 at (x=1, y=1)**: a perfect match (the patch equals the template). For SQDIFF the best
match is the **darkest** point, not the brightest (L21 S5 gets this wrong).

**(c)**
```
CCORR    x=0     x=1     x=2     x=3
y=0     4800   10400   10000    2800
y=1    10400   21200   10400   12300
y=2    10000   10400   14300   46500
```
The maximum is **46 500 at (x=3, y=2)**, the bright patch of 200s in the corner, **not** the real match
(21 200 at (1, 1)). Plain correlation grows with brightness, so any bright region scores high whatever
its shape. The **normalised** methods (`TM_CCORR_NORMED`, and best `TM_CCOEFF_NORMED`, which subtracts
the means and divides by the norms) remove this: `TM_CCOEFF_NORMED` gives exactly **1.0 at (1, 1)**.

**(d)** Windows of length 3: [0,0,9] → 0 + 81 + 81 = **162**; [0,9,9] → 0 + 0 + 81 = **81**;
[9,9,0] → 81 + 0 + 0 = **81**; [9,0,0] → 81 + 81 + 0 = **162**.
No position gives 0: the best score is 81, and it is **tied** between two positions. The scaled object
is never found exactly, and the location is ambiguous. Template matching compares raw pixels at **one
fixed size**.

**(e)** (L21 S6 and the code results)
1. **Not scale invariant**: the object must be the same size as the template.
2. **Not rotation invariant**: a rotated object no longer lines up pixel by pixel.
3. Needs a **well-formed template** of the exact object (a different-looking object of the same class
   fails; one template per view).
4. Sensitive to **brightness / contrast** (non-normalised methods) and to **occlusion, deformation and
   viewpoint** changes.
5. **Expensive**: every position (and every size and angle, if you try them all) must be scored.

**(f)** **SIFT** (L21): finds keypoints at their own **scale** (DoG pyramid) and describes them relative
to their dominant **orientation**, with gradient histograms normalised to unit length (brightness) and
cells that tolerate small deformations; local keypoints survive partial occlusion. **CNNs** (L22–L24):
**learn** the features from many examples of the class (so one network covers all looks of "face" or
"cat"), convolution + pooling give **translation** invariance and tolerance to small shifts, and scale,
rotation and viewpoint are learned from varied (augmented) training data. A CNN is still not
automatically rotation invariant.
</details>

---

## Problem 2 ★: Softmax and cross-entropy (15 pts)

The output layer of a 3-class classifier (cat, dog, bird) produces the scores (logits)
z = (2.0, 1.0, 0.1).

(a) Compute the softmax probabilities. Which class is predicted?

(b) The true class is **dog**. Compute the categorical cross-entropy loss. What would it be if the true
class were cat?

(c) Compute softmax of z + 5 = (7, 6, 5.1) and of 2z = (4, 2, 0.2). What do you notice?

(d) Why is softmax used in the output layer of a multi-class classifier instead of sigmoid or ReLU? How
many output neurons does a 10-class CIFAR-10 network need, and how many for a binary task?

(e) Compute softmax of z = (3, 1, −1, 0).

<details><summary>Solution</summary>

**(a)** `pᵢ = e^{zᵢ} / Σⱼ e^{zⱼ}`.
e^2.0 = 7.389, e^1.0 = 2.718, e^0.1 = 1.105; sum = **11.213**.
p = (7.389/11.213, 2.718/11.213, 1.105/11.213) = **(0.659, 0.242, 0.099)**; sum = 1.000.
Predicted: **cat** (largest logit → largest probability).

**(b)** With a one-hot target, cross-entropy = −ln(p of the true class) (L22 S63).
True = dog: L = −ln 0.242 = **1.417**. True = cat: L = −ln 0.659 = **0.417**. The loss is small when the
network gives the true class a high probability, and 0 only if p = 1.

**(c)** z + 5 → **(0.659, 0.242, 0.099)**, identical: adding the same constant to every logit multiplies
numerator and denominator by e⁵, so it cancels (only differences between logits matter).
2z → **(0.864, 0.117, 0.019)**: scaling the logits up makes the distribution **sharper** (more
confident); the order never changes.

**(d)** Softmax turns any real-valued scores into a **probability distribution**: every pᵢ is in (0, 1)
and they **sum to 1**, so the outputs can be read as class probabilities and compared with a one-hot
label by cross-entropy (L22 S47–49, L24 S54). Separate sigmoids would not sum to 1; ReLU outputs are not
probabilities at all. CIFAR-10: **10 output neurons** with softmax. Binary: **1 neuron** with a sigmoid
(or 2 with softmax). Regression: 1 linear neuron.

**(e)** e³ = 20.09, e¹ = 2.718, e⁻¹ = 0.368, e⁰ = 1; sum = 24.17 →
**(0.831, 0.112, 0.015, 0.041)**.
</details>

---

## Problem 3: The perceptron and activation functions (10 pts)

(a) A neuron has inputs x = (1, −2, 3), weights w = (0.5, 0.25, −0.5) and bias b = 1. Compute
z = w·x + b and the output with a step function, sigmoid, ReLU and tanh.

(b) A perceptron with w = (1, 1) and a step activation. Find its outputs for all four binary inputs with
b = −1.5 and with b = −0.5. Which logic gates are these? Why can no single perceptron compute XOR?

(c) Why does a network need a **non-linear** activation function?

(d) Give the range of sigmoid, tanh and ReLU, and one problem of each.

<details><summary>Solution</summary>

**(a)** z = 0.5·1 + 0.25·(−2) + (−0.5)·3 + 1 = 0.5 − 0.5 − 1.5 + 1 = **−0.5**.
Step (1 if z > 0): **0**. Sigmoid 1/(1 + e^0.5) = **0.378**. ReLU max(0, −0.5) = **0**.
tanh(−0.5) = **−0.462**.

**(b)** z = x₁ + x₂ + b:

| x₁ x₂ | b = −1.5 | b = −0.5 |
|---|---|---|
| 0 0 | −1.5 → 0 | −0.5 → 0 |
| 0 1 | −0.5 → 0 | 0.5 → 1 |
| 1 0 | −0.5 → 0 | 0.5 → 1 |
| 1 1 | 0.5 → 1 | 1.5 → 1 |

b = −1.5 is **AND**, b = −0.5 is **OR**. A perceptron draws **one straight line** (w·x + b = 0) in the
input plane. XOR needs (0,1) and (1,0) on one side and (0,0), (1,1) on the other: no straight line
does that. A **multi-layer** network trained with **backpropagation** can (L22 S36).

**(c)** Without a non-linearity, every layer is a matrix product plus a bias, and a chain of linear maps
is **one linear map**: a 10-layer network would be no more powerful than one layer. The activation lets
the network learn non-linear decision boundaries and complex patterns (L22 S46).

**(d)** Sigmoid (0, 1): **vanishing gradient** for large |x| (derivative ≤ 0.25), not zero-centred.
Tanh (−1, 1): zero-centred but still saturates (vanishing gradient). ReLU [0, ∞): fast, sparse, no
vanishing gradient for x > 0, but **dead neurons** (stuck at 0, gradient 0) for x < 0 (L24 S42–44).
Variants: leaky ReLU `max(0.01x, x)`, ELU, GELU, SiLU `x·σ(x)`, ReLU6 `min(max(0, x), 6)`.
</details>

---

## Problem 4: Counting parameters, a forward pass, batches and epochs (15 pts)

(a) A fully connected network has 4 inputs, hidden layers of 8 and 6 nodes and 3 outputs. How many
weights, biases and trainable parameters does it have?

(b) A tiny network: input x = (1, 2); hidden layer of 2 ReLU nodes with
`W₁ = [[0.5, −1], [1, 0.5]]` (one row per node) and `b₁ = (0, −1)`; output layer of 3 nodes with
`W₂ = [[1, 0.5], [−1, 1], [0.5, 0]]`, `b₂ = (0, 0.5, 0)` and softmax. Compute the hidden activations,
the output logits, the probabilities and the predicted class.

(c) If the true class is class 0, what is the cross-entropy loss? Describe in words what
backpropagation and gradient descent then do.

(d) 2000 training samples, batch size 64, 20 epochs. How many batches per epoch and how many weight
updates in total? What is the difference between a parameter and a hyperparameter?

<details><summary>Solution</summary>

**(a)** weights = inputs × nodes for each layer, one bias per node (L22 S43–44):

| Layer | Weights | Biases |
|---|---|---|
| 4 → 8 | 32 | 8 |
| 8 → 6 | 48 | 6 |
| 6 → 3 | 18 | 3 |
| **Total** | **98** | **17** |

**115** trainable parameters.

**(b)** Hidden: `W₁x + b₁` = (0.5·1 − 1·2 + 0, 1·1 + 0.5·2 − 1) = **(−1.5, 1)** → ReLU → **(0, 1)**.
Output logits: `W₂a + b₂` = (1·0 + 0.5·1 + 0, −1·0 + 1·1 + 0.5, 0.5·0 + 0 + 0) = **(0.5, 1.5, 0)**.
Softmax: e^0.5 = 1.649, e^1.5 = 4.482, e^0 = 1, sum 7.131 → **(0.231, 0.629, 0.140)**.
Predicted: **class 1** (0.629).

**(c)** L = −ln 0.231 = **1.464** (large, because the true class got only 23%).
**Backpropagation** uses the chain rule to compute how much each weight and bias contributed to the
loss (the gradient), starting at the output layer and passing the error (delta) back layer by layer
towards the input. **Gradient descent** then moves every parameter a small step against its gradient,
`w ← w − η·∂L/∂w` (η = learning rate). Repeat: forward pass → loss → backward pass → update (L22 S59–70).

**(d)** Batches per epoch = ⌈2000/64⌉ = ⌈31.25⌉ = **32** (the last batch has 16 samples). Updates =
32 × 20 = **640** (parameters are updated once per batch; L22 S71–74).
**Parameters** are learned by training (weights, biases). **Hyperparameters** are chosen by you before
training: number of layers and nodes, activation, loss, learning rate, optimiser, batch size, epochs
(L22 S77).
</details>

---

## Problem 5 ★: Convolution, padding, stride and pooling by hand (15 pts)

Input image (5 × 5) and kernel (3 × 3):

```
3 0 1 2 7          1 0 −1
1 5 8 9 3          1 0 −1
2 7 2 5 1          1 0 −1
0 1 3 1 7
4 2 1 6 2
```

(a) Compute the feature map with no padding and stride 1 (multiply-and-add, as in L22 S79). What size is
it? What does this kernel detect?

(b) Give the output-size formula. What are the output sizes for P = 1, S = 1 and for P = 1, S = 2?
Compute the P = 1, S = 2 output.

(c) A feature map after convolution is
```
 1  −2   3   0
 4   6  −1   2
 0   1   5  −3
 2  −4   1   1
```
Apply ReLU, then 2 × 2 **max pooling** (stride 2), 2 × 2 **average pooling**, and **global average
pooling** to the ReLU output.

(d) How many parameters does a pooling layer have? What does pooling buy the network?

<details><summary>Solution</summary>

**(a)** The kernel adds the left column and subtracts the right column of each 3 × 3 window. Top-left
window [3 0 1; 1 5 8; 2 7 2]: (3 + 1 + 2) − (1 + 8 + 2) = 6 − 11 = **−5**.

```
 −5   −4    0
−10   −2    2
  0   −2   −4
```
Size **3 × 3** (= 5 − 3 + 1). It is a **vertical-edge** detector (Prewitt-like): large |value| where the
left and right sides differ; negative here means brighter on the right.

**(b)** `out = ⌊(N − K + 2P)/S⌋ + 1`.
P = 1, S = 1: (5 − 3 + 2)/1 + 1 = **5 × 5** (same size as the input: "same" padding).
P = 1, S = 2: ⌊4/2⌋ + 1 = **3 × 3**. The full padded output is
```
 −5  −5  −6  −1  11
−12  −5  −4   0  16
−13 −10  −2   2  15
−10   0  −2  −4  12
 −3   0  −4  −5   7
```
and stride 2 keeps every second position (rows and columns 0, 2, 4):
```
 −5  −6  11
−13  −2  15
 −3  −4   7
```
(Its centre is the centre of the unpadded result, −2, as it should be.)

**(c)** ReLU (negatives → 0):
```
1 0 3 0
4 6 0 2
0 1 5 0
2 0 1 1
```
Max pooling: max(1,0,4,6) = 6, max(3,0,0,2) = 3, max(0,1,2,0) = 2, max(5,0,1,1) = 5 → **[[6, 3], [2, 5]]**.
Average pooling: 11/4 = 2.75, 5/4 = 1.25, 3/4 = 0.75, 7/4 = 1.75 → **[[2.75, 1.25], [0.75, 1.75]]**.
Global average pooling: sum 26 / 16 = **1.625** (one number for this channel).

**(d)** **Zero** parameters (max and mean are fixed operations). Pooling shrinks the feature map (2 × 2,
stride 2 halves width and height → less computation and fewer parameters in later layers), gives some
tolerance to **small shifts** (the maximum is still in the window), and lets deeper layers see a larger
part of the image. GAP replaces Flatten + a big dense layer before the classifier (L23 S38–39,
L24 S35–41).
</details>

---

## Problem 6 ★: Trace a CNN: shapes and parameters (15 pts)

```
Input 64 × 64 × 3
Conv2D(16 filters, 3 × 3, padding = 1, stride 1) + ReLU
MaxPooling2D(2 × 2)
Conv2D(32 filters, 3 × 3, no padding, stride 1) + ReLU
MaxPooling2D(2 × 2)
Flatten
Dense(64) + ReLU
Dense(5) + softmax
```

(a) Give the output shape of every layer.

(b) Give the number of parameters of every layer and the total. Which layer holds almost all of them?

(c) Replace Flatten with **Global Average Pooling**. How many parameters does Dense(64) have now, and
what is the new total?

(d) A fully connected layer of 64 neurons directly on the raw 64 × 64 × 3 image would have how many
parameters? Use this to explain why CNNs use convolution.

<details><summary>Solution</summary>

Formulas: conv output `⌊(N − K + 2P)/S⌋ + 1`; conv params `K·K·C_in·C_out + C_out`; dense params
`inputs·units + units`; pooling 0.

**(a) and (b)**

| Layer | Output shape | Parameters |
|---|---|---|
| Input | 64 × 64 × 3 | 0 |
| Conv(16, 3 × 3, P = 1) | (64 − 3 + 2)/1 + 1 = **64 × 64 × 16** | 3·3·3·16 + 16 = **448** |
| MaxPool 2 × 2 | **32 × 32 × 16** | 0 |
| Conv(32, 3 × 3, P = 0) | 32 − 3 + 1 = **30 × 30 × 32** | 3·3·16·32 + 32 = **4 640** |
| MaxPool 2 × 2 | **15 × 15 × 32** | 0 |
| Flatten | 15·15·32 = **7 200** | 0 |
| Dense(64) | **64** | 7 200·64 + 64 = **460 864** |
| Dense(5) | **5** | 64·5 + 5 = **325** |
| **Total** | | **466 277** |

The first **Dense** layer holds 98.8% of all parameters. The two convolution layers together have only
5 088, because each 3 × 3 kernel is **shared** across every position.

**(c)** GAP turns 15 × 15 × 32 into **32** numbers (one per channel). Dense(64): 32·64 + 64 = **2 112**.
New total: 448 + 4 640 + 2 112 + 325 = **7 525**, about 60× fewer (L24 S39).

**(d)** 64·64·3 = 12 288 inputs; 12 288·64 + 64 = **786 496** parameters for one layer, before learning
anything about local structure. A conv layer has a few hundred to a few thousand, because a small
filter looks only at a local neighbourhood and **the same weights are reused at every position**. Fewer
parameters → faster, less memory, **less overfitting**; local filters capture edges and textures, and
the same filter finds a pattern **wherever** it is (translation invariance) (L23 S14–17).
</details>

---

## Problem 7 ★: The layers of a CNN, explained (15 pts)

(a) Draw the standard CNN pipeline and say what each layer does: input, convolution, activation (ReLU),
pooling, flatten, fully connected, output (softmax). Which part is "feature extraction" and which is
"classification"?

(b) What is the relation between the input depth, the filter depth, the number of filters and the
output depth? Use the RGB example 6 × 6 × 3 * 3 × 3 × 3.

(c) What do early, middle and late convolution layers learn?

(d) What is the receptive field of two stacked 3 × 3 layers? Compare the number of weights with one
5 × 5 layer for 64 input and 64 output channels.

(e) A 3 × 3 convolution goes from 64 to 128 channels. Count the weights for a standard convolution and
for a **depthwise separable** one. Also explain pointwise (1 × 1), dilated and transposed convolution in
one sentence each.

<details><summary>Solution</summary>

**(a)** `input → [conv → ReLU → pool] × n → flatten → fully connected → softmax output` (L23 S3).
- **Input**: the image as a grid of numbers (H × W × channels).
- **Convolution**: small learnable filters slide over the input; each gives a **feature map** that is
  large where its pattern appears (edges, textures, …).
- **Activation (ReLU)**: makes the network non-linear, keeps positive responses.
- **Pooling**: shrinks the maps (max or average), keeps the strong responses, tolerates small shifts.
- **Flatten**: unrolls the 3-D maps into one vector.
- **Fully connected**: `y = Wx + b`, combines all features to decide the class.
- **Output (softmax)**: one neuron per class, probabilities that sum to 1.
Conv + pool = **feature extraction**; FC + softmax = **classification**.

**(b)** A filter is always **as deep as its input** (one 2-D kernel per input channel), and **each filter
produces one 2-D map**, so the **output depth = the number of filters**. 6 × 6 × 3 * one 3 × 3 × 3 filter
(27 weights + 1 bias) → a 4 × 4 × 1 map; with 10 filters → 4 × 4 × 10 (L23 S19, 23).

**(c)** Early layers: **low-level** features (edges, colours, simple textures, often like Sobel kernels).
Middle: **mid-level** (textures, corners, object parts). Late: **high-level** (whole object parts, class-
specific shapes). A feature **hierarchy** (L23 S20).

**(d)** One 3 × 3 sees 3 × 3; stacking two (stride 1) gives a **5 × 5** receptive field (2n + 1).
Weights (no biases): two 3 × 3 layers = 2·(3·3·64·64) = **73 728**; one 5 × 5 = 5·5·64·64 = **102 400**.
Same receptive field, 28% fewer weights, and an extra ReLU in between (L23 S21).

**(e)** Standard: 3·3·64·128 = **73 728** weights. Depthwise separable = depthwise 3·3·64 = 576 plus
pointwise 64·128 = 8 192 → **8 768**, about **8.4× fewer** (MobileNet).
- **Depthwise**: one 2-D kernel per input channel, depth unchanged.
- **Pointwise (1 × 1)**: mixes channels at each pixel; changes the depth, not the width/height.
- **Dilated (atrous)**: spaces the kernel taps apart (3 × 3 with dilation 2 covers 5 × 5) → bigger
  receptive field with the same 9 weights.
- **Transposed**: makes the output **larger** than the input (learnable upsampling) for segmentation and
  generation (L23 S27–37).
</details>

---

## Problem 8 ★: Fine-tuning a pre-trained CNN, and reading training curves (15 pts)

You have 2 000 labelled photos of 5 kinds of local fruit and a ResNet pre-trained on ImageNet.

(a) What is fine-tuning? Give the four steps from the deck.

(b) Why freeze the early layers? Why train with a **smaller** learning rate?

(c) The frozen ResNet base ends in a 7 × 7 × 512 feature map. You add global average pooling and a new
Dense(5) softmax layer. How many parameters are trained in the first phase?

(d) When does fine-tuning help most? What should you watch out for?

(e) Training log:

| Epoch | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| train acc | 0.45 | 0.58 | 0.66 | 0.72 | 0.76 | 0.80 | 0.83 | 0.86 |
| val acc | 0.50 | 0.60 | 0.66 | 0.70 | 0.72 | 0.72 | 0.71 | 0.71 |
| val loss | 1.40 | 1.10 | 0.95 | 0.86 | 0.82 | 0.83 | 0.88 | 0.95 |

What is happening after epoch 5? At which epoch would you stop, and name two other remedies.

(f) Why must the test set not be used as `validation_data`?

<details><summary>Solution</summary>

**(a)** Fine-tuning = start from a CNN **already trained** on a large data set and adapt it to the new
task, instead of training from random weights (L24 S56). Steps (S58):
1. Take a model **pre-trained on ImageNet** (VGG, ResNet, Inception).
2. **Freeze** the early layers (their weights are not updated).
3. **Add new layers** (a new classifier head, e.g. GAP + Dense with one neuron per new class), trained
   from scratch.
4. Train the new layers **and the last few pre-trained layers** on the new data with a **small learning
   rate**.

**(b)** Early layers hold **generic features** (edges, textures, shapes) that are useful for almost any
image task, so they can be reused as they are; freezing them also means far fewer parameters to learn
from little data (less overfitting, faster). A small learning rate makes only **small adjustments** to the
pre-trained weights, so the good ImageNet features are **not destroyed** by large updates (the deck says
"to avoid overfitting"; the main reason is not wiping out what was learned).

**(c)** GAP: 7 × 7 × 512 → **512** numbers. Dense(5): 512·5 + 5 = **2 565** trainable parameters (the
whole ResNet is frozen).

**(d)** Best when the data set is **small**, the new task is **similar** to the original (natural
photos), and compute/time is limited: faster training, better accuracy, less overfitting (S56, 59).
Watch out for (S60): data set size (with very little data freeze more layers), **similarity** of the
tasks (very different images, e.g. X-rays, need more layers retrained), learning rate and batch size,
and use **data augmentation** (flips, crops, rotations) to enlarge the data.

**(e)** After epoch 5 the training accuracy keeps rising (0.76 → 0.86) while validation accuracy stops
(0.72 → 0.71) and **validation loss rises** (0.82 → 0.95): **overfitting**, the model is memorising the
training images. Stop at **epoch 5** (lowest validation loss), e.g. with early stopping. Other remedies:
data augmentation, dropout, freezing more layers, more data, a smaller head. (The deck's CIFAR-10 run on
L24 S66 shows the same pattern from about epoch 6, test accuracy 0.72.)

**(f)** The validation set is used **during** training to choose epochs and hyperparameters, so the
model is indirectly tuned to it. The test set must be used **once, at the end**, to get an honest
estimate on unseen data (L22 S55, 75–76). The deck's MNIST and CIFAR code pass the test set as
`validation_data`, which leaks it; use `validation_split=0.1` instead.
</details>

---

## Problem 9 ★: Adaptive pooling (8 pts)

*Added 12-14: a second student's copy of the final-exam topic list puts **"Adaptive Pooling"** at the top of
L22–24.* L24 S40: with adaptive pooling **you choose the output size**, and the window size and stride are
worked out from the input size.

(a) Define adaptive pooling. How does it differ from ordinary max/average pooling, and why is it useful?
(3 pts)

(b) A 4 × 4 map goes through adaptive average pooling with output 2 × 2. What window and stride does that
come to? Is the result any different from ordinary 2 × 2, stride-2 average pooling? (2 pts)

(c) Apply adaptive **max** and adaptive **average** pooling with output **2 × 2** to this **5 × 5** map.
Use the PyTorch rule: output cell *i* pools input rows (and columns) from `floor(i·N/M)` up to but not
including `ceil((i+1)·N/M)`, with N = 5 and M = 2. (3 pts)

```
1 3 2 9 4
7 4 1 5 6
8 5 2 3 0
4 2 1 4 7
6 1 3 2 5
```

<details><summary>Solution</summary>

**(a)** In ordinary pooling you fix the **window and stride** (e.g. 2 × 2, stride 2) and the output size
follows from the input: `(N − k)/s + 1`. In adaptive pooling you fix the **output size** (e.g. 2 × 2, or
1 × 1) and the layer chooses the windows to fit whatever input it gets. Use: images of different sizes
can feed the same fully connected layer, because the pooled map is always the same size. Global average
pooling is the special case "adaptive average pooling with output 1 × 1". In PyTorch it's
`nn.AdaptiveAvgPool2d((2, 2))` or `nn.AdaptiveMaxPool2d(...)`.

**(b)** N = 4, M = 2: windows are rows/columns `[0, 2)` and `[2, 4)`, so a **2 × 2 window with stride 2**.
That is exactly ordinary 2 × 2, stride-2 average pooling, so the result is the same. Adaptive pooling only
looks different when N isn't a multiple of M.

**(c)** N = 5, M = 2: cell 0 covers indices `floor(0) = 0` to `ceil(2.5) = 3`, i.e. **0–2**. Cell 1 covers
`floor(2.5) = 2` to `ceil(5) = 5`, i.e. **2–4**. So the windows are **3 × 3 and they overlap** on row and
column 2.

| Cell | Window (rows × cols) | Values | Max | Sum | Average |
|---|---|---|---|---|---|
| (0,0) | 0–2 × 0–2 | 1 3 2 / 7 4 1 / 8 5 2 | **8** | 33 | 33/9 = **3.667** |
| (0,1) | 0–2 × 2–4 | 2 9 4 / 1 5 6 / 2 3 0 | **9** | 32 | 32/9 = **3.556** |
| (1,0) | 2–4 × 0–2 | 8 5 2 / 4 2 1 / 6 1 3 | **8** | 32 | 32/9 = **3.556** |
| (1,1) | 2–4 × 2–4 | 2 3 0 / 1 4 7 / 3 2 5 | **7** | 27 | 27/9 = **3.000** |

Adaptive max → `[[8, 9], [8, 7]]`. Adaptive average → `[[3.667, 3.556], [3.556, 3.000]]`. *(Checked by
script.)* The 8 at (2, 0) shows up twice because it sits in the overlap. If the exam uses a simpler rule,
e.g. "window = ceil(N/M) = 3, stride = floor(N/M) = 2", you get the same windows here: 0–2 and 2–4.
</details>

---

## Which of these are most likely 10-pointers

1. **Softmax of 3 logits** (+ cross-entropy, + "adding a constant changes nothing"): Problem 2.
2. **Limitations of template matching** with a small SQDIFF map, and how SIFT/CNNs fix them: Problem 1.
3. **Convolution by hand + output size + pooling**: Problem 5.
4. **Shapes and parameter counts** through a small CNN: Problem 6.
5. **CNN layers explained** and **fine-tuning steps**: Problems 7–8.
