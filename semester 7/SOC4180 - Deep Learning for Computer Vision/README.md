# Deep Learning for Computer Vision

**Instructor:** Jeong Hong · **Room:** B-101 · **Mode:** Offline
**Schedule:** Mon **14:30–16:00** · Thu **12:00–13:30**
**eClass course id:** `2634`

---

## ⚠️ Read this first — most material is NOT on eClass

This is one of **Prof. Jeong Hong's two courses** (the other is Embedded Software), and he
runs both the same way: eClass holds only the syllabus and a timetable image.
**Everything you actually study lives outside eClass.**

| Where | What | Link |
|---|---|---|
| **GitHub** | Course code, labs, notebooks | https://github.com/gnoejh/soc4180 |
| **Slides site** | Lecture slides, published live | https://gnoejh.github.io/soc4180/ |
| **Telegram** | Announcements, day-to-day comms | https://t.me/+UHxHay2_c3kyMGQy |
| eClass | Syllabus PDF + timetable only | [course page](https://eclass.inha.ac.kr/course/view.php?id=2634) |

### 📦 Already in this repo (no clone needed)

| What | Where | Notes |
|---|---|---|
| **All lecture slides**, weeks 00–16 | [`lectures/slides/`](lectures/slides/) | Downloaded from the slides site. Each deck is **one self-contained HTML file**: download it and open it in a browser, offline. GitHub only shows the source |
| **The whole course repo** (code, labs, notebooks, midterm guide) | [`course-repo/`](course-repo/) | A read-only snapshot of `gnoejh/soc4180` at commit `1577ba7` (2026-10-25), refreshed every sync. The encrypted instructor archive is left out. Labs ship with their **blanks unfilled**, as the professor published them |

To run the labs or do your own graded work, clone the real repo instead (below) so `git pull` keeps it current.

**Part II is in the repo (10-25):** weeks 17–27 (`course-repo/weeks/`), on the `ubrain` library, with decks in each week's `slides/` folder. Each
week is one lab, and the slides site still stops at week 16. The professor posts midterm results on the course's Telegram channel.

**To work on labs:** clone the repo into `labs/` so lectures, labs and your work sit
together:

```bash
git clone https://github.com/gnoejh/soc4180 "labs/soc4180"
```

Then `git pull` there instead of re-downloading anything.

**Repo state at 2026-10-02:** all 15 weeks are now in `labs/soc4180/weeks/`
(weeks 11–15 were added on 09-27). On 09-28 every deck got a "maths pass" with
derivations and drawings. The current week is **04-walking**, and
**05-actuation** (PD control, gain windows, CPG rhythm) starts 10-03. Neither
README marks its lab as a graded game, unlike week 3's `moves.py`. Ask in class
or check Telegram before assuming they're ungraded.

---

## 📝 Final: study guide in the repo (found 12-11)

[`course-repo/weeks/exam_final/overview.md`](course-repo/weeks/exam_final/overview.md) (543 lines, also as
[PDF](course-repo/weeks/exam_final/overview.pdf)).

- **Scope: weeks 7–11**, everything after the midterm: 7 the MDP (value iteration), 7b Q-learning and SARSA,
  8 policy gradient, 9 PPO and testing in new worlds (domain randomisation), 10 MPPI planning and copying an expert,
  11 camera + words + checking your own work.
- **Format: "to be announced"** in the guide. The midterm was 33 MCQ in 60 min, no calculator.
- Each week has a big idea, key formulas with every symbol explained, numbers from the G1 robot (rough size only,
  no decimals) and common mistakes. It ends with a formula sheet, a glossary and practice questions with answers.
- Four questions that classify any method: what it learns (values or policy), model-based or model-free, on- or
  off-policy, table or function.

Date not published yet: week 15 (12–18 Dec) per the syllabus. Team project presentations are in the final-exam slot too.

## 📝 Midterm (30%, week 8, 26–30 Oct): study guide posted 10-19

> *ctrl = 0 is a command. So is "please let me pass".*

The professor pushed a **student study guide** at 00:03 on 10-19:
[`course-repo/weeks/exam_midterm/overview.md`](course-repo/weeks/exam_midterm/overview.md) (1,148 lines).

- **33 MCQ, 60 min.** No notes, **no calculator**, no laptop. Every calculation is meant to be done by hand in under a minute.
- **Scope: weeks 0–6**: the five-layer stack, MuJoCo/MJCF, transforms and forward kinematics, the robot as code (2b),
  inverse kinematics, LIPM walking, actuation and PD control, sensing and state estimation.
- Each week has four parts: *ideas*, *maths*, *numbers worth knowing* (measured on the G1) and **traps**.
  The guide says the distractors are built from the traps.
- At the end there's a formula sheet ("memorise these"), a glossary and practice questions with answers.
- Same format as the Embedded Software guide. The exam paper and key are gitignored in the repo.
- **Drill it:** [`my-notes/midterm-quiz/`](my-notes/midterm-quiz/README.md) is a terminal flashcard game with
  600 cards written from the guide and the decks (hand calculations, traps, numbers). Run `python quiz.py` there.

Also new on 10-19: **week 16, the cerebellum in a walking robot** (HTML deck in `weeks/16-cerebellum/`), linked from eClass
as URL 72641 *Cerebellum Robot*. That's after the midterm, so it isn't exam material.

---

## Grading

| Mid-term | Final | Attendance | Assignments | Quiz | Etc. |
|---|---|---|---|---|---|
| 30% | 30% | 5% | 30% | 0% | 5% |

**Assignments are 30%** — the labs are not optional. Per the syllabus, *no lab,
no project, no midterm or no final each individually mean failure*, as does
missing 8 classes.

## ⚠️ The registered syllabus contradicts itself

The objectives/description describe a **robotics course** (MuJoCo, Unitree G1
humanoid, locomotion policies). The weekly plan describes a **deep learning
fundamentals course** (neurons → transformers → diffusion → agents). Both are
reproduced in [syllabus/syllabus.md](syllabus/syllabus.md). The slides site is
the most reliable signal for what is actually being taught — check it before
relying on either reading.

## What is on eClass right now

| Item | Filed as |
|---|---|
| Syllabus (PDF) | [syllabus/soc4180.pdf](syllabus/soc4180.pdf) |
| Timetable image, posted 09-18 | [resources/timetable - Class0918.png](resources/timetable%20-%20Class0918.png) |
| Project sheet (Google Sheet, team registry), ~11-08 | [eClass link](https://eclass.inha.ac.kr/mod/url/view.php?id=73209) |
| 🆕 *My book URL*, ~11-19: the professor's Leanpub book **leanpub.com/untrainedbrain1**, presumably the *ubrain* (untrained brain) material of the repo's Part II, weeks 16–27 | [eClass link](https://eclass.inha.ac.kr/mod/url/view.php?id=73892) |

No lecture files, assignments or announcements on eClass (checked 2026-11-22); everything else is on GitHub and Telegram.

> **Picking the team-project topic?** The professor's catalogue is in the repo snapshot:
> [course-repo/weeks/projects/catalogue.md](course-repo/weeks/projects/catalogue.md) (P1–P16 with measured baselines, P14 = your own),
> rules and calendar in [its README](course-repo/weeks/projects/README.md). 🆕 11-22: **P15 *how fast can the G1 dance*** and
> **P16 *learn to dance faster***, with an actions lab (`templates/actions_demo.py`) and complete example solutions in `examples/`.

## Folders

```
syllabus/    syllabus.md (readable) + soc4180.pdf (original)
lectures/    slides/ = every deck from gnoejh.github.io/soc4180, one HTML file each
course-repo/ snapshot of github.com/gnoejh/soc4180 (read-only, refreshed each sync)
labs/        clone the GitHub repo here to work on labs (git-ignored)
homework/    assignments as they are set
resources/   timetable image, misc
my-notes/    your own notes
```
