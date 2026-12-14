# Robot and AI: final cram sheet (weeks 7–11)

Exam: **Fri 2026-12-18, 13:00**. Format not announced yet; the midterm was 33 MCQ, theory plus simple
arithmetic. Source of truth: `course-repo/weeks/exam_final/overview.md`, the professor's own guide. Numbers
below are from his G1 runs. Know roughly how big they are; you don't need the decimals.

**The story in one line:** in weeks 0–6 you wrote the controller. From week 7 you write the *problem* and a
computer finds the controller. Each week drops one thing the week before needed.

**Four questions that sort any method:**
1. What does it learn? Values (V, Q), the policy π directly, or both (actor–critic)?
2. Does it use a model? *Model-based* can predict or simulate the world; *model-free* only learns by trying.
3. Whose experience? *On-policy*: only its own current behaviour. *Off-policy*: any experience.
4. How is it stored? A **table** (one box per state) or a **function** (a few numbers, or a network).

---

## Week 7: the MDP (writing a learning problem)

**Big idea.** To learn anything you first write the problem down as an MDP. The policy (situation → action)
should collect the most reward *on average*. The robot sees only part of the state.

| Part | Meaning | G1 |
|---|---|---|
| state s | the situation | **71** numbers (36 qpos + 35 qvel) |
| action a | what it does | **12** numbers in [−1, 1], one per leg joint |
| transition P | where an action leads | **MuJoCo** (10 × `mj_step`), deterministic |
| reward r | score per step | stay up, stay upright, move at the right speed |
| discount γ | how much the future counts | **0.99** |
| (start ρ0) | where episodes begin | crouch ± 0.02 rad |

- **Observation = 42**: gravity 3 + gyro 3 + 12 leg angles + 12 leg speeds + 12 previous actions. No
  position, height or base velocity, because no sensor measures them. So it is a POMDP, and the previous
  action is a cheap memory to make up for that.
- **Residual actions:** target = q_nom + κ·a, κ = 0.3 rad. The zero action already stands.
- **50 Hz decisions over 500 Hz physics** gives decimation 10 (20 ms per decision). Asking for "200 Hz"
  gives round(2.5) = 2, which is really **250 Hz**.

**Formulas**
- Return: G = r₁ + γr₂ + γ²r₃ + …
- Constant reward for ever: **G = r/(1−γ)**, e.g. r = 1, γ = 0.9 gives 10.
- Effective horizon: **H = 1/(1−γ)** decisions. γ = 0.99 gives 100 decisions, which is **2 s** at 50 Hz.
  The same γ at 500 Hz is only 0.2 s. γ = 0.9 gives 0.2 s at 50 Hz. Half-life ≈ 69 decisions (1.4 s).
- Value V(s) = expected return from s. **Bellman: V(s) = r + γV(s')**: value here = reward now + discounted
  value of where you land.
- Q(s,a) = value of doing a, then acting well. Best policy: π*(s) = argmax_a Q(s,a).
- **Value iteration**: start at V = 0 and apply V(s) ← max_a [R + γ Σ P V(s')] until it stops changing.
  It **needs P as a table**. The error shrinks by a factor γ per sweep (1376 sweeps at 0.99, ~130 at 0.9).
- **Learning target: y = r + γ(1 − terminated)V(s')**
  - terminated = **fell** gives no future, so y = r
  - truncated = **time ran out (10 s)**: keep the V(s') term
  - e.g. r = 1, γ = 0.9, V' = 10: time out gives 10, fell gives 1.

**Numbers**
- Stand still, one 10 s episode: **774** (≈ 500 × 1.55). Random: **~26**, falls in < 1 s. Measure both
  baselines first.
- Fall = pelvis **< 0.5 m** or tilt **> 44°** (code: sin θ > 0.7).
- Balance MDP (81 × 81 grid, 7 CoP actions): value iteration saves exactly the **capture-point** states,
  **32 %**. π* is almost bang-bang (heel or toe). γ 0.7 saves almost nothing. With alive = 0, π* lets
  savable states fall, because falling ends the penalties.
- Week-4 walker **falls** in the env (κ 0.3 clips a third of its actions; 50 Hz too slow). It walks
  with κ = 1.0 **and** ≥ 100 Hz (1.05 m).
- Reward ranking: walking ≈ 1250, standing ≈ 776, lunge-and-fall ≈ 51.

**Traps**
- Treating **time-out as a fall** (`1 − done`): standing late in an episode looks worthless.
  Bootstrapping past a real fall is the opposite bug: it says falling is survivable.
- **Comparing returns across rates:** 250 Hz has 2.5× the steps of 100 Hz, so 2.5× the return for the
  *same* walk. Compare distance or time upright instead.
- **The action range limits learning:** a behaviour outside it does not exist in the problem.
- The labs print the plain sum (774); the algorithm maximises the discounted sum (~152). Both are called "return".

---

## Week 7b: learning a table (Q-learning, SARSA)

**Big idea.** No P any more. Learn only from experience (s, a, r, s'). Keep a table Q(s,a) and act with
argmax. Explore with **ε-greedy**: random with probability ε, otherwise the best so far.

**Formulas**
- **Q-learning:** Q ← Q + α[ r + γ **max_a'** Q(s',a') − Q ]
- **SARSA:** Q ← Q + α[ r + γ Q(s', **a' actually taken**) − Q ]
- α = learning rate; the bracket = **TD error** δ ("what this step says − what the table said").
- If s' is terminal: target = r.
- Worked example: Q = 2, α = 0.5, r = 1, γ = 0.9, max Q' = 4. Target 4.6, δ = 2.6, **new Q = 3.3**.
- **Rows = product of bin counts**: 5 × 4 = 20; 6 × 6 = 36; adding 3 × 3 cart bins gives 324.

| | target uses | type | learns |
|---|---|---|---|
| Q-learning | best next action | **off-policy** | best behaviour Q* |
| SARSA | action it really takes | **on-policy** | its own ε-greedy behaviour, mistakes included |
| value iteration | the whole P | model-based (neither on nor off) | Q* |

On/off test: is the a' inside the target chosen by the same policy that chose a? At ε = 0 the two
targets are the same.

**Numbers**
- Frozen lake (slippery, a move goes where you meant only 1 in 3): Q-learning = value iteration
  (**74 %** to the goal), but needed **5,000 episodes** where VI needed 571 sweeps. γ = 0.5 gives ~7 %.
- Acting fully at random (ε = 1): Q-learning still learns ~0.7 (off-policy); SARSA learns the value of
  acting randomly (0.13–0.61).
- **Cliff:** Q-learning takes the **edge path, 13 steps**, and falls ~¼ of learning episodes. SARSA takes
  a **safer path, 17–19 steps**.
- **Pendulum:** angle only gives **25** steps; angle + angular speed (36 rows) balances the full **1,000**; all
  four numbers (324 rows) gives **57**. Coarse tables forget; the fix is to keep the best table.
- G1 balance from samples: an inverted U over bin count. 21–41 bins are best, still ~6 below VI's 72.12
  after 100,000 episodes (VI took 3 s).

**Traps**
- "More information is always better": no. Every input **multiplies** the rows, and each row gets less
  practice (the **curse of dimensionality**).
- The **angle alone is not a state**: the same angle needs a different push depending on which way the
  pole is moving (Markov).
- **Tables don't scale:** the walking G1 would need ~**10⁷¹** rows (71 numbers × 10 bins). So week 8
  drops the table.

---

## Week 8: learning one number (policy gradient)

**Big idea.** Shove the crouched G1 sideways. It saves itself with **a = θ × forward tilt** on both ankle
pitches. The robot must learn the single gain θ from reward. The policy is now **a rule with a knob**:
try values, see which pays more, move the knob that way.

**Reward:** r = 1 (alive) − 10·(g_x² + g_y²) (tilt) − 0.01·‖a‖² (effort). Episodes are 4 s (200 decisions);
push at t = 1 s for 0.2 s.

**Formulas**
- Policy-gradient idea: **if an action led to high reward, make it more likely**.
  REINFORCE: ∇J = E[Σ ∇ log π(a|s) · (G − b)]. P drops out, because log P has no θ in it.
- **Parameter search (the lab):** θ ← θ + η·(G⁺ − G⁻)·ε / (2σ)
  - G⁺ is the return with gain θ + σε, G⁻ with θ − σε, **on the same push**
  - σ = how far apart the tries are (0.5); η = step size (0.01); 8 pairs, so 16 episodes per update
  - In words: *try a bit more and a bit less; move toward the one that paid.*
  - Worked example: σ 0.5, η 0.01, ε 1, G⁺ 190, G⁻ 170 gives 0.01 × 20 × 1 / 1 = **+0.2**. G⁺ = G⁻ means no change.
  - The shared push cancels push difficulty, and the common return (ALIVE) cancels too, like a free baseline.

**Numbers**
- Gains **0.6 to 4** survive a **75 N** shove; gain 0 and gain 8 fall. The landscape is a wide hill
  (an inverted U). A negative gain falls at 60 N.
- **Every gain falls at 80 N**: that limit belongs to the strategy, not the learner.
- Learned **θ ≈ 2** (1.5–2.0 over three seeds) in **~1 minute**. That matches the hand-chosen gain of 2.
- Noise σ 0.3 on every action: 8 of 8 exploring episodes fell (θ = 0), 5 of 8 even at θ = 2.
- PPO on G1WalkEnv at 30k steps with std 1.0 scored **94.7**, worse than standing (774). With std 0.135
  it got 776: it learned not to fall, not to walk.

**Traps**
- **Random noise on every action** shakes a balancing robot over, so it learns nothing. The fix is to
  keep each episode steady and **put the randomness in θ**.
- "**More gain is better**": no. Too much gain over-corrects and falls.
- **The reward is a design choice**: the robot learns whatever it pays for. With ALIVE = 0, falling ends
  the penalties.

---

## Week 9: PPO, and testing in new worlds

**Big idea.** A real policy is a **network** with thousands of numbers, trained by **PPO** with millions
of practice decisions, so simulation speed matters. Two policies were tested against a sideways shove:
**PPO nominal** (one world) and **PPO random** (random **friction 0.3–1.2, torso mass −5…+10 kg, motor
kp 0.7–1.3**: *domain randomisation*). Then both met worlds they never saw.

**Key ideas of PPO (no derivations)**
- **Actor** π_θ(a|s): chooses actions. Network 42 → 128 → 128 → 12, σ = e⁻² ≈ 0.135.
- **Critic** V_φ(s): predicts how good a state is. **Used only in training.**
- **Advantage: A = (what actually happened) − V(s)**. A > 0 makes the action more likely; A < 0 makes it
  less likely. Example: V = 10, return 12 gives A = +2.
- TD error δ = r + γV(s') − V(s); on a fall δ = r − V(s). GAE blends these: λ = 0 gives δ (biased, low
  noise), λ = 1 gives G − V (unbiased, noisy); λ = 0.95 was used.
- **Clipping:** the ratio ρ = π_new/π_old stays within 1 ± **0.2**, so one bad batch cannot ruin the
  policy. Objective = min(ρA, clip(ρ, 0.8, 1.2)·A):
  - A = +2, ρ = 1.5 gives min(3.0, 2.4) = **2.4** (no gain past 1.2)
  - A = −1, ρ = 0.5 gives min(−0.5, −0.8) = **−0.8** (no gain below 0.8)
  - A = −1, ρ = 1.5 gives min(−1.5, −1.2) = **−1.5** (mistakes are never hidden)
- PPO is on-policy: each batch (16 × 256 = 4,096 decisions) gets 20 gradient steps and is then thrown away.

**Amdahl's law:** if a fraction s cannot be shared, the **best speed-up = 1/s**. s = 0.05 gives 20×;
s = 0.1 gives 10×; s = 0.01 gives 100×. With n workers: S = 1/(s + (1−s)/n).

**Numbers**
- Each policy: **3 million decisions**, ~**16 min on 36 cores** (hours on one laptop core). 150 M decisions
  = 1.5 billion physics steps ≈ 27 h on one core.
- Normal world: **stand still survives 60 N; PPO survives 80 N** (PPO random also 9/10 at 100 N).
- New worlds: **PPO random best in every world**, even just outside its box: **+15 kg survives 120 N**
  (hold falls with no shove at all), ice 0.2 gives 100 N, weak servos kp 0.6 give 80 N (PPO nominal: 3/10).
- **Week 8's ankle rule did not help against a sideways shove** (60 N, same as hold): it only acts on
  forward tilt.
- A privileged teacher (sees pelvis speed, the shove, the world) was *worse*: 3/10 at 60 N.

**Traps**
- "**Robust**" means nothing alone. Ask: robust *to what*? It is proven only in the worlds you tested.
- **10/10 does not prove 100 %**, only a rate above ~70 % (a 95 % interval of 0.69–1.00). **9/10 vs
  10/10 is not a real difference**; 10 vs 0 is.
- **Many envs in a loop on one core are not parallel** (DummyVecEnv: 16 envs = speed of 1). You need
  processes (SubprocVecEnv, up to your cores) or a GPU (MJX: `jit` + `vmap`).
- **Sim ≠ reality:** delays, sensor noise, motor limits, contact. Each must be added on purpose.
- Domain randomisation promises nothing outside its box (those worlds carry zero weight).

---

## Week 10: planning while moving (MPPI), and copying an expert

**Part 1: MPPI (no learning).** Every **40 ms** the robot:
1. imagines **64 futures** in the simulator, **0.4 s** ahead (10 knots × 12 servos = 120 numbers);
2. scores each with a **cost** (low = good);
3. takes a weighted average that favours the cheap futures;
4. does the first 40 ms of that plan, shifts it, and plans again (**MPC**, receding horizon).

It works because MuJoCo can be **restarted from the current state**. It never differentiates the
physics, it only runs it. It cannot see the shove coming (the shove is not part of the copied state).

**MPPI weights: w_k ∝ e^(−J_k/λ).** J_k is the cost of future k and λ the temperature.
- **Small λ: only the best future counts. Large λ: all count equally.**
- Each extra λ of cost divides the weight by e. Example: λ = 0.1, costs 2.0 vs 2.2 gives a ratio of e⁻² ≈ 0.14.
- K_eff = 1/Σw². At the lab's λ = 0.05 it is about 1, so in practice MPPI "keeps the best of 64".
- The code subtracts J_min only to avoid underflow. ε₀ = 0 keeps the old plan as a candidate.

| | Learning (wk 7–9) | Planning (wk 10) |
|---|---|---|
| thinks | before, for hours | while moving, every step |
| needs | a reward + lots of practice | a simulator of the world |
| new task | retrain | just change the cost |

**Part 2: behaviour cloning.** The planner is slow (~90 ms per decision), so record an **expert** and fit a
fast **copy** with least squares (no reward). **DAgger**: run the **copy**, ask the **expert** what it
would do at the copy's states, add those, refit. It needs an expert you can ask; a recording can't be asked.

**Numbers**
- **150 N:** standing still falls; the planner **survives by stepping**, but its feet travel **3 m**,
  because nothing in the cost says "stop".
- Planner ≈ **90 ms per decision**, slower than real time (~0.4×). With 2 samples it fell at 150 N;
  4 and 16 samples stood.
- Copy the **ankle rule from tilt**: works **as well as the expert**.
- Copy from **29 inputs**: fit error 0.003 rad (almost perfect), but it **fell at every push**.
- Copy of the planner: fit error 0.188 of a 0.202 rad spread, because the planner is mostly random samples.

**Traps**
- "**Small fit error = good copy**": no. Test the robot, not the fit. The 29-input copy read the
  *result* of the action (ankle angle) instead of its *cause* (tilt), made small mistakes, and drifted
  into states it never saw (**covariate shift**).
- **The copying rule:** the expert's action must (1) depend on **what the copy can see**, (2) **not be
  random**, (3) react to the robot (**closed loop**). The planner breaks (1) and (2), because it uses
  hidden state and random samples.
- **The cost is the specification:** the robot does what the cost says, not what you meant.

---

## Week 11: camera, words, and the check

**Big idea.** "Look at the green ball":
1. **Words → colour** (lookup; an unknown word such as "crimson" means **refuse**; "not the red one, the
   blue one" gives red, because it has no grammar);
2. **Picture → direction** (pixels close to that colour, take their centre; fewer than 4 pixels means "not seen");
3. **Turn** the waist (P controller, like week 5; 10× a second for 2 s);
4. **Check**: take another picture and require the ball within 5° of the middle.

**Main lesson: a check that uses the same sense that made the mistake will agree with the mistake.**
A good check needs a **second, independent** sense (e.g. turn a bit and predict where the ball should
move; blob size and shape; a stricter test; a different detector).

**Formulas**
- u runs from −1 (left edge) to +1 (right edge), with a 90° view (edge = 45°): **azimuth = arctan(−u)**.
  u = +1 gives −45° (turn right); u = −1 gives +45° (turn left); u = 0 gives 0° (no turn); u = 0.5 gives ≈ −27°.
- **Colour distance d = √((r−r_c)² + (g−g_c)² + (b−b_c)²)**, each channel 0–1; counted if **d < 0.25**.
  Max √3 ≈ 1.73. Example: (0.2, 0.7, 0.1) vs (0.1, 0.8, 0.1) gives √0.02 ≈ 0.14, so it counts.
- **Turning loop: error_next = (1 − g) × error**
  - 0 < g ≤ 1: smooth, no overshoot (g = 0.5: 20° → 10° → 5°; g = 1 finishes in one step)
  - 1 < g < 2: overshoots, then settles (g = 1.5: 30 → −15 → 7.5)
  - **g ≥ 2: unstable** (g = 3: ×(−2) each step, so the error doubles and flips sign)

**Numbers**
- As shipped: **8/8 looks within 0.3°**; the hidden ball and "crimson" are correctly refused (8 of 10 is right).
- **Threshold too strict (0.05):** refuses everything. A **safe** failure.
- **Threshold too loose (0.6), or dim light:** says "done" while up to **~40° off**, and even "sees" a
  ball **behind** the robot. A **dangerous** failure.
- Gain 2.5: loses 4 of 8 balls out of view and refuses them (safe).
- A trained CNN: **1°** on red balls, **28° off on blue**, **no warning** (worse than guessing at 26°).
  The attention model was up to 0.98 "confident" on a ball that wasn't there.

**Traps**
- "**The robot checked, so it is right**": not if the check uses the same faulty detector.
- **Neural nets can't say "I don't know"** unless trained to. They can be confidently wrong.
- **A language model** can map crimson to red, but it **does not remove the need for a check**.
- The "true error" column is the simulator's answer key. The robot never uses it.

Theory on the slides (lower priority): POMDP and belief (week 6's filter was one); RL from pixels (a CNN
encoder trained by the RL loss); a 0/1 "centred" reward is sparse, and a learner climbs the check's
mistakes; **HER** relabels a failed episode with the goal it actually reached (needs off-policy, 0.12 → 0.45
after 1k episodes); **VLA** = behaviour cloning at scale (picture + words → action tokens) and still
needs a check.

---

## How the weeks chain together

| Week | Method | Needs | Learns / stores | Model? | On/off | What the next week removes |
|---|---|---|---|---|---|---|
| 7 | value iteration | full rules **P** as a table | V*, π* in a table | model-based | neither | 7b: learn **without P** |
| 7b | Q-learning / SARSA | small table of states, samples (s,a,r,s') | Q table | model-free | off / on | 8: drop **the table** |
| 8 | policy gradient (parameter search) | one number to tune, a reward | θ (one gain) | model-free | on | 9: a **big network** |
| 9 | PPO (+ domain randomisation) | millions of practice decisions | actor + critic networks | model-free | on | 10: **plan instead of practise** |
| 10 | MPPI; behaviour cloning / DAgger | a simulator; or an expert | nothing (plans); a copy | model-based; (no reward) | –; expert's data | 11: **see with a camera** |
| 11 | camera + words + check | a way to check the result | hand-written detector + P control | – | – | — |

Formula sheet in one glance:
G = Σγᵏr · r/(1−γ) · H = 1/(1−γ) · V = r + γV' · y = r + γ(1−term)V' ·
Q += α[r + γ max Q' − Q] · SARSA: Q(s',a') · rows = Π bins · θ += η(G⁺−G⁻)ε/2σ ·
A = actual − V · speed-up ≤ 1/s · w ∝ e^(−J/λ) · az = arctan(−u) · d = ‖p − c‖ · err' = (1−g)err, stable 0 < g < 2

---

## Where the slides and the guide disagree (go with the guide)

- **Ankle rule vs sideways shoves.** In week 8's lab the ankle-pitch gain (≈2) *stands* at 75 N sideways,
  where holding falls at 70 N. Week 9's test (a different setup) and the guide say the ankle rule
  "did not help against a sideways shove" (both at 60 N). For the exam: it **does not help in week 9's test**.
- **Random baseline:** the guide says ~26 (the week-7 deck: 25.78 in 0.66 s; the lab table: 32). Any
  "tens, falls in under a second" answer is right.
- **Fall tilt:** the old week-7 HTML deck says 0.7 rad; the code tests sin θ > 0.7, which is **44°** (guide).
- **"Millions of episodes"** (guide, week 9 summary row) vs **3 million decisions** (guide's numbers, slides).
  The budget is counted in decisions; at 250 per episode that's ~12k episodes.
- **Turning gain:** the model says no overshoot for g ≤ 1, yet on the robot g = 0.8 overshot red by 8°
  (the waist lags). The exam formula is the model.
- The files `week08 - ppo`, `week09 - reward`, `week10 - scaling`, `week11 - planning` in `lectures/slides/` are
  the **old** numbering. Their content (PPO basics, reward shaping, scaling, MPPI) now sits in weeks 8–10.
