# Multimedia Computing — Assignment 2 (15 points): object detection

**Due: Mon 2026-12-07, 23:55** per the instructions doc. The eClass page
([assignment 74381](https://eclass.inha.ac.kr/mod/assign/view.php?id=74381), week-13 section) shows
**12-08 23:55** as its due date, and its text also says "23:55 December 7". Found on the 12-11 sync, after
both dates had passed.

Full instructions: [Google Doc](https://docs.google.com/document/d/1iDzGhBhWUlLFICdagbqRDaXEwQ51t0Kp/edit)
(*MC_Assignment2_2026.docx*). Everything below is taken from it. Questions go to minhaz.ahmed@gmail.com.

## Late policy (from the doc)

Counted from midnight: up to 3 h late −2 points, the next 3 h −4, up to 24 h −6.
**More than 24 h late: not accepted, score 0.** The eClass page still had an "Add submission" button on 12-11, so
the doc's rule, not eClass, is what closes it.

## The two tasks

**Task 1: pneumonia from chest X-rays.** Use a machine-learning algorithm and OpenCV to detect pneumonia, and show
the detection and its accuracy (higher is better). Dataset:
[Kaggle chest-xray-pneumonia](https://www.kaggle.com/datasets/paultimothymooney/chest-xray-pneumonia). Don't
submit the dataset.

**Task 2: ship detection in optical satellite imagery.** Design, train and evaluate a detector that localises and
classifies ships, using [ShipRSImageNet](https://github.com/zzndream/ShipRSImageNet) (the doc also links
[LEVIR-Ship](https://github.com/WindVChen/LEVIR-Ship)).

- Labels at **Level 1**: 4 classes, *Other Ship, Warship, Merchant, Dock*.
- Plus one **Level 2 Warship subcategory chosen by the last digit of your student ID**: 1 → aircraft carrier,
  2 → cruiser, …, 9 → submarine. The doc's lookup table is images that don't come through in text, so check the
  doc for the other digits.

## Rules

- **Your own approach.** Each student needs a **unique** result per task. If two students have the same code and
  result, both get 0, "with or without your involvement". The doc suggests using a different number of
  training, validation and test images from everyone else.
- Environment: Python 3.12.4, `opencv-python==4.10.0.84`, `numpy>=1.26.4`.

## What to hand in

**4 loose files, no folders, no zip** (wrong type or naming: −2 per case):

```
task_1.py (Colab .ipynb)             working code, with the saved model-weight information
task_1_Pneumonia_Technical Report.pdf  2 pages
task_2.py (Colab .ipynb)             working code
task_2_Ship_Technical Report.pdf       2 pages
```

The doc names the code files `task_N.py (colab)` but asks for the Colab `.ipynb` in the submission list.

Each report: methodology / algorithm, number of training images, and accuracy as a **confusion matrix, precision,
recall**, with **mAP in a table**.

## Grading (15)

| Part | Points |
|---|---|
| Task 1 code | 3 |
| Task 1 report | 4 |
| Task 2 code | 3 |
| Task 2 report | 4 |
| High mAP at Level 1 or Level 2 | 1 |
| Not following instructions, wrong file type | −2 each |
