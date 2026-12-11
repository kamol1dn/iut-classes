# Multimedia Computing

**Instructor:** Minhaz Uddin Ahmed · **Room:** B-101 · **Mode:** Offline
**Schedule:** Tue **09:30–11:00** · Wed **13:00–14:30**
**eClass course id:** `2622`

---

## How this course distributes material

Straight **eClass file posts** — PowerPoint decks numbered `L1`, `L2`, `L3` …
placed under the week they were posted, plus occasional `.rar` archives of
practice code. No external GitHub, Telegram or Discord for this one.

Note the lecture numbering runs ahead of the week numbering: L1 **and** L2 were
both posted in week 1, and L3, L3-practice-code and L4 all in week 2.

## Grading — the week-1 deck adds an item eClass omits

> *My GPA after this course: lossy compression.*

| Item | Weight |
|---|---|
| Mid-term | 30% |
| Final | 30% |
| Assignment | 15% |
| **Quiz** | **20%** |
| Attendance | 5% |
| **+ class activity** | **10%** |

**Quizzes are 20%** — by far the heaviest quiz weight of the six courses, and
they are announced in class. **Late homework will not be accepted**, says the
deck. Assignment 1's doc softens that to a sliding penalty for up to 24 h; see its brief.

> The deck's list sums to **110%**, so the class-activity 10% is presumably
> bonus. eClass lists the same first five items totalling 100% and no
> class-activity line. Either way, **speaking up in class is worth marks here**,
> which is not true of your other courses.

**Assignments are Python programming** — stated explicitly on slide 3.

> ⚠️ **Exam weeks disagree.** His deck puts the **midterm in week 8**, the
> **final in week 15**, and a **review class in week 16**. eClass puts the final
> in week 16. His plan also swaps most of the post-midterm compression material
> for **computer graphics and ray tracing** in weeks 9-10. Full comparison in
> [the L1 summary](lectures/summaries/week01%20-%20Multimedia%20Computing%20L1.md).

Per the syllabus, homework falls in **weeks 2, 9, 10 and 12**. In practice the
first one arrived on eClass in week 5:

> 📝 **[Assignment 1](homework/assignment1/)** (15 points) closed Sun 2026-10-25. Its [brief](homework/assignment1/README.md) stays for reference.
>
> 🆕 **[Assignment 2](homework/assignment2/)** (15 points, object detection: pneumonia from chest X-rays + ships in
> satellite images) was posted in week 13 and **closed Mon 2026-12-07 23:55** (eClass shows 12-08 23:55). More than
> 24 h late is not accepted. [Brief](homework/assignment2/README.md).
>
> 🆕 **[Quiz-1](https://eclass.inha.ac.kr/mod/assign/view.php?id=72971)** appeared on eClass (week-7 section) with an upload button, but no
> instructions or due date. Possibly just a grade slot for the in-class quiz, so check with the professor.

## Materials on hand

Each deck has a full summary beside it — read the `.md`, open the `.pptx` only
for the diagrams.

| Week | Deck | Topic | Summary | Slides |
|---|---|---|---|---|
| 1 | L1 | Intro to multimedia, image processing, CV survey | [md](lectures/summaries/week01%20-%20Multimedia%20Computing%20L1.md) | [pptx](lectures/slides/week01%20-%20Multimedia%20Computing%20L1.pptx) *(25 MB)* |
| 1 | L2 | Sound, A/D conversion, sampling, **Nyquist & aliasing** | [md](lectures/summaries/week01%20-%20Multimedia%20Computing%20L2.md) | [pptx](lectures/slides/week01%20-%20Multimedia%20Computing%20L2.pptx) |
| 2 | L3 | SNR, SQNR, audio filtering, **MIDI**, PCM | [md](lectures/summaries/week02%20-%20Multimedia%20Computing%20L3.md) | [pptx](lectures/slides/week02%20-%20Multimedia%20Computing%20L3.pptx) |
| 2 | L4 | **Entropy, RLC, Shannon-Fano, Huffman, LZW** | [md](lectures/summaries/week02%20-%20Multimedia%20Computing%20L4%20(update).md) | [pptx](lectures/slides/week02%20-%20Multimedia%20Computing%20L4%20(update).pptx) |
| 3 | L5 | **Arithmetic coding**, lossy compression, psychoacoustics, **MP3 / AAC** | [md](lectures/summaries/week03%20-%20Multimedia%20Computing%20L5.md) | [pptx](lectures/slides/week03%20-%20Multimedia%20Computing%20L5.pptx) |
| 3 | L6 | Image fundamentals, **intensity transforms, gamma, histogram equalization** | [md](lectures/summaries/week03%20-%20Multimedia%20Computing%20L6.md) | [pptx](lectures/slides/week03%20-%20Multimedia%20Computing%20L6.pptx) *(10 MB, diagram-heavy)* |
| 4 | L7 | **Pixel neighbours, connectivity, distance metrics**, radiometry vs photometry, **CIE XYZ & chromaticity** | [md](lectures/summaries/week04%20-%20Multimedia%20Computing%20L7.md) | [pptx](lectures/slides/week04%20-%20Multimedia%20Computing%20L7.pptx) |
| 4 | L8 | MATLAB / Octave / Colab for image processing (tooling) | [md](lectures/summaries/week04%20-%20Multimedia%20Computing%20L8%20(Matlab-Octave).md) | [pptx](lectures/slides/week04%20-%20Multimedia%20Computing%20L8%20(Matlab-Octave).pptx) *(code screenshots)* |
| 5 | L9 | Point processing: **LUTs, histogram equalization & specification**, arithmetic/logic ops (deepens L6) | [md](lectures/summaries/week05%20-%20Multimedia%20Computing%20L9.md) | [pptx](lectures/slides/week05%20-%20Multimedia%20Computing%20L9.pptx) |
| 5 | L10 | **Morphology**: structuring elements, dilation/erosion, opening/closing, hit-or-miss, boundary, skeletons, top-hat | [md](lectures/summaries/week05%20-%20Multimedia%20Computing%20L10.md) | [pptx](lectures/slides/week05%20-%20Multimedia%20Computing%20L10.pptx) |
| 6 | L11 | **Spatial filtering & edges**: convolution, borders, blur/Gaussian, sharpen/unsharp/high-boost, Roberts/Prewitt/Sobel, compass, Laplacian + zero crossings, LoG/DoG, colour edges, median/min/max | [md](lectures/summaries/week06%20-%20Multimedia%20Computing%20L11.md) | [pptx](lectures/slides/week06%20-%20Multimedia%20Computing%20L11.pptx) |
| 7 | L12 | **Pattern classification**: features and pattern classes, sea bass vs salmon, decision boundaries and cost, generalization, PR design cycle, nearest class mean (σ-scaled), nearest neighbour / k-NN, **Bayes rule** | [md](lectures/summaries/week07%20-%20Multimedia%20Computing%20L12.md) | [pptx](lectures/slides/week07%20-%20Multimedia%20Computing%20L12.pptx) |
| 7 | L13 | **Image compression** (Gonzalez ch. 8): compression ratio and redundancy, the three redundancies, run-length coding, DCT and the JPEG steps, quality measures. New topic, not a continuation of L12. ⚠️ The run-length demo computes the ratio upside down | [md](lectures/summaries/week07%20-%20Multimedia%20Computing%20L13.md) | [pptx](lectures/slides/week07%20-%20Multimedia%20Computing%20L13.pptx) |
| 9 | L14 | **Video** (Li ch. 5): component / composite / S-Video, **interlaced vs progressive** scanning, **chroma subsampling (4:4:4, 4:2:2, 4:2:0, 4:1:1)**, **NTSC / PAL / SECAM**, HDTV, intra- vs inter-frame compression, OpenCV webcam capture | [md](lectures/summaries/week09%20-%20Multimedia%20Computing%20L14.md) | [pptx](lectures/slides/week09%20-%20Multimedia%20Computing%20L14.pptx) |
| 9 | L15 | **Computer graphics** (Marschner & Shirley ch. 1 and 3): modeling / rendering / animation, graphics history, APIs, the **z-buffer** pipeline, IEEE floating point, **raster vs vector images**, LCD vs LED, **alpha compositing** | [md](lectures/summaries/week09%20-%20Multimedia%20Computing%20L15%20(graphics).md) | [pptx](lectures/slides/week09%20-%20Multimedia%20Computing%20L15%20(graphics).pptx) |
| 10 | L16 | **Geometric processing**: forward vs **reverse mapping**, **nearest-neighbour / bilinear / bicubic / B-spline interpolation**, minification (median, average), **rotation, translation, mirroring**. ⚠️ Slide 15 describes the bilinear weights backwards, and the B-spline formula has a wrong constant | [md](lectures/summaries/week10%20-%20Multimedia%20Computing%20L16%20(geometric%20processing).md) | [pptx](lectures/slides/week10%20-%20Multimedia%20Computing%20L16%20(geometric%20processing).pptx) |
| 10 | L17 | **Segmentation I**: point / line masks, edge linking, Gestalt grouping, **background subtraction**, shot boundary detection, **k-means** (worked 1-D example, clustering on colour) | [md](lectures/summaries/week10%20-%20Multimedia%20Computing%20L17.md) | [pptx](lectures/slides/week10%20-%20Multimedia%20Computing%20L17.pptx) |
| 11 | L18 | **Segmentation II**: **thresholding** (global, iterative, adaptive, **Otsu**, multilevel), **hierarchical clustering** (linkages, dendrograms, worked example), mean shift. Practice images: [detect_blob.png](resources/L18%20practice%20-%20detect_blob.png), [tomatoes.jpg](resources/L18%20practice%20-%20tomatoes.jpg). ⚠️ Slide 21's iterative algorithm has two steps swapped | [md](lectures/summaries/week11%20-%20Multimedia%20Computing%20L18%20(image%20segmentation).md) | [pptx](lectures/slides/week11%20-%20Multimedia%20Computing%20L18%20(image%20segmentation).pptx) |
| 11 | L19 | 🆕 **Segmentation III + object detection**: **mean shift** explained, **spectral clustering** (similarity graph, L = D − S, eigenvectors → k-means), **skin-tone detection** in HSV, **contours** (`findContours`, perimeter, a ripe-tomato detector), **face detection** (sliding window, 19×19 features, ROC). Practice images: [faces.jpeg](resources/L19%20practice%20-%20faces.jpeg), [fuzzy.png](resources/L19%20practice%20-%20fuzzy.png), and L18's two. ⚠️ Slide 14's spectral demo fails (gamma=10 never splits the rings); slides 27–28 describe `findContours` as active contours; several code slides have bugs | [md](lectures/summaries/week11%20-%20Multimedia%20Computing%20L19%20(segmentation%203,%20object%20and%20face%20detection).md) | [pptx](lectures/slides/week11%20-%20Multimedia%20Computing%20L19%20(segmentation%203,%20object%20and%20face%20detection).pptx) |
| 12 | L20 | 🆕 **Viola–Jones face detection**: Haar features, the **integral image** (worked grids), AdaBoost and the cascade; ROC / confusion-matrix evaluation; a recognition survey (HOG, parts, bag of words); OpenCV `detectMultiScale` in Python and C++; training your own cascade; ear exercise. Practice file: [haarcascade_frontalface_default.xml](resources/L20%20practice%20-%20haarcascade_frontalface_default.xml) (24×24 window). ⚠️ Slide 59's training commands don't run as typed and slides 57–59 teach `opencv_haartraining`, removed in OpenCV 3.0 (use `opencv_traincascade`); slide 51's C++ doesn't compile; slide 9 is not slide 8's output (it matches `minNeighbors=3`) | [md](lectures/summaries/week12%20-%20Multimedia%20Computing%20L20%20(face%20detection).md) | [pptx](lectures/slides/week12%20-%20Multimedia%20Computing%20L20%20(face%20detection).pptx) |
| 12 | L21 | 🆕 **Feature matching**: template matching and its limits, **Harris corners** (eigenvalues of the second-moment matrix, invariance), blob scale selection with the σ²-normalised Laplacian, **SIFT** (DoG extrema, 36-bin orientation, 128-D descriptor, 0.8 ratio test), OpenCV SIFT code. Practice images: [player.jpg](resources/L21%20practice%20-%20player.jpg), [templ.jpg](resources/L21%20practice%20-%20templ.jpg), [som.jpg](resources/L21%20practice%20-%20som.jpg) (a banknote the deck never uses). ⚠️ The code reads `players.jpg`/`template.jpg` but the files are `player.jpg`/`templ.jpg`; slide 5's "brightest spot = best match" is wrong for the SQDIFF methods (minimum); the Harris R formula is never given; slides 63–66 show the removed OpenCV 2.x API (use `cv2.SIFT_create`) | [md](lectures/summaries/week12%20-%20Multimedia%20Computing%20L21%20(feature%20matching).md) | [pptx](lectures/slides/week12%20-%20Multimedia%20Computing%20L21%20(feature%20matching).pptx) |
| 13 | L22 | 🆕 **ML and deep learning**: supervised / unsupervised / semi-supervised / reinforcement learning, the **perceptron**, ANN layers (counting weights and biases, `WᵀX + B`), activation functions, loss and cost, **backpropagation** and gradient descent, batch and epoch (ceil(1000/128) = 8), **CNN** convolution, padding, stride and max pooling worked by hand, AlexNet / VGG / GoogLeNet / ResNet, an OpenCV DNN face detector. ⚠️ Slide 80's padded output has three wrong cells; slide 45's `w34` should be `w33`; slide 7 calls a 0/1 output linear regression (it's logistic); slide 87's code doesn't run as shipped | [md](lectures/summaries/week13%20-%20Multimedia%20Computing%20L22%20(deep%20learning).md) | [pptx](lectures/slides/week13%20-%20Multimedia%20Computing%20L22%20(deep%20learning).pptx) *(16 MB)* |
| 14 | L23 | 🆕 **CNNs**: input → conv → pool → flatten → dense, an **MNIST** Keras CNN (shapes, 693,962 parameters), why CNNs work (shared weights, translation invariance), filters vs kernels, receptive field, Sobel convolution by hand, stride, **depthwise / pointwise / separable / dilated / transposed** convolution. ⚠️ The Sobel sum is 315, not 235; the padding grid repeats L22's errors; CNNs are not rotation invariant; the code validates on the test set | [md](lectures/summaries/week14%20-%20Multimedia%20Computing%20L23%20(convolutional%20neural%20networks).md) | [pptx](lectures/slides/week14%20-%20Multimedia%20Computing%20L23%20(convolutional%20neural%20networks).pptx) *(19 MB)* |
| 14 | L24 | 🆕 Repeats L23's slides 3–36, then **pooling** (max, average, global average, adaptive), **GELU / SiLU / ReLU6**, fully connected `y = Wx + b`, **fine-tuning** a pre-trained CNN, a **CIFAR-10** CNN and its curves (test 0.72, overfitting), **YOLO**. ⚠️ Global average pooling gives 4.5, not 4; one average-pooling cell is 1.25, not 1; the "detection" screenshot is classification | [md](lectures/summaries/week14%20-%20Multimedia%20Computing%20L24%20(CNN%20layers%20and%20fine-tuning).md) | [pptx](lectures/slides/week14%20-%20Multimedia%20Computing%20L24%20(CNN%20layers%20and%20fine-tuning).pptx) *(25 MB)* |

Plus [practice code L3.rar](resources/practice%20code%20L3.rar) — extract before use.
Week 4 practice: [Lecture7.ipynb](resources/Lecture7.ipynb) (sRGB → XYZ),
[practice code L8 - experiment.txt](resources/practice%20code%20L8%20-%20experiment.txt) (MATLAB snippets) with
[300cat.jpeg](resources/300cat.jpeg) / [300dog.jpeg](resources/300dog.jpeg).

**L2 and L4 are the exam-dense ones.** L1 is a survey; L3 and L4 carry the
formulas and algorithms you will be asked to reproduce.

> 🟡 **An exercise buried in L4's speaker notes:** write your first name as a
> string, apply Huffman coding, and draw the binary tree. It is the best
> preparation for the likely exam question and takes five minutes.

> ⚠️ **L7 slide 22 defines 8-connectivity with N4(p).** It should be **N8(p)**.
> L8's image-add snippet also has a broken size check. Both are explained in the summaries.

> ⚠️ **L5's arithmetic-encoder pseudocode is buggy.** It computes `high` from the
> already-updated `low`. Trust the worked `CAEE$` table instead; the L5
> summary spells out the correct order.

## Textbooks

- Gonzalez, *Digital Image Processing* (Pearson, 2012)
- Ze-Nian Li, *Fundamentals of Multimedia* (Springer, 2006)
- Szeliski, *Computer Vision* (Springer, 2015)

## Links

- [eClass course page](https://eclass.inha.ac.kr/course/view.php?id=2622)
- [Class announcements](https://eclass.inha.ac.kr/mod/ubboard/view.php?id=70064)
- [Class Q&A board](https://eclass.inha.ac.kr/mod/ubboard/view.php?id=70065)
- [Full syllabus](syllabus/syllabus.md)

## Folders

```
syllabus/    syllabus.md
lectures/    slides/ = PPTX decks, prefixed by the week posted · summaries/ = .md notes
homework/    assignments as they are set (assignment1/, assignment2/)
resources/   practice code archives
my-notes/    your own notes
```
