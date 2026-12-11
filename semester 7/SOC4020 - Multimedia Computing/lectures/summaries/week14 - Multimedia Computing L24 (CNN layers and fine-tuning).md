# L24: CNN Layers in Depth: Pooling Types, Activation Functions, Fully Connected Layers, Fine-Tuning, CIFAR-10, YOLO

**Multimedia Computing · Week 14 · 73 slides · Dr. Minhaz Uddin Ahmed**
Source: [week14 - Multimedia Computing L24 (CNN layers and fine-tuning).pptx](../slides/week14%20-%20Multimedia%20Computing%20L24%20(CNN%20layers%20and%20fine-tuning).pptx) *(25.0 MB)*

The eClass file was called "ML and Deep learning_lec24". **Slides 3–36 repeat L23** (the same pictures,
reordered), so they are only mapped below; read the [L23 summary](week14%20-%20Multimedia%20Computing%20L23%20(convolutional%20neural%20networks).md)
for them. The new material is in five parts:

- **Pooling in depth** (35–41): max, average, **global average** and **adaptive** pooling, with small
  numeric examples.
- **Activation functions** (42–48): ReLU, sigmoid and tanh again with plots, plus **GELU**, **SiLU (Swish)**
  and **ReLU6**.
- **Fully connected layers** (49–55): flatten, weight matrix and bias vector, `output = W·input + b`, the
  output layer.
- **Fine-tuning a pre-trained CNN** (56–60): what it is, how it works (freeze, add, retrain), benefits and
  what to watch.
- **Code and an exercise** (61–69): a 3-convolution CNN on **CIFAR-10** with its training curves, then an
  exercise to detect objects in a video, with **YOLO** as the hint.

As in L23, the bullets are pasted as pictures, so everything below was read off the rendered slides.
Speaker notes exist on slides 4–6, 9, 28, 36, 48, 57, 61–63 and 69 and are covered below.

## The practice code (slides 62–66)

No file is needed: `cifar10.load_data()` downloads CIFAR-10 (about 170 MB) the first time. It needs
TensorFlow 2. I did not run it (TensorFlow is not installed here); shapes and parameter counts below are
worked out by hand. *(mine)*

```python
(x_train, y_train), (x_test, y_test) = cifar10.load_data()  # 50,000 + 10,000 colour images, 32 x 32 x 3
x_train = x_train.astype('float32') / 255.0                 # pixel values 0-255 -> 0-1
y_train = tf.keras.utils.to_categorical(y_train, 10)        # one-hot, 10 classes
model = models.Sequential()
model.add(layers.Conv2D(32, (3, 3), activation='relu', input_shape=(32, 32, 3)))
model.add(layers.MaxPooling2D((2, 2)))
model.add(layers.Conv2D(64, (3, 3), activation='relu'))
model.add(layers.MaxPooling2D((2, 2)))
model.add(layers.Conv2D(128, (3, 3), activation='relu'))
model.add(layers.Flatten())
model.add(layers.Dense(128, activation='relu'))
model.add(layers.Dense(10, activation='softmax'))
model.compile(optimizer='adam', loss='categorical_crossentropy', metrics=['accuracy'])
history = model.fit(x_train, y_train, epochs=10, batch_size=64, validation_data=(x_test, y_test))
```

Slide 65 then evaluates on the test set and plots `history.history['accuracy']`, `['val_accuracy']`,
`['loss']` and `['val_loss']` against the epoch. The speaker notes explain: one-hot means all zeros except
a 1 at the label's index; `(1000, 32, 32, 3)` means 1,000 images of 32 × 32 pixels with 3 colour channels;
32 filters learn 32 kinds of feature; pooling shrinks the maps so there are fewer parameters.

What `model.summary()` prints *(mine, by hand; "valid" convolution, pooling rounds down)*:

| Layer | Output shape | Parameters |
|---|---|---|
| Conv2D(32) | 30 × 30 × 32 | 3·3·3·32 + 32 = **896** |
| MaxPooling2D | 15 × 15 × 32 | 0 |
| Conv2D(64) | 13 × 13 × 64 | 3·3·32·64 + 64 = **18,496** |
| MaxPooling2D | **6 × 6 × 64** (13 / 2 rounds down) | 0 |
| Conv2D(128) | 4 × 4 × 128 | 3·3·64·128 + 128 = **73,856** |
| Flatten | 2,048 | 0 |
| Dense(128) | 128 | 2,048·128 + 128 = **262,272** |
| Dense(10) | 10 | **1,290** |
| **Total** | | **356,810** |

Half the size of L23's MNIST model (693,962) even though the images are bigger and in colour: the three
convolution-and-pool stages shrink 32 × 32 to 4 × 4 before the Dense layer. `batch_size=64` gives
ceil(50,000 / 64) = **782** updates per epoch.

**Reading slide 66's output.** Test accuracy **0.72**. Training accuracy climbs steadily from 0.45 to about
0.84; validation accuracy flattens at about 0.72 from epoch 6. Training loss keeps falling (1.5 → 0.45),
but validation loss bottoms out near 0.82 at epoch 6 and then **rises**. A growing gap between training and
validation curves is **overfitting**: the model starts memorising the training images. Stopping around
epoch 6 (`tf.keras.callbacks.EarlyStopping(patience=2, restore_best_weights=True)`) or adding data
augmentation and dropout would help. *(mine)*

## Outline

| Slides | Topic |
|---|---|
| 1–2 | Title. Contents: architecture, CNN, convolutional layer, role of pooling, role of fully connected layers, fine-tuning, CIFAR-10, YOLO |
| 3–8 | = L23 slides 3, 4, 6, 8, 9, 11: CNN components, input layer, convolution animation (Sobel, 155), pooling animation, flatten, MNIST classification |
| 9–20 | = L23 slides 14–25: why CNNs, parameter efficiency, translation invariance, CNN advantage, filters and kernels, receptive field, Sobel convolution (**235, should be 315**), RGB convolution, stride. Slide 9's notes: a "vanilla" network is the plain fully connected kind, like many logistic regressions joined together |
| 21–22 | = L23 slides 5 and 26 (convolution by hand; padding with **the same three wrong output values**) |
| 23–34 | = L23 slides 27–38: standard, depthwise, pointwise, depthwise separable, dilated and transposed convolution; pooling layers |
| 35 | **Max pooling** example: 4 × 4 map → 2 × 2. Worked below |
| 36 | = L22 slide 82 / L23 slide 7 (max pooling 4 × 4 → `[[6, 8], [3, 4]]`) |
| 37 | Max pooling bullets (= L23 slide 39) next to slide 35's example |
| 38 | **Average pooling**: keep the **mean** of each window. Balances strong and weak features; smoother; good when general information matters. Example 4 × 4 → 2 × 2 (one value rounded, see errors) |
| 39 | **Global average pooling (GAP)**: average the **whole** feature map into **one number per channel**. Captures global context; used just before the final classifier instead of Flatten + big Dense layers, so far fewer parameters. Example 4 × 4 → one value (wrong, see errors) |
| 40 | **Adaptive pooling**: you choose the **output size**; the window size and stride are worked out from the input size. Useful when input sizes vary |
| 41 | Summary: max keeps strong features, average is smoother, GAP gives global context, adaptive gives flexibility |
| 42 | **ReLU** `max(0, x)`: keeps only positive values, gives **sparse** activations, avoids the vanishing gradient, learns fast. Problem: **"dead neurons"** that output 0 forever |
| 43 | **Sigmoid** `1/(1 + e⁻ˣ)`: range 0–1, smooth and differentiable, but **vanishing gradient** for large \|x\| makes learning slow |
| 44 | **Tanh** `(eˣ − e⁻ˣ)/(eˣ + e⁻ˣ)`: range −1 to 1, **zero-centred**, also has the vanishing gradient, usually better than sigmoid |
| 45 | **GELU** `0.5x(1 + tanh(√(2/π)(x + 0.044715x³)))`: like ReLU for large positive x, slightly **negative** for negative x, popular in **Transformers** |
| 46 | **SiLU (Swish)** `x · 1/(1 + e⁻ˣ)` = x·σ(x): "self-gated", smooth, dips slightly below 0, often better than ReLU |
| 47 | **ReLU6** `min(max(0, x), 6)`: ReLU capped at 6; bounded output, good for **low-precision** (mobile) networks |
| 48 | Summary table of the six, plus a cartoon of 12 activations (sigmoid, tanh, step, softplus, ReLU, softsign, ELU, log-sigmoid, swish, sinc, leaky ReLU, mish). Notes: "sparsity = not spread out" |
| 49–50 | **Fully connected layers**: take the features found by the conv layers, combine them and map them to the output; in classification they turn the feature maps into a **probability distribution** over the classes |
| 51 | **Flattening**: a 3 × 3 pooled map `[[1,1,0],[4,2,1],[0,2,1]]` → the column `1,1,0,4,2,1,0,2,1` (row by row) |
| 52 | **Weight matrix W (n × m)**, n = neurons, m = length of the flattened vector; **bias vector b** of length n. Both are learned |
| 53 | **`output = W · input + b`**: each output is a weighted sum of all inputs plus a bias |
| 54 | **Output layer**: one neuron per class, its own activation (**softmax** for multi-class), the highest probability is the prediction. Picture: Dog vs Cat |
| 55 | Summary of fully connected layers |
| 56 | **Fine-tuning**: start from a **pre-trained CNN** instead of training from scratch. Best for **small data sets** or when training a big CNN would cost too much |
| 57 | **Lifecycle**: data preparation → training → evaluation → back to data preparation. Notes: k-fold cross-validation |
| 58 | **How it works**: (1) pick a model pre-trained on **ImageNet** (VGG, ResNet, Inception); (2) **freeze** the early layers, which hold generic features (edges, textures, shapes); (3) **add new layers** (e.g. fully connected) for the new task, trained from scratch; (4) train the new layers **plus the last few** pre-trained layers on the new data, with a **smaller learning rate** |
| 59 | Benefits: faster training, better performance on small data sets, less overfitting |
| 60 | Watch out for: data set size, **similarity** between the new task and the original one, learning rate and batch size, **data augmentation** to enlarge the data set |
| 61 | **CIFAR-10**: 60,000 colour images, 32 × 32, **10 classes** (airplane, automobile, bird, cat, deer, dog, frog, horse, ship, truck), 6,000 per class; **50,000 train, 10,000 test**. Notes: the dataset's Toronto page |
| 62–65 | Practice code (above) |
| 66 | Output: test accuracy 0.72 and the two training plots (read above) |
| 67 | **Exercise: detect objects in a video**. The screenshot is a sea video frame with the top-5 ImageNet labels ("sandbar" 25.885, "alp" 13.853, "valley", "seashore", "volcano"), which is classification, not detection |
| 68 | **Hint: YOLO**. Older detectors apply a classifier many times at different places and scales (L19–L20's sliding window); YOLO applies the network **once** |
| 69 | YOLO output: apples and oranges with boxes and scores (apple 0.97, orange 0.99, …). Notes: trained on the **COCO** data set |
| 70–73 | References (*Deep Learning* book, PyImageSearch, CIFAR page), questions, thank you |

## Formulas to know

| Thing | Formula / fact |
|---|---|
| Max / average pooling (35, 38) | each k × k window → its maximum / its mean. 2 × 2 with stride 2 halves width and height; **no parameters** |
| Global average pooling (39) | one number per channel: `(1/(H·W)) Σ` over the whole map. An H × W × C tensor becomes a vector of length C |
| Adaptive pooling (40) *(window rule mine, as in PyTorch)* | for input length N and output length M, output cell i pools from `floor(i·N/M)` to `ceil((i+1)·N/M)`. PyTorch: `nn.AdaptiveAvgPool2d((M, M))` |
| ReLU (42) | `max(0, x)`; gradient 1 for x > 0, 0 for x < 0 (so a neuron stuck at x < 0 stops learning: "dead") |
| Sigmoid (43) | `σ(x) = 1/(1 + e⁻ˣ)`, range (0, 1); gradient `σ(1 − σ)` ≤ 0.25 *(mine)* |
| Tanh (44) | `(eˣ − e⁻ˣ)/(eˣ + e⁻ˣ)`, range (−1, 1); tanh(x) = 2σ(2x) − 1 *(mine)* |
| GELU (45) | exact `x·Φ(x)` (Φ = standard normal CDF) *(mine)*; the slide's tanh form is the usual approximation. GELU(1) ≈ **0.841**, GELU(−1) ≈ **−0.159** |
| SiLU / Swish (46) | `x·σ(x)`. SiLU(1) = **0.731**, SiLU(−1) = **−0.269**; minimum about −0.28 near x = −1.28 *(mine)* |
| ReLU6 (47) | `min(max(0, x), 6)`: ReLU6(−2) = 0, ReLU6(3) = 3, ReLU6(8) = **6** |
| Fully connected (52–53) | `y = W x + b`, W is n × m (n outputs, m inputs), b has n entries; parameters = n·m + n. Same thing as L22's `WᵀX + B` with W stored the other way round *(mine)* |
| Conv / Dense parameter counts *(mine; L23)* | Conv: `K·K·C_in·C_out + C_out`; Dense: `inputs·units + units` |

### Worked: pooling (slides 35, 38, 39) *(checked by script)*

Max pooling, 2 × 2 windows, stride 2, on `[[1,3,2,9],[7,4,1,5],[8,5,2,3],[4,2,1,4]]`:
max(1, 3, 7, 4) = **7**, max(2, 9, 1, 5) = **9**, max(8, 5, 4, 2) = **8**, max(2, 3, 1, 4) = **4**.
The slide's animation stops before the last cell; it is 4.

Average pooling on `[[4,6,4,6],[6,8,4,2],[5,7,3,0],[4,4,1,1]]`:
(4 + 6 + 6 + 8)/4 = **6**, (4 + 6 + 4 + 2)/4 = **4**, (5 + 7 + 4 + 4)/4 = **5**,
(3 + 0 + 1 + 1)/4 = **1.25** (the slide shows 1).

Global average pooling on `[[3,5,1,3],[4,9,8,2],[5,2,2,1],[8,6,7,6]]`:
row sums 12 + 23 + 10 + 27 = 72, and 72 / 16 = **4.5** (the slide shows 4).

Why GAP saves parameters *(mine)*: in the CIFAR model, Flatten gives 2,048 numbers and the Dense(128) layer
needs 262,272 weights. GAP on the 4 × 4 × 128 output gives just 128 numbers, so a Dense(10) right after it
needs only 128·10 + 10 = **1,290**.

### Worked: activations at a few points *(mine, checked)*

| x | ReLU | ReLU6 | Sigmoid | Tanh | SiLU | GELU |
|---|---|---|---|---|---|---|
| −2 | 0 | 0 | 0.119 | −0.964 | −0.238 | −0.045 |
| −1 | 0 | 0 | 0.269 | −0.762 | −0.269 | −0.159 |
| 0 | 0 | 0 | 0.5 | 0 | 0 | 0 |
| 1 | 1 | 1 | 0.731 | 0.762 | 0.731 | 0.841 |
| 8 | 8 | **6** | 0.9997 | 1.000 | 7.997 | 8.000 |

The three new ones (GELU, SiLU, ReLU6) all behave like ReLU for large positive x; GELU and SiLU are smooth
and let small negative values through, ReLU6 caps the top.

### Fine-tuning in code *(mine, not run; the deck has no fine-tuning code)*

Slides 56–60 describe fine-tuning in words only, and the practice code trains from scratch. In Keras the
four steps of slide 58 look like this (CIFAR-10 arrays as above):

```python
base = tf.keras.applications.MobileNetV2(input_shape=(96, 96, 3), include_top=False,
                                         weights='imagenet')   # (1) pre-trained on ImageNet, no classifier
base.trainable = False                                          # (2) freeze it
model = tf.keras.Sequential([
    tf.keras.Input((32, 32, 3)),
    tf.keras.layers.Resizing(96, 96),                # MobileNetV2's ImageNet weights expect 96-224 px
    tf.keras.layers.Rescaling(2.0, offset=-1.0),     # 0..1 -> -1..1, the range MobileNetV2 was trained on
    base,
    tf.keras.layers.GlobalAveragePooling2D(),        # slide 39
    tf.keras.layers.Dense(10, activation='softmax')])  # (3) new layer for the new task
model.compile(tf.keras.optimizers.Adam(1e-3), 'categorical_crossentropy', metrics=['accuracy'])
model.fit(x_train, y_train, epochs=3, validation_split=0.1)
base.trainable = True                                # (4) unfreeze only the last 20 layers ...
for layer in base.layers[:-20]:
    layer.trainable = False
model.compile(tf.keras.optimizers.Adam(1e-5), 'categorical_crossentropy', metrics=['accuracy'])
model.fit(x_train, y_train, epochs=3, validation_split=0.1)   # ... with a 100x smaller learning rate
```

You must call `compile` again after changing `trainable`, or the change has no effect.

### YOLO in one paragraph *(mine; the deck gives two bullets and a picture)*

A sliding-window detector (L19, L20) runs a classifier on thousands of windows at many sizes. **YOLO ("You
Only Look Once")** runs **one** CNN **once** on the whole image. The network divides the image into a grid;
every grid cell predicts a few boxes (x, y, width, height), a confidence that the box holds an object, and
class probabilities. Boxes below a score threshold are dropped and overlapping boxes of the same class are
merged by **non-maximum suppression** (the same idea as L21's Harris step 5). Because it is one forward
pass, it runs in real time on video, which is what slide 67's exercise needs. The **COCO** data set (slide
69's notes) has 80 object classes, including apple and orange.

## What to know for the exam

- Max vs average vs global average vs adaptive pooling: what each computes; do them by hand on a 4 × 4.
- Why GAP before the classifier saves parameters.
- ReLU, sigmoid, tanh, GELU, SiLU, ReLU6: formula, range, one strength and one weakness each (dead neurons,
  vanishing gradient, bounded output).
- Flatten, `y = Wx + b`, the shape of W and b, and the output layer (one neuron per class, softmax).
- Fine-tuning: the four steps (pre-trained model, freeze, new head, retrain top layers with a small learning
  rate) and when it helps (small data set, similar task).
- CIFAR-10's numbers (60,000 images, 32 × 32 × 3, 10 classes, 50,000 / 10,000); trace the practice CNN's
  shapes and parameters.
- Read training curves: a widening gap between training and validation accuracy, or validation loss going
  up, means overfitting.
- YOLO vs sliding window: one pass vs many.

## ⚠️ Things that are wrong or loose in the deck

- **Slide 39's global average pooling result is wrong.** The 16 numbers sum to 72, so the average is
  **4.5**, not 4.
- **Slide 38's average pooling rounds one value without saying so.** The bottom-right window
  (3, 0, 1, 1) averages to **1.25**; the slide shows 1. Average pooling does not round.
- **The two mistakes copied from L23 are still here.** Slide 17's Sobel sum should be **315**, not 235
  (2 × 80 = 160 in the middle row), and slide 22's padded output has three wrong values (see the L22 and
  L23 summaries).
- **The CIFAR code validates on the test set, and slide 66 shows the result.** `validation_data=(x_test,
  y_test)` means the "validation" curve *is* the test set, so the final "test accuracy 0.72" is the last
  point of a curve that was watched during training. L22 slides 55 and 75–76 say keep the test set for the
  end. Use `validation_split=0.1`.
- **Slide 66 shows overfitting and the deck doesn't say so.** Validation loss rises after about epoch 6
  while training loss keeps falling, and training accuracy (0.84) pulls away from validation (0.72).
- **Slide 58 says the learning rate is reduced "to avoid overfitting".** The main reason is to avoid
  **destroying the pre-trained weights**: large updates would wipe out the ImageNet features the whole
  method relies on. (Smaller steps don't by themselves prevent overfitting.)
- **Slides 56 and 60 seem to disagree on data size.** Slide 56 says fine-tuning is for **small** data sets;
  slide 60 says "a larger dataset is generally better". Both hold: more data always helps, and with
  **little** data you should freeze **more** layers and retrain fewer.
- **No fine-tuning code.** Slide 2 lists "Fine-Tuning CNN" and slides 56–60 explain it, but the CIFAR code
  trains a new CNN from random weights. A sketch is above.
- **Slide 67's "object detection" screenshot is image classification.** It shows five ImageNet labels
  with scores for the whole frame and no boxes. The scores (25.885, 13.853, …) are **percentages**, not
  probabilities between 0 and 1. Detection (slide 69) gives a box per object.
- **Slide 68 says YOLO "applies model once to multiple regions".** It applies the network once to the
  **whole image**; the grid cells are outputs of that single pass, not separate runs.
- **Slide 51 says flattening "concatenates elements along depth dimension".** Flatten unrolls **all**
  dimensions (rows, columns and channels) into one vector; the slide's own example is a single 3 × 3 map
  read row by row.
- **Slide 42's "promotes sparse representations, reducing overfitting"** is loose: sparsity can help, but
  ReLU is not a regulariser. Dropout and data augmentation are.

## Links to other lectures

- **L22**: activation functions (sigmoid, tanh, ReLU, leaky ReLU, ELU, softmax), `WᵀX + B`, cross-entropy,
  train/validation/test, batch and epoch, VGG/Inception/ResNet (the pre-trained models of slide 58).
- **L23**: slides 3–36 of this deck are L23's slides; the convolution types and the MNIST CNN are there.
- **L19 and L20**: sliding-window detection, which YOLO replaces (slide 68); ROC and confusion tables to
  evaluate a detector.
- **L21**: non-maximum suppression (Harris step 5), also used by YOLO to remove duplicate boxes.
- **L14**: reading video frames with OpenCV, needed for slide 67's exercise.
