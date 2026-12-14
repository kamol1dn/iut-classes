# Artificial Intelligence final: open questions

Wed 2026-12-16, 15:30. Weeks 7–13. The midterm's open part was worth ~6 points and asked "explain / compare"
questions (e.g. K-Means vs K-Means++). Each answer below is exam length: short enough to write from memory in 3–5
minutes. Formulas are in [01-formula-sheet.md](01-formula-sheet.md), worked numbers in
[02-hand-calcs.md](02-hand-calcs.md).

The ones most likely to come up are marked **(likely)**.

---

## 7.1 Deep neural networks

### 1. Why does a neural network need a non-linear activation function? Compare sigmoid, tanh and ReLU. (likely)

- A layer computes `z = Wx + b`. Without a non-linear `g`, two layers give `W₂(W₁x + b₁) + b₂`, which is again one
  linear map. **Any depth collapses into a single linear model** and can only draw straight boundaries.
- **Sigmoid** `1/(1 + e⁻ᶻ)`: output (0, 1), so it suits a probability output. Its derivative is at most **0.25** and
  near 0 when saturated, so gradients **vanish** in deep stacks; it is not zero-centred.
- **Tanh**: output (−1, 1), **zero-centred**, derivative up to 1, but it still saturates at both ends.
- **ReLU** `max(0, z)`: cheap, gradient exactly 1 for z > 0 so **no saturation** on the positive side; the default
  for hidden layers. Weakness: for z < 0 the gradient is 0 and a unit can **"die"**. Leaky ReLU, ELU and SELU keep a
  small negative output to fix that.

### 2. BCE vs MSE: which loss for which output?

- **BCE** `−(1/m) Σ [y ln ŷ + (1 − y) ln(1 − ŷ)]` for **classification**: the output is a probability from a
  **sigmoid**. It punishes a confident wrong answer very hard (−ln of a small number is large).
- **MSE** `(1/m) Σ (ŷ − y)²` for **regression**: the output is any real number from a **linear** output layer.
- Mixing them up: a sigmoid output can never leave (0, 1), so it can't do regression on unbounded targets (the deck's
  pages 19–23 make this slip).

### 3. Explain gradient descent and backpropagation.

- **Gradient descent**: initialise the weights randomly; repeat {compute the gradient of the loss `∂J/∂W`; update
  `W := W − α ∂J/∂W`} until convergence. `α` is the learning rate: too large overshoots or diverges, too small is slow.
- **Backpropagation** computes those gradients efficiently with the **chain rule**, from the output layer back to the
  input: first `∂L/∂ŷ`, then the output weights, then each earlier layer reuses the error signal of the layer above.
- Each weight's gradient = (error signal at its neuron) × (the input that weight multiplies).
- Forward pass stores the activations; backward pass uses them. One forward + one backward + one update = one step.

---

## 9.1 and 9.2 CNN

### 4. Why use a CNN instead of a fully connected network for images? (likely)

- A fully connected layer **flattens** the image and loses its **spatial structure** (which pixels are neighbours).
- It needs a huge number of weights: 32×32×3 → 32×32×10 fully connected is 3,072 × 10,240 ≈ **31.5 million**
  weights; the conv layer doing the same is **760** parameters.
- **Local connectivity**: each filter looks at a small F × F patch (but always the full depth).
- **Weight sharing**: the same filter slides over every position, so a feature (an edge) is detected anywhere in the
  image with the same weights.
- Stacked conv + ReLU + pooling layers build up from edges to parts to objects.

### 5. What do stride, padding and pooling do?

- **Stride S**: how far the filter moves each step. Larger S → smaller output: `(W − F + 2P)/S + 1`. If that isn't a
  whole number the setting "doesn't fit".
- **Zero padding P**: a border of zeros. Keeps the size (`P = (F − 1)/2` at stride 1) and lets edge pixels be
  covered as often as centre pixels.
- **Pooling**: shrinks each activation map separately (224×224×64 → 112×112×64), so later layers are cheaper and
  see a larger area. **Max** keeps the strongest response, **average** keeps the mean. **0 parameters**, depth
  unchanged. It gives a little translation invariance (a shift inside the window doesn't change the output).

### 6. Why is a depthwise separable convolution cheaper? Why does it need the 1×1 step? (likely)

- A standard conv does two jobs at once: **spatial filtering** and **mixing channels**. Every one of the `C_out`
  filters is `F × F × C_in`: `F²·C_in·C_out` weights.
- Depthwise separable splits the jobs. **Depthwise**: one F × F filter per input channel (groups = C_in), `F²·C_in`.
  **Pointwise**: a 1×1 conv that mixes the channels, `C_in·C_out`.
- Ratio `(F²·C_in + C_in·C_out) / (F²·C_in·C_out) = 1/C_out + 1/F²` ≈ 1/9 for 3×3 filters: **8–9× fewer** parameters
  and multiply-adds.
- The depthwise step alone never mixes information between channels (each filter sees one channel), so the **pointwise
  1×1 is required** to combine them. Grouped conv (g groups) sits in between: g times fewer weights, no mixing between
  groups. MobileNet uses depthwise separable; ResNeXt/ShuffleNet use grouped.
- The saving only matters where conv layers hold most of the weights (the separable LeNet-5 saves almost nothing,
  because its fully connected layers dominate).

### 7. What is Batch Normalization and why use it? (likely)

- Split the data into mini-batches. For each channel, **standardise** with the batch mean and variance:
  `x̂ = (x − μ_B)/√(σ²_B + ε)`, then **scale and shift** `y = γx̂ + β`. γ and β are learned (2 per channel), so the
  network can undo the standardisation if that helps.
- **Why**: keeps each layer's input distribution stable, so training is **faster and more stable**, higher learning
  rates work, and it has a mild **regularising** effect.
- **Training vs test**: at test time there may be one image, so it uses **running averages** of μ and σ² collected in
  training (`model.eval()` switches to them).
- Placement: usually conv → BN → ReLU (the slide says after activation; both are used). A conv bias before BN is
  wasted.

---

## 10.1 Object detection

### 8. Classification vs localisation vs detection.

- **Classification**: *what* is in the image (one label).
- **Classification with localisation**: the label **plus one bounding box** `(b_x, b_y, b_h, b_w)` for one object.
  Target `y = [P_c, b_x, b_y, b_h, b_w, c₁, c₂, c₃]`.
- **Detection**: **several objects of several classes**, each with a class and a box.
- **Landmark detection**: output the coordinates of key points (68 face landmarks, body-pose points).

### 9. What are IoU and non-max suppression? (likely)

- **IoU** = intersection area / union area of two boxes: 1 = identical, 0 = no overlap. A detection counts as
  correct if IoU with the ground truth ≥ **0.5**.
- A detector often fires **several boxes on the same object**. **NMS** keeps one:
  1. drop boxes with low confidence (P_c ≤ 0.6);
  2. take the box with the **highest P_c**;
  3. discard every remaining box with **IoU ≥ 0.5** against it (they are duplicates of the same object);
  4. repeat on what is left. With several classes, run it per class.
- Boxes that overlap little (a different object) survive.

### 10. What are anchor boxes, why are they used, and how is an object assigned to one?

- **Anchor boxes**: predefined rectangles with set sizes and aspect ratios (1:1, 2:1, 1:2), several per grid cell,
  fixed before training.
- **Why**: real objects have different shapes; one cell can detect **several objects** if they match different
  anchors (a tall person and a wide car with their midpoints in one cell); the network only predicts **adjustments**
  (`t_x, t_y, t_w, t_h`) to an anchor, which is easier than predicting a box from scratch; multiple scales.
- **Assignment (training)**: the object goes to the grid cell containing its **midpoint**, and within it to the anchor
  with the **highest IoU**. That anchor's target is P_c = 1, the others 0.
- Output: `S × S × A × (5 + C)`. Used in SSD ("default boxes"), Faster R-CNN's RPN, YOLOv2 and later (YOLOv1 had
  none; YOLOv8 is anchor-free again).

### 11. One-stage vs two-stage detectors. (likely)

| | Two-stage | One-stage |
|---|---|---|
| How | (1) generate **region proposals**, (2) classify each and refine its box | predict classes and boxes **directly** from the whole image in one pass |
| Examples | R-CNN, Fast R-CNN, Faster R-CNN, Mask R-CNN | YOLO, SSD, RetinaNet |
| Pros | higher accuracy, good on small objects | very fast, real-time, efficient |
| Cons | slower, not ideal for real time | historically less accurate (gap closing) |

### 12. R-CNN, Fast R-CNN, Faster R-CNN.

- **R-CNN**: Selective Search proposes ~2,000 regions → each is warped to 224×224 → a ConvNet on **each** → SVMs
  classify, a regressor refines the box. Very slow (49 s per test image): ~2,000 forward passes.
- **Fast R-CNN**: run the ConvNet **once** on the whole image, then crop each proposal's **features** (RoI pooling)
  and run a small head. 2.3 s per image, of which only 0.32 s is the network; Selective Search is the bottleneck.
  Training 84 h → 8.75 h.
- **Faster R-CNN**: replaces Selective Search with a **Region Proposal Network** using anchor boxes, so the proposals
  come from the network too.

### 13. Semantic vs instance vs panoptic segmentation.

- **Semantic**: a class label for **every pixel**; all cars share one label.
- **Instance**: separates **individual objects** of the same class (car A, car B, car C).
- **Panoptic**: both: every pixel labelled, including background "stuff" (sky, road), **plus** instance IDs for
  countable objects.
- Techniques: thresholding (intensity cut-off), edge-based (brightness discontinuities), region-based (region growing
  from seeds, clustering), deep learning (CNN, FCN, **U-Net** encoder–decoder).

---

## 11.1 RNN, LSTM, GRU

### 14. Why do we need RNNs? What are the input/output patterns?

- A feed-forward network takes a **fixed-size** input and has **no memory**; order is lost.
- An RNN reads a sequence step by step and carries a **hidden state** `h_t = tanh(W_h h_{t−1} + W_x x_t + b)`: a
  summary of everything read so far. The **same weights** are used at every step, so the model size doesn't grow with
  the sequence length and any length works.
- Patterns: **one-to-one** (plain classification), **one-to-many** (image captioning), **many-to-one** (sentiment of a
  review), **many-to-many delayed** (translation), **many-to-many aligned** (tag every word / frame).
- Pros: any length, weights shared, can in theory use far-back information. Cons: **slow** (step t waits for t − 1,
  no parallelism) and in practice **forgets** far-back information (vanishing gradient).

### 15. Why do RNNs suffer from vanishing and exploding gradients? (likely)

- RNNs are trained by **backpropagation through time**: unroll, then backpropagate from the last step to the first.
- Each step back multiplies the gradient by `∂h_t/∂h_{t−1} = tanh′(…) · W_hh`. From step T back to step 1 that is
  **T − 1 multiplications by the same W_hh** (and T − 1 factors of tanh′ ≤ 1).
- If the weight is **> 1** the product grows exponentially: 2⁴⁹ after 50 cells → **exploding**, huge steps, the
  weights jump around. If **< 1** it shrinks: 0.5⁴⁹ ≈ 0 → **vanishing**, early inputs get no gradient, the network
  can't learn long-range dependencies. tanh′ ≤ 1 makes vanishing the usual case.
- You can't pick W_h to avoid both. Fixes: **gradient clipping** for exploding, **LSTM / GRU** (gated paths) for
  vanishing.

### 16. How does an LSTM work, and why does it fix the vanishing gradient? (likely)

- An LSTM adds a **cell state** `c_t` (a memory "conveyor belt") and **three sigmoid gates** (0 = block, 1 = pass):
  **forget** `f` (what to erase from memory), **input** `i` (how much of the new candidate `g = tanh(…)` to write),
  **output** `o` (how much of the memory to expose).
- `c_t = f ⊙ c_{t−1} + i ⊙ g`, `h_t = o ⊙ tanh(c_t)`.
- The memory is updated by **addition**, not by passing through a weight matrix and tanh. Going back one step along
  the cell state, `∂c_t/∂c_{t−1} = f`. When the network wants to remember, f ≈ 1 and the gradient flows back almost
  unchanged over many steps (**uninterrupted gradient flow**), like a ResNet skip connection.
- It learns **when to remember and when to forget**; memory can last thousands of steps.

### 17. LSTM vs GRU. (likely)

| | LSTM | GRU (2014) |
|---|---|---|
| States | hidden `h` **and** cell `c` | only `h` (no separate cell state) |
| Gates | forget, input, output (3) | update `z`, reset `r` (2) |
| Weight blocks | 4 (f, i, o, g) | 3 (z, r, ĥ) |
| Update | `c = f⊙c + i⊙g`, `h = o⊙tanh(c)` | `h = (1 − z)⊙h + z⊙ĥ` |
| Size / speed | more parameters, slower | ~25% fewer parameters, faster |
| Accuracy | | similar on music, speech, language |

- The GRU's **update gate** does the job of the LSTM's forget and input gates at once (keep and write add to 1).
  The **reset gate** decides how much of the past to use for the candidate (r ≈ 0: start fresh).
- Rule of thumb: GRU when data or compute is limited; LSTM when very long memory matters. Both fix the vanishing
  gradient through gated, additive updates.

---

## 12 NLP intro

### 18. Three approaches to NLP; the pipeline.

- **Rules-based**: hand-written if-then rules and decision trees. Predictable, but only handles what it was written
  for and doesn't scale.
- **Statistical**: ML assigns a **probability** to each label; words are turned into vectors (regression, Markov
  models). Learns from data but needs hand-designed features.
- **Deep learning**: neural networks on huge raw text; most accurate, needs lots of data and compute.
- Pipeline: data acquisition → text extraction & cleanup → preprocessing (tokenization, stop words,
  stemming/lemmatization) → feature engineering (text → numbers) → model building → evaluation → deployment →
  monitoring & update. Feedback loops: evaluation → preprocessing; monitoring → data acquisition.

### 19. Stemming vs lemmatization. (likely)

| | Stemming | Lemmatization |
|---|---|---|
| How | fixed **rules that chop suffixes** (Porter stemmer), no dictionary | **dictionary lookup + part of speech** → the lemma |
| Output | may not be a real word: "easily" → "easili", "happy" → "happi" | always a real word |
| Irregular forms | missed: "ran" → "ran", "feet" → "feet", "better" → "better" | handled: "ran" → "run", "feet" → "foot", "better" → "good" |
| Speed | faster | slower |

- Both reduce different forms of a word to one, which shrinks the vocabulary. Stemming for speed on large data;
  lemmatization when the output must be readable or meaning matters.
- NLTK's lemmatizer treats every word as a noun unless told the POS ("running" stays "running" without `pos="v"`).

### 20. One-hot vs bag of words vs TF-IDF vs word embeddings; static vs contextual.

- **One-hot**: one vector per word, |V| long, one 1. Sparse, huge, and every two words are equally far apart (no
  meaning).
- **BoW**: one vector per document of word **counts**. Simple; loses order ("dog bites man" = "man bites dog").
- **TF-IDF**: BoW with weights: high for words frequent in this document but rare in the corpus; words in every
  document get 0. Still no order or meaning.
- **Word embeddings** (Word2Vec, GloVe, FastText): short **dense** learned vectors (50–300), similar words close,
  king − man + woman ≈ queen. But **static**: one vector per word, so "bank" (river / money) gets one vector
  (polysemy).
- **Contextual embeddings** (BERT, GPT, RoBERTa, T5): attention gives each token a vector that **depends on the
  sentence**. State of the art, but expensive. BERT-base gives 768 numbers per token, with `[CLS]` and `[SEP]` added.

### 21. Why can stop-word removal hurt sentiment analysis?

- Stop words ("the", "is", "and") are very common and usually carry little meaning, so removing them shrinks the
  vocabulary and the noise.
- But NLTK's English list includes **"no", "not", "nor"**. "not happy" becomes "happy", which flips the sentiment.
  For sentiment, keep negations (or skip stop-word removal).

---

## 12.2 Tokenization for LLMs

### 22. Why subword tokenization?

- **Character-level**: tiny vocabulary, never unknown, but **very long sequences** (cost grows with n²) and one letter
  means little.
- **Word-level**: short sequences but a **huge vocabulary**, unseen words become **[UNK]**, and "run / runs / running"
  are unrelated tokens.
- **Subword**: frequent words stay whole, rare words split into known pieces ("token" + "ization"). Vocabulary 32K–256K,
  no unknowns if the base is bytes. The trade-off: bigger V → shorter sequences but bigger embedding and output layers
  (V × d each).

### 23. BPE vs WordPiece vs Unigram (and SentencePiece). (likely)

| | BPE (byte-level) | WordPiece | Unigram LM |
|---|---|---|---|
| Direction | bottom-up: **merge** | bottom-up: **merge** | top-down: start big, **prune** |
| Chooses | the pair with the **highest count** | the pair with the highest `c(ab)/(c(a)·c(b))` | removes tokens whose removal **raises the loss least** |
| Base | 256 bytes → never unknown | characters → unseen char makes the whole word [UNK] | characters + frequent substrings |
| Marker | Ġ = leading space | ## = continues a word | ▁ (via SentencePiece) |
| Encode | replay the merges in order | greedy longest-match-first | Viterbi (most probable split); can sample |
| Used by | GPT-2/3/4, RoBERTa, Llama 3 | BERT, DistilBERT, ELECTRA | T5, ALBERT, XLNet |

- BPE chases **frequency**; WordPiece and Unigram ask which units best **explain** the data (WordPiece's score
  penalises very common parts, like PMI).
- **SentencePiece** is a **toolkit**, not a new algorithm: runs BPE or Unigram on **raw text** (no pre-tokenizer, so it
  works for Chinese, Japanese, Thai), marks spaces with **▁** (lossless decoding), NFKC normalisation, optional **byte
  fallback** so unknown characters become `<0x..>` byte tokens. Used by Llama 2, Mistral, T5, Gemma.

### 24. Why does the same text cost more tokens in Uzbek than in English, and why does it matter?

- GPT-2's BPE merges were learned on **English** web text, so Uzbek words are split into many small pieces: the deck's
  Uzbek line is 14 words → 33 tokens (2.4 per word); "oʻzbek" even needs separate byte tokens for ʻ.
- More tokens per word = **less text fits in the context** (1,024 tokens), **slower and costlier** training and
  inference, and weaker modelling. Tokenizers are not language-neutral (Petrov et al. 2023).
- Fix: train a tokenizer on Uzbek text (e.g. SentencePiece with byte fallback) and normalise the three ways of typing
  ʻ to one.

---

## 13 Transformers

### 25. Why did Transformers replace RNNs? (likely)

- RNN/LSTM are **sequential**: step t waits for step t − 1, so training can't use GPU parallelism, and information from
  far back must pass through every step in between and fades.
- CNNs only see a small window; linking distant words needs many layers.
- **Self-attention** links **every token to every other token directly**, in one step, and processes all tokens **in
  parallel**: fast training and **global context** (long-range dependencies).
- Cost: n tokens need n × n scores, so attention is O(n²) and the context length is limited (1,024 for GPT-2).
  Attention also has no sense of order, so **positional encodings** must be added.

### 26. Explain Q, K, V and the attention formula. Why divide by √d_k? (likely)

- From the input X, three learned matrices give **queries** `Q = XW_q` ("what am I looking for?"), **keys**
  `K = XW_k` ("what do I contain?") and **values** `V = XW_v` ("what do I pass on if picked?").
- `Attention = softmax(QKᵀ/√d_k) V`: `QKᵀ` scores every query against every key (N × N); softmax per row turns a
  token's scores into weights that add to 1; the output for each token is the **weighted sum of the values**: a
  context-aware vector.
- **Self-attention**: Q, K, V all come from the same sequence. (Encoder–decoder attention: Q from the decoder, K and V
  from the encoder.)
- **√d_k**: a dot product of two d_k-long vectors sums d_k terms, so its size grows with d_k. Large scores push
  softmax to almost one-hot (one weight ≈ 1, the rest ≈ 0), where its gradients are almost zero and learning stalls.
  Dividing by √d_k keeps the scores' scale steady (GPT-2: √64 = 8). Example: (16, 8, 0) → 0.9997/0.0003/0; divided by
  8 → 0.665/0.245/0.090.

### 27. Why multi-head attention?

- One head computes one set of attention weights: one kind of relationship. **H heads in parallel**, each with its own
  W_q, W_k, W_v, can each learn a **different relationship** (subject–verb, which noun "it" refers to, nearby words),
  like a CNN layer having several filters.
- Each head works in D/H dimensions (GPT-2: 768/12 = 64), so the total cost is about the same as one full-width head.
- The head outputs are **concatenated** (back to D) and passed through a linear layer W_O that mixes them.

### 28. What is masked (causal) attention, and why does GPT need it? (likely)

- In masked attention a token **cannot see future tokens**: scores above the diagonal are set to **−∞** before softmax
  (`triu(…, diagonal=1)`), so their weights become exactly 0 and each row still adds to 1. The first token can only
  attend to itself.
- **Why**: GPT generates **autoregressively**, one token at a time; at generation time the future doesn't exist.
  During training the whole sequence is fed at once, so without the mask position t could simply **look at token
  t + 1 and copy the answer**. The mask makes training match generation.
- Used in decoder-only models (GPT) and in the decoder of encoder–decoder models; not in BERT-style encoders.

### 29. Encoder-only vs decoder-only vs encoder–decoder. (likely)

| | Encoder-only (BERT-type) | Decoder-only (GPT-type) | Encoder–decoder |
|---|---|---|---|
| Attention | full, bidirectional: every token sees left and right | **masked**: each token sees only the past | encoder: full; decoder: masked + **cross-attention** to the encoder |
| Good at | **understanding**: classification, sentiment, NER, embeddings | **generation**: text, chatbots, code, stories | **text → text**: translation, summarization, paraphrasing |
| Models | BERT, RoBERTa | GPT-3/4, LLaMA, Falcon | T5, BART, the original Transformer |

The original Transformer: encoder blocks = self-attention + feed-forward, each with Add & Norm; decoder blocks =
masked self-attention + encoder–decoder attention + feed-forward; outputs **shifted right**; final linear + softmax
over the vocabulary. N = 6 of each in the paper.

### 30. Why does a Transformer need positional encoding? Sinusoidal vs learned.

- Attention treats its input as a **set**: shuffle the tokens and each gets the same result, so "dog bites man" =
  "man bites dog". An RNN gets order for free by reading step by step; a Transformer reads in parallel.
- Fix: **add** a position vector of the same length to each token's embedding.
- **Sinusoidal** (original paper): fixed formula `sin/cos(pos/10000^(2i/d))`, values in −1…1, each position a unique
  pattern, no parameters. **Learned** (GPT-2): a trainable table of context_length × d (1,024 × 768), which is why
  GPT-2 can't read more than 1,024 tokens.

### 31. What do Add & Norm and the feed-forward layer do? LayerNorm vs BatchNorm.

- **Add & Norm**: `LayerNorm(x + Sublayer(x))` after every attention and feed-forward sublayer. The **residual** lets
  gradients flow straight through deep stacks (prevents vanishing); the **normalisation** keeps values in a stable
  range. GPT-2 uses **pre-LN** (`x + Sublayer(LN(x))`), more stable for deep stacks.
- **Feed-forward**: a small MLP applied to **each token separately** with the same weights (768 → 3,072 → 768, GELU in
  GPT-2). Adds non-linearity and capacity. **Attention mixes information between tokens; feed-forward processes each
  token on its own.**
- **LayerNorm** normalises over **one token's features** (works with any batch size, same in training and test).
  **BatchNorm** normalises one feature **over the batch** (needs running averages at test time). Transformers use
  LayerNorm, CNNs usually BatchNorm.

### 32. What do scaling laws say?

- LLM performance improves smoothly and predictably with **more parameters, more data and more compute** (plus better
  training recipes). Model size and data should grow together (Chinchilla). "Scaling makes models smarter."

---

## 13.2 GPT-2 training

### 33. How is GPT-2 trained? Why is it "self-supervised"? (likely)

- Pipeline: CSV of articles → **one long string** → GPT-2 BPE (tiktoken, 50,257 tokens) → **sliding windows** of
  input/target pairs → GPT-2 (embeddings + 12 blocks) → logits → **cross-entropy** → `backward()` + **AdamW**.
- The task is **next-token prediction**: the label for each position is simply the next token of the text, so no
  human labels are needed (the Label column is ignored). That is self-supervised.
- Target = input **shifted by one**, so one window of L tokens gives **L predictions** at once; the causal mask stops
  each position from peeking at its target.
- Joining everything into one stream lets it be cut into **equal-length windows** with no padding.
- **Split the text before windowing** (90/10), so no window mixes training and validation tokens and the validation
  loss is honest.

### 34. Walk through the GPT-2 architecture with shapes.

- Token IDs `[B, T]` → token embedding (50,257 × 768) + learned positional embedding (1,024 × 768) → `[B, T, 768]` →
  dropout → **12 transformer blocks** (shape stays `[B, T, 768]`) → final LayerNorm → linear head 768 → 50,257 →
  logits `[B, T, 50,257]`.
- Each block (pre-LN): `x + Attn(LN(x))`, then `x + FF(LN(x))`, with dropout. Attention: Q, K, V `[B, T, 768]` → 12
  heads `[B, 12, T, 64]` → scores `[B, 12, T, T]` with the causal mask → weights × V → merged `[B, T, 768]` →
  out_proj.
- Config: vocab 50,257, context 1,024, D 768, 12 heads (64 each), 12 layers, dropout 0.1, no Q/K/V bias.

### 35. Explain weight tying and the 163M vs 124M parameter count.

- The output head maps 768 → 50,257, which is exactly the **transpose of the token-embedding matrix** (50,257 × 768).
- Original GPT-2 **reuses one matrix for both** (weight tying), saving 50,257 × 768 = **38.6M** parameters:
  163,009,536 − 38,597,376 = **124,412,160** ("124M"). The course model keeps them separate and trains 163M.
- The two vocabulary tables together are 77M, almost half the untied model; the 12 blocks are 85M (7.09M each, of
  which 4.72M is the feed-forward).

### 36. What do the cross-entropy loss and perplexity tell you? What is the sanity check?

- Logits `[B, T, V]` are flattened to `[B·T, V]`: every position is a **classification over 50,257 classes**.
  Cross-entropy = mean of **−ln p(true next token)**; low when the model puts high probability on the right token.
- **Sanity check**: an untrained model guesses uniformly, p = 1/50,257, so the first loss should be about
  **ln 50,257 = 10.82** (the notebook: 10.99). A very different first loss suggests a bug.
- **Perplexity = e^loss** ≈ how many tokens the model is choosing between: e^10.8 ≈ the whole vocabulary, e³ ≈ 20.
- Watch train vs validation loss: both falling = learning; train falling while validation rises = **overfitting**.

### 37. The training step, train/eval mode and AdamW.

- Every batch: `optimizer.zero_grad()` (PyTorch otherwise **adds** gradients) → forward → loss → `loss.backward()`
  (backprop) → `optimizer.step()` (update).
- `model.train()` turns **dropout on**; `model.eval()` (with `torch.no_grad()`) turns it off for evaluation and
  generation.
- **AdamW**: Adam gives each parameter its own step size from running averages of its gradients; AdamW applies
  **weight decay decoupled** from the gradient (correctly). Standard for Transformers. lr 4e-4 (too high diverges, too
  low is slow), weight decay 0.1 (pulls weights to 0, regularisation).

### 38. How does generation work, and why is the course model's output gibberish?

- Generation loop: crop the context to the last 1,024 tokens → forward → take the **last position's** logits → pick a
  token → append → repeat. The model predicts one token per pass.
- **Greedy** = always the argmax: deterministic, tends to repeat. **Temperature** (divide logits by T: < 1 sharper,
  > 1 flatter) and **top-k** (keep the k best, sample) add variety.
- Gibberish because the model saw only **16 updates ≈ 33K tokens**; real GPT-2 saw billions. It knows which tokens
  are frequent, not how they combine. Fix: more epochs, more data, or load the pretrained GPT-2 weights and fine-tune.
