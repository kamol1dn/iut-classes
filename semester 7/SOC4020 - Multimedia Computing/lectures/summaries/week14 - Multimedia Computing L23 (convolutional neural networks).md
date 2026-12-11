# L23: Convolutional Neural Networks: Layers, MNIST in Keras, Why CNNs, Types of Convolution, Pooling

**Multimedia Computing · Week 14 · 43 slides · Dr. Minhaz Uddin Ahmed**
Source: [week14 - Multimedia Computing L23 (convolutional neural networks).pptx](../slides/week14%20-%20Multimedia%20Computing%20L23%20(convolutional%20neural%20networks).pptx) *(19.4 MB)*

The eClass file was called "ML and DL 23". L22 ended with a few CNN slides (convolution, padding, stride,
pooling, famous networks). This lecture is all about CNNs. It has four parts:

- **The CNN pipeline** (3–11): input → convolution → pooling → flatten → fully connected → output, each
  with an animation. Slides 5 and 7 are copies of L22's slides 79 and 82.
- **A first CNN in code** (10–13): the **MNIST** handwritten-digit data set and a 5-layer Keras model.
- **Why CNNs work** (14–24): fewer parameters, translation invariance, filters and kernels, the receptive
  field of 3 × 3 kernels, a worked Sobel convolution, convolution on an RGB image, stride. Slides 25–26 are
  copies of L22's slides 81 and 80.
- **Kinds of convolution and pooling** (27–39): standard 2-D, **depthwise**, **pointwise (1 × 1)**,
  **depthwise separable**, **dilated** and **transposed** convolution; pooling.

Almost every slide is a picture (bullets pasted as images, plus GIF animations from animatedai.github.io
and mlnotebook.github.io, named in the speaker notes). The text extractor gets only titles, so everything
below was read off the rendered slides. A rendered GIF shows only its **first frame**, so open the pptx in
PowerPoint to see slides 6, 8, 9, 11, 23 and 34 move. **L24 repeats slides 3–38 of this deck** (in a
slightly different order) and then continues; its summary points back here for those.

## The practice code

There is no practice file; the code downloads MNIST itself (`mnist.load_data()` fetches about 11 MB the
first time). It needs **TensorFlow 2** (`pip install tensorflow`). I did not run it (TensorFlow is not
installed on this machine), so the numbers below are worked out by hand. *(mine)*

```python
(x_train, y_train), (x_test, y_test) = mnist.load_data()  # 60,000 + 10,000 grey images, 28 x 28, values 0-255
x_train = x_train.reshape(-1, 28, 28, 1) / 255.0          # add a channel axis (1 = grey) and scale to 0-1
y_train = to_categorical(y_train)                          # label 3 -> [0,0,0,1,0,0,0,0,0,0] (one-hot, L22 slide 38)
model = Sequential([
    Conv2D(32, (3, 3), activation='relu', input_shape=(28, 28, 1)),  # 32 learned 3x3 filters
    MaxPooling2D((2, 2)),                                             # halve width and height
    Flatten(),                                                        # 3-D feature maps -> one long vector
    Dense(128, activation='relu'),                                    # fully connected hidden layer
    Dense(10, activation='softmax')])                                 # one probability per digit 0-9
model.compile(optimizer='adam', loss='categorical_crossentropy', metrics=['accuracy'])
model.fit(x_train, y_train, epochs=10, batch_size=32, validation_data=(x_test, y_test))
test_loss, test_acc = model.evaluate(x_test, y_test)
```

What happens to one image, layer by layer *(mine, by the formulas below)*:

| Layer | Output shape | Parameters | How |
|---|---|---|---|
| Input | 28 × 28 × 1 | 0 | |
| Conv2D(32, 3 × 3) | **26 × 26 × 32** | **320** | no padding: 28 − 3 + 1 = 26; 3·3·1 weights + 1 bias = 10 per filter, × 32 |
| MaxPooling2D(2 × 2) | **13 × 13 × 32** | 0 | 26 / 2 = 13 |
| Flatten | **5,408** | 0 | 13 · 13 · 32 |
| Dense(128) | 128 | **692,352** | 5,408 · 128 + 128 |
| Dense(10) | 10 | **1,290** | 128 · 10 + 10 |
| **Total** | | **693,962** | |

Note where the parameters are: the convolution layer has 320, the first Dense layer **99.8%** of all of
them. That is slide 15's point in numbers: a fully connected layer on a whole image is expensive, a
convolution is cheap because its 3 × 3 weights are **shared** across every position.

`batch_size=32` gives 60,000 / 32 = **1,875** weight updates per epoch, 18,750 over 10 epochs (L22 slide
74). The code runs on TensorFlow 2.x. On Keras 3 (TensorFlow 2.16 and later) `input_shape=` in a layer gives
a warning; the new style is `Sequential([Input((28, 28, 1)), Conv2D(...), ...])`. The deck shows no output
for this model.

## Outline

| Slides | Topic |
|---|---|
| 1–2 | Title. Contents: network architecture, CNN, fully connected layer, pooling layer, MNIST (the fully connected part is in L24, not here) |
| 3 | **CNN components**: input → convolution → pooling → fully connected → output. Convolution + pooling = **feature extraction**; fully connected + output = **classification**. A CNN is a neural network for recognising images. Notes: "dense layers" = fully connected layers |
| 4 | **Input layer**: a pixel-art dog and its grid of grey values (0–255); the raw image enters the network as numbers |
| 5 | Kernel and convolution: same as L22 slide 79 (5 × 5 binary image, kernel `[[1,0,1],[0,1,0],[1,0,1]]`, first value 4) |
| 6 | **Convolution layer** (animation): a 3 × 3 kernel slides over the image and each position gives one output value. The first frame shows the Sobel kernel `[[−1,−2,−1],[0,0,0],[1,2,1]]` giving **155**. Worked below |
| 7–8 | **Max pooling**: L22 slide 82's 4 × 4 → 2 × 2 example, then an animation of a 2 × 2 max window moving over a feature map. Pooling reduces the width and height |
| 9 | **Flatten** (animation): a 4 × 4 grid of numbers unrolled into one column of 16, so a Dense layer can take it |
| 10 | **MNIST**: 60,000 training and 10,000 test images of handwritten digits, 28 × 28 pixels. A grid of sample digits 0–9 |
| 11 | **Classification** (animation): a digit "9" fed as **784** = 28 × 28 inputs into a fully connected network with 10 outputs (0–9); output 9 lights up. Notes: a YouTube explainer |
| 12–13 | **Practice code** (above). Notes: the Wikipedia MNIST page |
| 14 | **Why CNN**: plain ("vanilla") networks ignore where pixels are relative to each other; CNNs use that spatial structure, capture local patterns with filters and learn a **hierarchy** of features |
| 15 | **Parameter efficiency reduces overfitting**: fully connected layers connect everything, so they have many parameters, cost and risk of overfitting. CNNs use **shared weights** and pooling |
| 16–17 | **Translation invariance**: an object (a "4") can appear anywhere. Plain networks can't cope; convolution and pooling let a CNN recognise a feature wherever it is (the slides add "and orientation", see errors) |
| 18 | **CNN advantage**: learns spatial information and hierarchies, good at classification and recognition |
| 19 | **Filters and kernels**: a filter is a small matrix of **trainable weights**; it has one **kernel** per input channel, so its **depth equals the input depth**. Picture: input depth 3 × two filters → output depth 2 |
| 20 | Filters learn **low-level** features (edges, colours) in early layers, **mid-level** (textures, parts) and **high-level** (object parts) later. Picture: learned filters at three depths for a fish. Many filters run in parallel; 3 × 3 balances receptive field and cost |
| 21 | **Receptive field** = the input area that affects one output value. A 3 × 3 kernel sees its immediate neighbours. **Two stacked 3 × 3 layers see 5 × 5**, like one 5 × 5 layer, with fewer parameters (worked below) |
| 22 | **Convolution** worked: a 5 × 5 input, the Sobel kernel `[[−1,0,1],[−2,0,2],[−1,0,1]]`, element-wise products, sum = 235 (wrong, see errors) |
| 23 | **Convolution on an RGB image** (Andrew Ng's slide): a **6 × 6 × 3** image * a **3 × 3 × 3** filter (27 numbers) = a **4 × 4** output. One filter gives one 2-D map, whatever the input depth |
| 24 | **Stride**: how many pixels the filter moves. 7 × 7 input with a 3 × 3 filter: stride 1 → **5 × 5**, stride 2 → **3 × 3**. Bigger strides are cheaper but lose detail |
| 25–26 | Copies of L22 slides 81 (1-D stride example) and 80 (padding; the same three wrong output values) |
| 27 | **Standard 2-D convolution**: the filter is as deep as the input, multiply element-wise and sum over all channels, one output value per position. Captures edges, corners, textures |
| 28–29 | **Depthwise convolution**: **each input channel gets its own 2-D kernel**; the outputs are stacked, so there are as many output channels as input channels. Far fewer computations and parameters. Notes: "a separate kernel for each input channel" |
| 30–31 | **Pointwise convolution = 1 × 1 convolution**: changes the **number of channels** (depth) without changing width and height; mixes the channels at each pixel |
| 32 | **Depthwise separable convolution** = depthwise (spatial filtering, per channel) followed by pointwise (combine channels). Much cheaper than standard convolution; used in **MobileNet** |
| 33–34 | **Dilated (atrous) convolution**: spread the kernel taps apart by a **dilation factor**, so the receptive field grows with **no extra parameters**. Used in segmentation and detection. The animation shows a 3 × 3 kernel with gaps of 1 |
| 35–36 | **Transposed convolution**: makes the output **larger** than the input (upsampling) with a learnable filter. Used in segmentation and generative models. The animation pads a small input with zeros and slides a kernel over it to get a bigger map |
| 37 | Summary of the convolution types |
| 38 | **Pooling layers**: make feature maps smaller (faster), add some spatial invariance, together with convolution build a hierarchy; deeper layers have wider receptive fields |
| 39 | **Max pooling**: the most common; a small window slides over the feature map and keeps its maximum; keeps strong features and tolerates **small** shifts |
| 40–41 | References: *Deep Learning* (Goodfellow, Bengio, Courville); the PyImageSearch COVID X-ray tutorial; a Kaggle chest X-ray (pneumonia) data set |
| 42–43 | Questions, thank you |

## Formulas to know

| Thing | Formula / fact |
|---|---|
| Conv output size *(mine; L22)* | `(N − K + 2P) / S + 1` for input N, kernel K, padding P, stride S (round down). 28, K = 3 → 26; 7, K = 3, S = 2 → 3 (slide 24) |
| Conv layer parameters *(mine)* | `K × K × C_in × C_out + C_out` (weights + one bias per filter). MNIST layer: 3·3·1·32 + 32 = 320 |
| One filter on RGB (23) | 3 × 3 × 3 = **27** weights (+ 1 bias); output depth 1 per filter; output depth = **number of filters** |
| Max pool 2 × 2, stride 2 | halves width and height; no parameters. 26 → 13 |
| Flatten | H × W × C values in one vector: 13 · 13 · 32 = 5,408 |
| Dense layer parameters | inputs × units + units (L22 slide 44) |
| Receptive field of n stacked 3 × 3 layers *(mine)* | `2n + 1` (stride 1): 1 layer 3, 2 layers **5**, 3 layers **7** |
| Two 3 × 3 vs one 5 × 5 *(mine)* | with C channels in and out: 2 · 9C² = **18C²** vs **25C²** weights, 28% fewer, plus an extra ReLU in between |
| Depthwise conv parameters *(mine)* | `K × K × C_in` (one 2-D kernel per channel) |
| Pointwise (1 × 1) parameters *(mine)* | `C_in × C_out` |
| Depthwise separable *(mine)* | `K²·C_in + C_in·C_out` instead of `K²·C_in·C_out`; the ratio is `1/C_out + 1/K²` |
| Dilated kernel span *(mine)* | a K × K kernel with dilation d covers `K + (K − 1)(d − 1)`: 3 × 3 with d = 2 covers **5 × 5**, d = 4 covers 9 × 9, still 9 weights |
| Transposed conv output size *(mine)* | `(N − 1)·S − 2P + K`. Input 2 × 2, K = 3, S = 1, P = 0 → 4 × 4; with S = 2, P = 0, K = 2 → 4 × 4 (doubles) |

### Worked: the Sobel convolutions (slides 6 and 22) *(mine, checked)*

The top-left 3 × 3 block of the input on slide 6 is:

```
0  0 75          (slide 22's copy prints 25 in the middle of the top row; with
0 75 80           slide 22's kernel that cell is multiplied by 0, so it doesn't matter)
0 75 80
```

**Slide 6**, kernel `[[−1,−2,−1],[0,0,0],[1,2,1]]` (Sobel, vertical change):
top row −(1·0 + 2·0 + 1·75) = −75; middle row × 0 = 0; bottom row 1·0 + 2·75 + 1·80 = 230.
Sum = −75 + 230 = **155**, as on the slide.

**Slide 22**, kernel `[[−1,0,1],[−2,0,2],[−1,0,1]]` (Sobel, horizontal change):
top row −0 + 75 = 75; middle row −2·0 + **2·80 = 160**; bottom row −0 + 80 = 80.
Sum = 75 + 160 + 80 = **315**. The slide writes 80 in the middle and gets 235 (see errors).

These are L11's Sobel edge kernels. A CNN starts with random numbers in the kernel and *learns* values
like these (slide 20's "low-level features" are mostly edge detectors).

### Worked: parameter savings *(mine)*

A 3 × 3 convolution from 32 channels to 64 channels:

- Standard: 3 · 3 · 32 · 64 = **18,432** weights.
- Depthwise separable: depthwise 3 · 3 · 32 = 288, then pointwise 32 · 64 = 2,048, total **2,336**.
- About **7.9 times fewer**, matching `1/64 + 1/9 ≈ 0.127`. This is why MobileNet (slide 32) runs on phones.

### Which convolution does what

| Type | Changes width/height? | Changes depth? | Typical use |
|---|---|---|---|
| Standard 2-D | shrinks unless padded | yes, to the number of filters | every CNN |
| Depthwise | shrinks unless padded | **no** (one kernel per channel) | first half of a separable conv |
| Pointwise 1 × 1 | **no** | **yes** | reduce or increase channels; ResNet bottlenecks (L22 slide 86), Inception |
| Depthwise separable | like standard | yes | MobileNet, light models |
| Dilated | like standard | yes | segmentation, bigger context for free |
| Transposed | **grows** | yes | upsampling in segmentation, image generation |

## What to know for the exam

- The order of layers in a CNN (conv → pool → flatten → dense → softmax) and what each does.
- Compute a convolution by hand, including a Sobel kernel; compute output size with padding and stride.
- Count parameters of a Conv2D and a Dense layer; trace the MNIST model's shapes (26 × 26 × 32 → 13 × 13 ×
  32 → 5,408 → 128 → 10).
- Why CNNs beat plain networks on images: shared weights (fewer parameters, less overfitting), local
  patterns, translation invariance, feature hierarchy.
- Filter depth = input depth; number of filters = output depth. RGB example: 6 × 6 × 3 * 3 × 3 × 3 = 4 × 4.
- Receptive field; two 3 × 3 layers = 5 × 5 receptive field with fewer weights.
- Depthwise, pointwise, depthwise separable, dilated and transposed convolution: one sentence each and
  which one changes size or depth.
- Max pooling: what it keeps and what invariance it gives.

## ⚠️ Things that are wrong or loose in the deck

- **Slide 22's convolution has a wrong product and sum.** The middle row of the Sobel kernel is `−2, 0, 2`,
  so 80 × 2 = **160**, not 80, and the sum is **315**, not 235. (235 is what you get if you forget the 2.)
  Slide 6 uses the same input with the other Sobel kernel and gets its 155 right.
- **Slide 26 repeats L22 slide 80's padded output with the same three wrong numbers.** The correct 5 × 5
  result is `[[2,2,3,1,1],[1,4,3,4,1],[1,2,4,3,3],[1,2,3,4,1],[0,2,2,1,1]]` (row 3 column 1 is 1, row 5
  column 1 is 0, row 5 column 3 is 2). Details in the L22 summary.
- **The MNIST code validates on the test set.** `validation_data=(x_test, y_test)` shows the test images
  after every epoch, and the same set is then used for the "final" score. L22 slides 55 and 75–76 say the
  test set must be kept for one final evaluation. Use `validation_split=0.1` (the last 10% of the training
  data) instead.
- **Slides 16–17 say CNNs recognise objects "regardless of their position or orientation".** Convolution
  handles **position**: the same filter runs everywhere, so a shifted object gives a shifted feature map
  (strictly, *equivariance*), and pooling then tolerates **small** shifts (slide 39 says "small
  translations" correctly). CNNs are **not** rotation invariant: a filter that finds vertical edges doesn't
  find horizontal ones. Networks learn rotations only from rotated training examples (data augmentation,
  L24 slide 60).
- **Slide 21 says two 3 × 3 layers are "as effective as" one 5 × 5.** They have the same **receptive field**
  (5 × 5), with fewer weights (18C² vs 25C²) and an extra non-linearity. They are not the same function:
  not every 5 × 5 filter can be written as two 3 × 3 ones.
- **Slide 10 calls MNIST "black and white".** The original NIST images were; MNIST's are **greyscale
  0–255** after anti-aliasing (which is why the code divides by 255). The digits are scaled into a 20 × 20
  box and centred in the 28 × 28 image.
- **Slide 2 promises a "fully connected layer" section** that isn't in this deck. It is in L24 (slides
  49–55).
- **Slide 41's references don't match the deck.** The COVID X-ray tutorial and the Kaggle pneumonia data
  set are not used anywhere in L23; the MNIST source is only in slide 12's speaker notes.

## Links to other lectures

- **L11**: the Sobel kernels of slides 6 and 22 are L11's edge detectors; convolution and borders
  (padding) are L11's filtering.
- **L21**: SIFT's descriptor is a hand-made "feature hierarchy" (gradients → histograms). A CNN learns its
  own; slide 20's low-level filters look like L21's oriented gradients.
- **L22**: layers, weights and biases, ReLU and softmax, cross-entropy, batch and epoch, train/validation/
  test, and the first CNN slides (79–86), which slides 5, 7, 25 and 26 repeat.
- **L24**: repeats slides 3–38 of this deck, then adds pooling variants, more activation functions, fully
  connected layers, fine-tuning, a CIFAR-10 CNN and YOLO.
