# L22: Machine Learning and Deep Learning: Learning Types, Perceptron, Neural Networks, Backpropagation, CNNs

**Multimedia Computing · Week 13 · 94 slides · Dr. Minhaz Uddin Ahmed**
Source: [week13 - Multimedia Computing L22 (deep learning).pptx](../slides/week13%20-%20Multimedia%20Computing%20L22%20(deep%20learning).pptx) *(15.6 MB)*

The eClass file was called "ML and Deep learning_lec22". This lecture switches from hand-made features
(Harris, SIFT, Haar in L20–L21) to features a network **learns by itself**. The deck has six parts:

- **What ML and deep learning are** (3–12): deep learning = neural networks with 3 or more layers, linear
  regression as the simplest model, AI ⊃ ML ⊃ deep learning, the ML pipeline.
- **Kinds of learning** (13–26): **supervised**, **unsupervised**, **semi-supervised** and
  **reinforcement** learning, with diagrams and example algorithms.
- **The perceptron and the ANN** (27–37): one neuron = weighted sum + activation; a network of them; a short
  history (backpropagation, max-pooling, the vanishing gradient).
- **How a network is built and trained** (38–78): input preprocessing, layers, counting weights and biases,
  the layer as a matrix product, **activation functions**, output layer size, train/validation/test split,
  weight initialisation, forward propagation, **loss and cost functions**, **backpropagation**, gradient
  descent, **batch and epoch** with a worked example.
- **Convolutional neural networks** (79–86): kernel and convolution, **padding**, **stride**, **max
  pooling**, then four famous CNNs (AlexNet, VGGNet, GoogLeNet, ResNet).
- **Code and frameworks** (87–92): an OpenCV DNN face detector, a TensorFlow layer snippet, a framework map,
  references.

Slides 38–49 and 55–78 are pictures of slides from another course pasted in whole, so the text extractor
gets only their titles. Everything below was read off the rendered slides. The deck gives **almost no
formulas** for training (no gradient-descent update, no loss formulas, no backpropagation maths), so the
formulas section fills them in and marks them *(mine)*. Speaker notes exist on slides 15, 52, 53, 79 and 88
and are covered below. Pictures worth opening in the pptx: the supervised/unsupervised diagrams (13, 17), the
biological vs artificial neuron (35), the weight table (44), the layer matrix (45), the activation plots (53),
the backpropagation diagrams (66, 69) and the CNN grids (79–82).

## The practice code

There is no practice file on eClass this week. The two code slides need files the deck doesn't ship.

**Slide 87** is a **DNN face detector**: a small CNN (an SSD detector on a ResNet-10 backbone, trained by
OpenCV on 300 × 300 images) instead of L20's Haar cascade. It expects two files in the working folder:
`deploy.prototxt` (the layer description) and `res10_300x300_ssd_iter_140000.caffemodel` (the trained
weights). Both come from OpenCV's `samples/dnn/face_detector` folder on GitHub. What each step does:

```python
net = cv2.dnn.readNetFromCaffe(config_file, model_file)     # load layers + weights (Caffe format)
cap = cv2.VideoCapture(0)                                   # webcam 0
ret, frame = cap.read()                                     # one frame; ret is False when none
blob = cv2.dnn.blobFromImage(frame, scalefactor=1.0, size=(300, 300),
                             mean=(104.0, 177.0, 123.0), swapRB=False, crop=False)
# resize to 300x300, subtract the mean B, G, R values the model was trained with, reorder to 1x3x300x300
net.setInput(blob)
detections = net.forward()                                  # shape (1, 1, N, 7)
confidence = detections[0, 0, i, 2]                         # column 2 = face probability
box = detections[0, 0, i, 3:7] * np.array([w, h, w, h])     # columns 3-6 = x1, y1, x2, y2 as fractions 0-1
```

So each of the N candidate boxes is a row of 7 numbers, and the code keeps rows with confidence > 0.5,
scales the box back to the frame's pixel size, and draws it with the confidence printed above.
*(mine, checked)* As written it does **not run anywhere**:

- **`np` is never imported.** The line `box = ... * np.array(...)` raises `NameError` the first time a face
  scores above 0.5. Add `import numpy as np`.
- **It mixes Colab and a desktop.** `cv2_imshow` comes from `google.colab` and only exists in Colab. But a
  Colab notebook runs on a server with no webcam, so `VideoCapture(0)` gives `ret = False` and the loop ends
  at once. `cv2.waitKey` does nothing there either. On your own PC, replace `cv2_imshow(frame)` with
  `cv2.imshow("faces", frame)` and delete the Colab import.
- **OpenCV 5.0 has no `readNetFromCaffe`.** My install (`opencv-python` 5.0.0) lists only `readNet`,
  `readNetFromONNX`, `readNetFromTensorflow`, `readNetFromTFLite` and `readNetFromModelOptimizer`. The Caffe
  loader is gone, so this line raises `AttributeError`. Use OpenCV 4.x (`pip install "opencv-python<5"`),
  where it works, or an ONNX face model.

**Slide 88** shows three pieces of **TensorFlow 1** code taken from a Colab notebook (linked in the speaker
notes) that trains a face classifier on 36 × 36 = **1,296**-pixel images with **5** output classes:

```python
W1 = tf.Variable(tf.truncated_normal([1296, num_hidden1], stddev=1./math.sqrt(1296)))  # 1296 x 128 weights
b1 = tf.Variable(tf.constant(0.1, shape=[num_hidden1]))     # 128 biases, all 0.1
h1 = tf.sigmoid(tf.matmul(x, W1) + b1)                      # hidden layer 1 = sigmoid(xW + b)
W3 = tf.Variable(tf.truncated_normal([num_hidden2, 5], stddev=1./math.sqrt(5)))
b3 = tf.Variable(tf.constant(0.1, shape=[5]))               # output layer: 5 classes
```

`h1 = sigmoid(x·W1 + b1)` is exactly slide 45's `WᵀX + B` followed by an activation (slide 46). The
`stddev = 1/√(inputs)` is a scaled random initialisation (compare slide 58). It is a fragment: `x`, layer 2
(`W2`, `num_hidden2`) and the training loop are not shown, and `tqdm` is imported but never used here. In
TensorFlow 2, `tf.truncated_normal` no longer exists. It is `tf.random.truncated_normal`.

## Outline

| Slides | Topic |
|---|---|
| 1–2 | Title. Contents: what deep learning is, the perceptron, artificial neural networks, network architecture |
| 3 | **Deep learning**: a subset of machine learning; a neural network with **three or more layers**; imitates how humans process data; grown fast because of large-scale data processing |
| 4 | Applications: NLP, speech recognition and synthesis, image recognition, self-driving cars, customer experience, healthcare, robotics |
| 5 | The DL process is iterative: start from **random initialisation** and move towards the right values by trial and error |
| 6 | **Linear regression**: `y = ax + b`, or with many inputs `y = a₁x₁ + a₂x₂ + … + aₙxₙ + b`. y = dependent variable, x = independent variable, a = slope, b = intercept |
| 7 | The same table and formulas, now called a **binary model** whose output is 0 or 1 (that is logistic regression, see errors) |
| 8 | ML = training a **model** on a data set so it predicts on unseen data (e.g. recommend a video the user will like) |
| 9 | ML = algorithms that improve automatically through experience. Three kinds: **supervised, unsupervised, reinforcement** |
| 10 | Nested ovals: **AI ⊃ machine learning ⊃ representation learning ⊃ deep learning**. Examples: knowledge bases (AI only), logistic regression (ML), shallow autoencoders (representation learning), MLPs (deep learning) |
| 11 | Pipeline: data pre-processing → training → evaluation → prediction |
| 12 | The algorithm controls the search for the knowledge structure and must extract useful information from the training examples |
| 13–14 | **Supervised learning**: training data (text, images, sounds) → feature vectors, plus **labels** → ML algorithm → **predictive model**. New data → feature vector → model → expected label. Training = learning the relationship between features and labels; that relationship is the model. Example: Stanford's skin-cancer classifier trained on images labelled by dermatologists |
| 15 | Five chest X-rays of COVID-19-positive patients. Notes: the source is a PyImageSearch tutorial that trains a Keras/TensorFlow X-ray classifier |
| 16 | **Unsupervised learning**: no output labels; learn "what normally happens". **Clustering** groups similar instances. Also summarisation, association analysis. Examples: customer segmentation, **image compression by colour quantisation**, finding motifs in DNA |
| 17 | Same diagram as 13 without labels. The output is a likelihood, a **cluster id**, or a better representation |
| 18–19 | Find meaningful patterns with no hints. Plots: unlabelled points in (x₁, x₂), a line through them (18), and two clusters boxed in blue and orange (19) |
| 20 | Algorithms: clustering (**k-means**, spectral), density estimation (**Gaussian mixture model**, graphical models), dimensionality reduction (**PCA**, factor analysis) |
| 21–22 | **Semi-supervised learning**: labels are rare and costly (need a human or an experiment), unlabelled data is cheap and plentiful. A **small labelled set + a large unlabelled set** → learning algorithm → model |
| 23 | Methods: **generative models** (Bayes: P(y\|x) ∝ p(x\|y)p(y); joint `p(x, y\|θ) = p(y\|θ) p(x\|y, θ)` by the chain rule); **low-density separation** (put the boundary where there are few points; the transductive SVM maximises the margin over labelled *and* unlabelled data) |
| 24 | **Graph-based**: one node per example, edges to the k nearest neighbours or to all within distance ε, edge weight `Wᵢⱼ = exp(−‖xᵢ − xⱼ‖² / ε)`. **Self-training**: train on the labelled data, label the unlabelled data, add the most confident labels, repeat |
| 25 | **Reinforcement learning**: an **agent** takes actions in an **environment** to maximise cumulative **reward**. Diagram: environment → interpreter → state and reward → agent → action. Studied in game theory, control theory, operations research and more |
| 26 | Topics: **policy** (which action in which situation), **utility** (how good a state is). No supervised output, only **delayed reward**, so there is a **credit assignment problem** (which action caused the outcome). Uses: games, robot in a maze, multiple agents, self-driving cars |
| 27 | **Perceptron**: supervised binary classification, like one brain cell, a single-cell neural network, "based on logistic regression" (see errors) |
| 28 | `y = f(a₁x₁ + … + aₙxₙ + b)` renamed to **`y = f(w₁x₁ + w₂x₂ + … + wₙxₙ + b)`**. w = weight, b = bias, f = activation function. Example f: **1 if value > 0, 0 otherwise** (the step function) |
| 29 | Diagram: inputs x₁…xₙ and a constant 1, multiplied by w₁…wₙ and b, summed (Σ), passed through f, output y |
| 30–31 | AI applications: NLP, computer vision and robotics, recommendation and diagnosis, games (chess, poker), expert systems, speech recognition, healthcare (as a decision aid, not with free rein), manufacturing, finance, education, defence, science |
| 32–34 | **ANN**: loosely inspired by the brain; not one algorithm but a framework for many. Units = **artificial neurons**, connections = **edges** (like synapses), each with a **weight** that changes during learning. A neuron outputs a **non-linear function of the weighted sum** of its inputs, may fire only above a **threshold**. Neurons form **layers**: input layer → … → output layer |
| 35 | Biological neuron (dendrites carry impulses in, the axon carries them out) next to the artificial one: inputs xᵢ times weights wᵢ, cell body computes `Σ wᵢxᵢ + b`, activation f gives the output. The **sigmoid** `1/(1 + e⁻ˣ)` plotted from −10 to 10, going from 0 to 1 |
| 36 | History: **Werbos's backpropagation (1975)** made multi-layer networks trainable and so solved the **XOR problem**; it sends the error back through the layers to change the weights. Mid-1980s: connectionism (Rumelhart and McClelland, 1986) |
| 37 | 1992: **max-pooling** introduced for shift invariance and tolerance to deformation. 2010: max-pooling networks trained on **GPUs**. The **vanishing gradient problem**: the error shrinks exponentially as it is propagated back through many layers, so early layers barely learn |
| 38 | Features must become numbers. Numeric → centre and scale; categorical → integer or **one-hot** encoding; text → TF-IDF, embeddings; image → pixels (RGB); speech → a time series |
| 39 | **Sample to input vectors**: raw table (Age, Salary, Service) → each column centred and scaled → transposed so x₁, x₂, x₃ are rows. Worked through below |
| 40 | **Hidden layers**: one or more; each with one or more nodes (perceptrons), usually a power of 2 ("count in 2n", meaning 2ⁿ); the architecture = the number of layers and nodes |
| 41 | **Fully connected**: every output of the previous layer is an input to every node of the next. Each node produces one output |
| 42 | Each node learns something about the feature-target relationship. More nodes and layers mean more power (the slide's two sub-bullets, "Web applications on AWS" and "Analytics on GCP", are left over from another slide). Architecture is decided by **experimentation** |
| 43 | **Weights and biases** are the trainable parameters: one weight per input per node, one bias per node |
| 44 | Network 3 → 4 → 5 → 3 → 2 with a table of weights and biases. Worked through below |
| 45 | Computing hidden layer 2: the 5 × 4 weight matrix times the 4 inputs plus 5 biases gives 5 outputs: **`WᵀX + B = Y`** (one entry is mistyped, see errors) |
| 46 | **Activation function**: decides which nodes pass information on, filters and normalises, makes the output **non-linear**, is critical for learning patterns |
| 47 | Table: **sigmoid** 0 to 1; **tanh** −1 to +1; **ReLU** 0 if x < 0, x otherwise; **softmax** a vector of probabilities that sums to 1. The choice depends on the problem |
| 48–49 | **Output layer**: produces Y, has its own weights and biases, uses **softmax for classification**, may need post-processing. Size: **1** for binary classification, **n** for n classes, **1** for regression |
| 50 | Picture (from Stanford's CS231n): a "2-layer net" = 1 hidden layer, a "3-layer net" = 2 hidden layers. The input layer is not counted. All layers are **fully connected**. (The slide is titled "Convolutional networks" but shows no convolution) |
| 51 | CNNs as of 2011: convolution layers alternating with **max-pooling** layers, then fully connected layers and a classifier. Each convolution **filter is a weight vector that is trained**. These were the first to reach human-level results on some tasks |
| 52 | Perceptron again: inputs `in(t)`, weights wᵢ, sum, **step function**, output `out(t)`; the bias drawn as `w₀(t) = θ` (a threshold). Notes: activation functions help the network learn complex patterns |
| 53 | Six activations with formulas and plots: **sigmoid** `σ(x) = 1/(1 + e⁻ˣ)`, **tanh**, **ReLU** `max(0, x)`, **leaky ReLU** `max(0.1x, x)`, **Maxout** `max(w₁ᵀx + b₁, w₂ᵀx + b₂)`, **ELU** `x` if x ≥ 0, `α(eˣ − 1)` if x < 0. Notes: sigmoid squashes to 0–1; tanh replaced sigmoid in multi-layer nets; ReLU does not activate all neurons at once; leaky ReLU gives `0.01x` for negative x |
| 54 | **Maxout** generalises ReLU and leaky ReLU (both are special cases); piecewise linear; designed for use with **dropout**. **ELU**'s α sets how smooth the curve is for negative inputs |
| 55 | **Splitting the data**: **training** set fits the parameters, **validation** set chooses and tunes the model, **test** set measures the final performance. Usual split **80 : 10 : 10** |
| 56 | Train data → training → model. Test data → model → results → evaluate |
| 57 | Choose the architecture (layers, nodes, activations) and hyperparameters: first by intuition or a reference, then adjust by results |
| 58 | **Weight initialisation**: all weights and biases need a start value. **Zero** initialisation is not recommended. **Random** from a standard normal distribution (mean 0, SD 1) |
| 59–60 | **Forward propagation**: send one sample x₁, x₂, x₃ through the network to get the prediction **ŷ**; repeat for all samples; compare ŷ with the actual y |
| 61–62 | The difference between ŷ and y is the **error**. **Loss** = error of one sample; **cost** = error over a set of samples |
| 63 | Cost functions: **MSE** and **RMSE** for regression; **binary cross-entropy** for binary classification; **categorical cross-entropy** for multi-class classification |
| 64 | "Measuring accuracy": predict a set of samples, measure the error with a cost function, then use backpropagation to change the weights |
| 65 | Why backpropagation: every node contributes to the error, its contribution depends on its weights and bias, so those must be adjusted |
| 66 | Diagram: (1) forward propagation, (2) error estimation, (3) backward propagation. Backpropagation uses the **chain rule** to compute the **gradient** of the loss, i.e. how much each weight affects the final error |
| 67–68 | How it works: go in reverse, start at the output layer, compute a **delta** from the error, adjust that layer's weights and biases, derive the error for the previous layer, repeat |
| 69 | The same network with deltas D1 (output layer) ← D2 ← D3 ← D4 (first hidden layer) |
| 70 | **Gradient descent**: repeat forward pass → error → backward pass → update. A plot of a value swinging between +6 and −5 and settling towards 0 over 6 steps |
| 71 | **Batch**: the samples sent through the network in **one pass**. The cost is computed and the parameters updated **once per batch** |
| 72 | **Batch gradient descent**: batch = whole training set. **Mini-batch**: batch < training set. Typical sizes **32, 64, 128** |
| 73 | **Epoch**: one pass of the **entire training set**; one or more batches per epoch; training ends after all epochs; more epochs can improve accuracy |
| 74 | Example: 1,000 samples, batch 128, 50 epochs → **ceil(1000/128) = 8** batches per epoch → **8 × 50 = 400** iterations. Batch size and epochs are hyperparameters |
| 75 | **Validation**: after each epoch, predict the validation set and look at accuracy and loss; tune and repeat |
| 76 | **Evaluation**: only after all tuning, run the **test set** once to measure performance |
| 77 | **Parameters** (learned): weights, biases. **Hyperparameters** (chosen by you): layers, nodes, activation, cost function, **learning rate**, optimiser, batch size, epochs |
| 78 | **Prediction**: preprocess the input, pass it through each layer (weights, biases, activation), post-process the output |
| 79 | **Convolution**: a 3 × 3 **kernel (filter)** slides over a 5 × 5 binary image; the output is the **feature (map)**. First value worked: 4. Worked through below |
| 80 | **Padding**: without it the output is smaller than the input; surround the image with zeros (P = 1) to keep 5 × 5 (one output grid has errors, see below) |
| 81 | **Stride**: how far the kernel moves each step. 1-D input `[0, 1, 2, −1, 1, −3, 0]`, kernel `[1, 0, −1]`: stride 1 gives `[−2, 2, 1, 2, 1]`, stride 2 gives `[−2, 1, 1]` |
| 82 | **Max pooling**, 2 × 2 filter, stride 2: a 4 × 4 slice becomes 2 × 2 by keeping each block's maximum: `[[6, 8], [3, 4]]` |
| 83 | **AlexNet**, ImageNet 2012 winner: **5 convolutional layers, 3 fully connected**, 1,000-way softmax; first layer 11 × 11 kernels with stride 4 on a 224 × 224 image, split over two GPUs |
| 84 | **VGGNet**, ImageNet 2014 runner-up: a plain stack of conv layers and pools, then 3 FC layers and softmax. The drawing has 10 conv layers (VGG-13) *(mine, counted)* |
| 85 | **GoogLeNet (Inception v1)**, ImageNet 2014 winner: a chain of **Inception modules** (circled in red), each running several convolutions side by side and concatenating them |
| 86 | **ResNet**, ImageNet 2015 winner: a 7 × 7 conv and pool, then **bottleneck blocks** (1 × 1, 3 × 3, 1 × 1 conv) with **skip connections** around each. Block counts per stage: ResNet-50 = [3, 4, 6, 3], ResNet-101 = [3, 4, 23, 3], ResNet-152 = [3, 8, 36, 3]. The feature map shrinks 112 → 56 → 28 → 14 → 7, ending in average pooling and a 1,000-way FC layer |
| 87 | **Practice code**: OpenCV DNN face detector on a webcam (above) |
| 88 | **Designing layers**: TensorFlow 1 code for hidden layer 1 and the output layer (above). Notes: a link to the Colab notebook it comes from |
| 89 | Logos: Caffe, Torch, Chainer, PyTorch, Deeplearning4j, Caffe2, Microsoft Cognitive Toolkit, TensorFlow, Keras, MXNet, Theano |
| 90 | **Frameworks**: **Keras** is a high-level API, here on TensorFlow, built into TF2 as `tf.keras`. **PyTorch** is a GPU tensor library for dynamic networks. Stack: front ends (Lasagne, Keras, TF Estimator, torch.nn, Gluon) → engines (Theano, TensorFlow, CNTK, PyTorch, MXNet, Caffe) → CUDA/cuDNN or HIP/MIOpen on GPUs, MKL/MKL-DNN on CPUs |
| 91–92 | References: *Deep Learning* by Goodfellow, Bengio and Courville; the PyImageSearch COVID X-ray tutorial; Google's Teachable Machine (pose) |
| 93–94 | Questions, thank you |

## Formulas to know

| Thing | Formula / fact |
|---|---|
| Linear regression (6) | `y = a₁x₁ + … + aₙxₙ + b`: a = slopes (weights), b = intercept (bias) |
| Logistic regression *(mine; what slide 7 means)* | `y = σ(a₁x₁ + … + aₙxₙ + b)`, a probability from 0 to 1; predict 1 if y > 0.5 |
| Perceptron (28) | `y = f(w₁x₁ + … + wₙxₙ + b) = f(wᵀx + b)` with the step `f(z) = 1 if z > 0, else 0`. w = weights, b = bias (= −threshold θ), f = activation |
| One layer (45) | `Y = WᵀX + B`: X = the layer's inputs (column), B = one bias per node, Wᵀ has **one row per node, one column per input**. Then apply the activation: `A = f(WᵀX + B)` *(the slide stops before f)* |
| Parameters of a layer (44) | weights = inputs × nodes; biases = nodes |
| Standardising an input (39) | `z = (x − mean) / SD`. The slide's numbers use the population SD (divide by n) *(mine, checked)* |
| Sigmoid (35, 53) | `σ(x) = 1 / (1 + e⁻ˣ)`, range (0, 1), σ(0) = 0.5. Derivative *(mine)*: `σ′ = σ(1 − σ)`, at most 0.25 |
| tanh (53) | range (−1, 1), tanh(0) = 0 |
| ReLU (47, 53) | `max(0, x)`: 0 for x < 0, x otherwise |
| Leaky ReLU (53) | `max(αx, x)` with a small α: the slide uses 0.1, the notes 0.01 |
| ELU (53) | `x` if x ≥ 0, `α(eˣ − 1)` if x < 0. For α = 1, ELU(−2) = e⁻² − 1 ≈ **−0.865** |
| Maxout (53) | `max(w₁ᵀx + b₁, w₂ᵀx + b₂)`. ReLU is the case w₂ = 0, b₂ = 0 with one linear piece |
| Softmax (47) *(formula mine)* | `pᵢ = e^(zᵢ) / Σⱼ e^(zⱼ)`: every pᵢ in (0, 1), and they sum to 1 |
| MSE / RMSE (63) *(formulas mine)* | `MSE = (1/n) Σ (ŷᵢ − yᵢ)²`, `RMSE = √MSE` (same units as y) |
| Binary cross-entropy (63) *(mine)* | `L = −[y ln ŷ + (1 − y) ln(1 − ŷ)]`, y ∈ {0, 1}, ŷ = sigmoid output |
| Categorical cross-entropy (63) *(mine)* | `L = −Σ yᵢ ln ŷᵢ` with y one-hot, so just `−ln(ŷ of the true class)` |
| Gradient descent (70) *(mine; the deck has no formula)* | `w ← w − η ∂L/∂w`, `b ← b − η ∂L/∂b`. η = the **learning rate** (a hyperparameter, slide 77) |
| Chain rule for one neuron (66) *(mine)* | z = wᵀx + b, ŷ = f(z): `∂L/∂wᵢ = ∂L/∂ŷ · f′(z) · xᵢ`. The product `∂L/∂ŷ · f′(z)` is the **delta** of slides 67–69 |
| Batches per epoch (74) | `ceil(training set size / batch size)`; iterations = batches per epoch × epochs |
| Conv output size *(mine)* | `(N − F + 2P) / S + 1` for an N × N input, F × F kernel, padding P, stride S. 5, 3, P = 0, S = 1 → **3**; P = 1 → **5**; P = 1, S = 2 → **3** |
| Max pool 2 × 2, stride 2 (82) | halves width and height, keeps each block's maximum, has **no weights** |

### Worked: inputs to vectors (slide 39) *(mine, checked)*

Age = 28, 47, 35. Mean = 110/3 = 36.67. Deviations −8.67, 10.33, −1.67; squares 75.1, 106.8, 2.8; their
mean 61.6, so SD = 7.85. z = −8.67/7.85 = **−1.10**, 10.33/7.85 = **1.32**, −1.67/7.85 = **−0.21**. Salary
(40k, 60k, 55k) gives −1.37, 0.98, 0.39 and Service (5, 20, 10) gives −1.07, 1.34, −0.27, all as on the
slide. Transposing makes each **feature** a row (x₁ = the three ages), so each **sample** is a column, the
X that `WᵀX` expects.

### Worked: counting weights (slide 44)

Network 3 → 4 → 5 → 3 → 2. Each layer has (inputs × nodes) weights and one bias per node:

| Layer | Inputs | Nodes | Weights | Biases |
|---|---|---|---|---|
| HL 1 | 3 | 4 | 12 | 4 |
| HL 2 | 4 | 5 | 20 | 5 |
| HL 3 | 5 | 3 | 15 | 3 |
| Output | 3 | 2 | 6 | 2 |
| **Total** | | | **53** | **14** |

The slide is right. The network has **53 + 14 = 67 trainable parameters** *(mine)*. Hidden layer 2 has a
5 × 4 matrix Wᵀ (5 nodes, 4 inputs), which is slide 45.

### Worked: one layer forward *(mine)*

Two inputs x = (2, 1), two nodes with `Wᵀ = [[1, −1], [0.5, 2]]` and B = (0, −1). Then
`WᵀX + B = (1·2 − 1·1 + 0, 0.5·2 + 2·1 − 1) = (1, 2)`. With ReLU the outputs are (1, 2). With sigmoid
they are (σ(1), σ(2)) = (**0.731, 0.881**). These go to the next layer as its X.

### Worked: perceptron *(mine)*

Weights w = (1, 1), b = −1.5, step activation. Input (1, 1): 1 + 1 − 1.5 = 0.5 > 0 → **1**. Input (1, 0)
or (0, 1): −0.5 → 0. Input (0, 0): −1.5 → 0. So this perceptron computes **AND**. A single perceptron draws
one straight line, so it can never compute **XOR** (1 for (1, 0) and (0, 1), 0 for (0, 0) and (1, 1)): no
line separates those. That is why slide 36 says multi-layer networks plus backpropagation "solved" XOR.

### Worked: one step of backpropagation and gradient descent *(mine, checked by script)*

One sigmoid neuron, x = (1, 2), w = (0.5, −0.25), b = 0.1, target y = 1, loss `L = ½(ŷ − y)²`, η = 0.5.

1. Forward: z = 0.5·1 − 0.25·2 + 0.1 = **0.1**; ŷ = σ(0.1) = **0.525**; L = ½(0.525 − 1)² = **0.113**.
2. Backward: ∂L/∂ŷ = ŷ − y = −0.475; σ′(z) = 0.525 × 0.475 = 0.249; delta = −0.475 × 0.249 = **−0.118**.
3. Gradients: ∂L/∂w₁ = −0.118 × 1 = −0.118; ∂L/∂w₂ = −0.118 × 2 = −0.237; ∂L/∂b = −0.118.
4. Update: w₁ = 0.5 + 0.5 × 0.118 = **0.559**; w₂ = −0.25 + 0.5 × 0.237 = **−0.132**; b = **0.159**.
5. Check: new z = 0.455, ŷ = 0.612, L = **0.075**. The loss fell from 0.113 to 0.075.

In a deep network the delta of a layer is passed back through its weights to the layer before (slide 69's
D1 → D2 → D3 → D4), and each layer multiplies in another σ′ ≤ 0.25. Ten sigmoid layers can shrink it by
0.25¹⁰ ≈ 10⁻⁶: that is the **vanishing gradient** of slide 37, and why ReLU (derivative 1 for x > 0) took
over.

### Worked: softmax and cross-entropy *(mine, checked)*

Output scores z = (2, 1, 0). e² = 7.389, e¹ = 2.718, e⁰ = 1, sum = 11.107. Softmax = (**0.665, 0.245,
0.090**), summing to 1. If the true class is the first, categorical cross-entropy = −ln 0.665 = **0.408**.
A perfect prediction (p = 1) would give 0.

### Worked: convolution, padding, stride, pooling (slides 79–82) *(checked by script)*

Image (5 × 5) and kernel (3 × 3):

```
1 1 1 0 0        1 0 1
0 1 1 1 0        0 1 0
0 0 1 1 1        1 0 1
0 0 1 1 0
0 1 1 0 0
```

Lay the kernel on the top-left 3 × 3 block, multiply cell by cell and add:
`1·1 + 1·0 + 1·1 + 0·0 + 1·1 + 1·0 + 0·1 + 0·0 + 1·1 = 4` (slide 79). Sliding one step at a time gives
the full **3 × 3** feature map `[[4, 3, 4], [2, 4, 3], [2, 3, 4]]`. With one ring of zeros around the image
(P = 1) the output stays **5 × 5**:

```
2 2 3 1 1
1 4 3 4 1
1 2 4 3 3
1 2 3 4 1
0 2 2 1 1
```

The centre 3 × 3 is the unpadded result again. With P = 1 and stride 2 the kernel visits every other
position: `[[2, 3, 1], [1, 4, 3], [0, 2, 1]]`. Stride in 1-D (slide 81), kernel [1, 0, −1] on
[0, 1, 2, −1, 1, −3, 0]: 0 − 2 = −2, 1 + 1 = 2, 2 − 1 = 1, −1 + 3 = 2, 1 − 0 = 1; stride 2 keeps every second:
−2, 1, 1. Max pooling (slide 82): max(1, 1, 5, 6) = 6, max(2, 4, 7, 8) = 8, max(3, 2, 1, 2) = 3,
max(1, 0, 3, 4) = 4.

This is the same sliding-window operation as L11's filters (Sobel, Gaussian). The difference: in a CNN the
nine kernel numbers are **weights the network learns** (slide 51), not numbers you choose.

### The four kinds of learning in one table

| Kind | Data | Goal | Examples in the deck |
|---|---|---|---|
| Supervised | features **with labels** | predict the label of new data | skin cancer, COVID X-rays |
| Unsupervised | features, **no labels** | find structure: clusters, density, fewer dimensions | k-means, GMM, PCA, colour quantisation |
| Semi-supervised | **few labels + many unlabelled** | use the cheap data to improve a supervised model | self-training, graph-based, TSVM |
| Reinforcement | **rewards** for actions, often delayed | learn a policy that maximises total reward | games, robot in a maze, self-driving |

## What to know for the exam

- AI ⊃ ML ⊃ deep learning; deep learning = 3 or more layers; the ML pipeline.
- Supervised vs unsupervised vs semi-supervised vs reinforcement: what data each needs and one example
  algorithm each. Credit assignment and delayed reward for RL.
- The perceptron formula `y = f(Σ wᵢxᵢ + b)`, what w, b and f are, the step function; why one perceptron
  can't do XOR.
- Input preprocessing (scaling, one-hot); count weights and biases for a given architecture; `WᵀX + B`.
- The activation functions with their ranges (sigmoid 0–1, tanh −1–1, ReLU, leaky ReLU, ELU, softmax sums
  to 1) and why a network needs a non-linear one.
- Output layer size (1, n, 1); which cost function for regression, binary and multi-class problems.
- Training/validation/test and 80:10:10; why not to initialise weights to zero.
- Forward propagation → loss → backpropagation (chain rule, deltas from the output layer back) →
  gradient descent update. Vanishing gradient.
- Batch vs mini-batch, epoch, and the ceil(1000/128) = 8, 8 × 50 = 400 calculation.
- Parameters vs hyperparameters.
- Compute a convolution by hand, the effect of padding and stride on the output size, max pooling.
- The four CNNs, their years and one idea each: AlexNet (2012, 5 conv + 3 FC, GPUs), VGG (2014, deep
  stack of small convs), GoogLeNet (2014, Inception modules), ResNet (2015, skip connections).

## ⚠️ Things that are wrong or loose in the deck

- **Slide 80's padded output has three wrong numbers.** Recomputing the 5 × 5 result *(mine, by hand and
  by script)*: row 3, column 1 is **1**, not 2; row 5, column 1 is **0**, not 1; row 5, column 3 is **2**,
  not 3. For example row 5, column 1 sits on the bottom-left pixel (0); its kernel corners land on padding
  zeros and on the pixel above-right (0), so the sum is 0. The correct grid is in the worked section.
- **Slide 45's matrix has a typo.** The third row reads `w13 w23 w34 w43`. The third entry should be
  **w33** (row j holds w₁ⱼ, w₂ⱼ, w₃ⱼ, w₄ⱼ). `w34` belongs only in row 4. The slide also calls `WᵀX + B`
  "Y", but that is the value **before** the activation; the layer's output is `f(WᵀX + B)` (slides 46 and
  78 say so).
- **Slide 7 calls a 0-or-1 model "linear regression" and keeps `y = ax + b`.** A straight line does not
  output 0 or 1. A binary model is **logistic regression**: `y = σ(ax + b)`, then threshold at 0.5. Slide
  10 itself lists logistic regression as the example of ML.
- **Slide 27 says the perceptron is "based on logistic regression".** Rosenblatt's perceptron (1958) uses
  a **step** function and its own update rule; logistic regression uses a sigmoid. They share the form
  `f(wᵀx + b)` and differ in f. Slides 28 and 52 then use the step function, not a sigmoid.
- **Leaky ReLU has two different slopes.** Slide 53's formula is `max(0.1x, x)`; its speaker notes say
  **0.01x**. Both are used in practice; 0.01 is the usual default. Know that α is small and positive.
- **Slide 52 calls the perceptron "the most basic concept of Convolution Neural Network".** It is the
  basic unit of **neural networks** in general (fully connected ones, slides 40–49). A CNN's convolution
  layer works differently: each output sees only a small patch and the weights are shared (slide 79).
- **Slide 50 is titled "Convolutional networks" but shows fully connected networks** (the CS231n
  "2-layer / 3-layer net" picture). There is no convolution on it.
- **Slide 58 recommends weights from a standard normal (SD = 1).** For bigger layers that is too large:
  the sums explode and sigmoids saturate. Real code scales the SD by the number of inputs, e.g. `1/√n`
  (Xavier/LeCun) or `√(2/n)` (He, for ReLU), which is what slide 88's code does. Zero initialisation is
  bad for a different reason the slide doesn't give: every node in a layer would get the same gradient and
  stay identical.
- **Slide 88's output layer uses the wrong scale.** `stddev = 1/√5` divides by the number of **outputs**
  (5). The same rule as hidden layer 1 (`1/√1296`, the number of inputs) gives `1/√num_hidden2`. It also
  uses TensorFlow 1 names (`tf.truncated_normal`), which don't exist in TensorFlow 2.
- **Slide 87's code can't run as written** (details in "The practice code"): `np` is never imported, it
  needs a webcam but displays with Colab's `cv2_imshow` (Colab has no webcam), and the two model files are
  neither shipped nor linked. On OpenCV 5.0 `cv2.dnn.readNetFromCaffe` no longer exists *(mine,
  checked)*.
- **Slide 64 is titled "Measuring accuracy" but describes measuring the cost.** Accuracy = correct
  predictions / all predictions (for classification). The cost (slide 63) is what training minimises; the
  two are related but not the same number.
- **Slide 66 says "backpropagate error to forward layers".** The error goes to the **earlier** layers
  (towards the input), as slides 67–69 show. The diagram also spells "Forword".
- **No training formulas anywhere.** Slides 65–70 describe backpropagation and gradient descent in words
  only: no learning rate in the update, no derivative, no loss formula. They are in the formulas section
  above. The learning rate first appears as a word on slide 77.
- **Slide 40's "(count in 2n)" means 2ⁿ** (16, 32, 64 … nodes), not 2 × n. The superscript was lost.
- **Slide 42's sub-bullets "Web applications on AWS" and "Analytics on GCP"** have nothing to do with
  neural networks. They are left over from the slide this one was copied from.
- **Slide 90 is dated.** Theano (2017), CNTK (2019) and Caffe are no longer developed, and since Keras 3
  (2023) Keras can run on JAX and PyTorch as well as TensorFlow. "We will use TensorFlow as the compute
  backend" is copied from another course; this one has no TensorFlow exercise.

## Links to other lectures

- **L11**: convolution with a kernel, border handling (= padding) and fixed filters such as Sobel and
  Gaussian. A CNN layer (79–82) is the same operation with learned kernels.
- **L12**: features, classes, decision boundaries, nearest neighbour and **Bayes' rule**. Supervised
  learning (13–14) and the generative semi-supervised model (23) build on these.
- **L13**: image compression. Slide 16's "colour quantisation" is compression by clustering colours.
- **L14**: reading webcam frames with `cv2.VideoCapture`, used by slide 87.
- **L17 and L19**: **k-means** and **spectral clustering**, the unsupervised algorithms listed on slide 20.
  L19 and L20 also cover the **ROC curve**, which evaluates the classifiers trained here.
- **L20**: the Haar-cascade face detector. Slide 87 does the same job with a CNN, which is how OpenCV
  detects faces today.
- **L21**: SIFT pools gradient histograms over cells to tolerate small shifts; max pooling (37, 82) does
  the same inside a CNN.
- **L23** ([summary](week14%20-%20Multimedia%20Computing%20L23%20(convolutional%20neural%20networks).md)):
  continues from slides 79–86 with the CNN pipeline, an MNIST CNN in Keras and the kinds of convolution. It
  repeats slides 79–82, including slide 80's wrong padded output.
- **L24** ([summary](week14%20-%20Multimedia%20Computing%20L24%20(CNN%20layers%20and%20fine-tuning).md)):
  more pooling types and activations (GELU, SiLU, ReLU6), fully connected layers again, fine-tuning a
  pre-trained network such as slides 83–86's VGG or ResNet, and a CIFAR-10 CNN.
