# Embedded Software final: cram sheet (lessons 12-18)

**Exam:** Tue 2026-12-15, 14:00. 33 MCQ, 60 min, closed book, no calculator. Lessons 12-18, 4-5 questions each.
Ideas, not register bits; "easier than the midterm". No penalty for wrong answers: answer all 33.

**Drill:** `python quiz.py --deck embedded-final` in dlcv-midterm-quiz, or the web app.
Cards: `D:/coding/dlcv-midterm-quiz/embedded-final/questions/` (274 cards, ★ = the professor's practice problems and traps).

Source of truth: `course-repo/projects2026_arm/exam_final/overview.md`. Question types: "what happens next", "why is it designed this way", "which rule / sensor / layer wins", very light arithmetic.

---

## 0. The ten ideas that come back (learn these first)

| Idea | One line |
|---|---|
| **SITL** | Control code is real; only the world (physics, sensors) is simulated, on the same chip (13-18). |
| **The contract** | `control_step(const sensors_t *in, actuators_t *out)`. Controller sees sensors only, never the truth, so the same file runs on a real robot and on a PC. (Game: `pad_t`.) |
| **No sensor is perfect** | Fast sensors drift (gyro, accel integrated). Slow sensors don't drift but are noisy or late (accel-for-tilt, GPS). Combine. |
| **Complementary filter** | `est = α(est + rate·dt) + (1 − α)·slow`, α = 0.98. Gyro short-term, slow sensor long-term. |
| **Cascade** | Loops inside loops. Inner several times faster (5-10×). Every stage has a limit. |
| **PID** | P pushes, I removes a steady offset (wind, weak motor), D damps (adds lead). |
| **Failsafes first** | Checked every cycle, before any control law, so no mode can skip them. |
| **Determinism** | Same seed + same inputs = bit-identical result, so a change you see is your change. |
| **Physics sets limits** | Tyre grip in a corner, motor lag: no code beats them. |
| **Budgets** | STM32C031C6: Cortex-M0+, 48 MHz, 32 KB flash, 12 KB RAM, **no FPU** (float op = library call), **no cycle counter**. |

Highest-priority task is always the **world/physics** task (physics must never stall). Display is always lowest.
Shared structs: **one writer**, readers copy whole in a short critical section (no tearing).

---

## 12. Game (arcade on a 128×64 OLED)

**Big idea:** a loop that keeps time. Fixed tick, pure-C games, testable on a PC. (How pixels reach the display is NOT on the exam.)

- **Platform vs game:** games never touch clock/pins/registers. They get `pad_t` once per tick, draw into RAM, call `sfx()`. Only `Main.c` touches hardware. Same games run in the PC host test. Same shape as later `control_step()`.
- **Fixed step:** tick = **20 ms = 50 updates/s**. Speed comes from `next += TICK_MS`, not from draw time. Nothing due: sleep with `__WFI()`.
- **Trap:** a slow frame does **not** slow the game: the **next frame runs two updates**. Updates stay 50/s; only fps drops.
- **Spiral of death:** catching up takes longer than the time caught up on, so it never draws again. **`MAX_CATCHUP` (4)** drops lost time: game **slows down instead of freezing**.
- **Deterministic:** fixed step + seeded xorshift32 = same seed + same inputs = same game. Variable dt would make physics depend on frame time (ball tunnels through bricks, differs per board).
- **Superloop, not RTOS:** a game is one pipeline (input → update → draw); tasks buy locking, no parallelism. **RTOS earns its place when deadlines differ** (drone control vs slow display).
- **Input:** `pressed` = edge, true for one read only; `down` = level, still held. FLAP flaps on `pressed` (holding must not flap 50×/s). SNAKE steers on stick **level**. Read the pad every tick, never skipped, or presses get lost.
- **`const` on ARM** → flash (`.rodata`), ordinary load, one address space, no `PROGMEM`. Forget `const`: still works, silently costs RAM.
- **Euler:** `vy += GRAVITY; by += vy;`. Integer maths **truncates toward zero** → keep positions in 1/256 px (paddle bug: `x*4/100` = 0 for small pushes).
- **Collision:** 4 comparisons (AABB). **One step < thinnest thing it can hit** (no tunnelling).
- **xorshift32:** shifts + XORs, no divide. Seed = tick you pressed A. **Not for secrets** (predictable).
- **Sound:** TIM3 PWM keeps the tone with no CPU.
- ★ **`$SCORE` checksum catches accidents (typo, cut line), not cheating** (anyone can checksum a fake). Stopping cheats needs a secret (MAC).

## 13. Drone attitude (quad that does not exist)

**Big idea:** a quad only changes 4 motor speeds; it steers by tilting; a feedback loop at 250 Hz keeps it level because it is not stable on its own.

- **Hover:** 4 thrusts = weight; each motor ~**31 %**. Spare thrust (down 31 %, up 69 %) is what lets it steer. Motor lag 30 ms; a motor cannot push down.
- **CW (M0, M2) + CCW (M1, M3) on diagonals** → twists cancel, frame doesn't spin.

| Move | Faster | Slower |
|---|---|---|
| roll right | left M0, M3 | right M1, M2 |
| pitch nose up | front M0, M1 | rear M2, M3 |
| yaw right | CCW M1, M3 | CW M0, M2 |

- **Yaw is the weak axis** (only the small drag twist).
- **Tilt to move:** `a = g·tan θ` (45° → a = g). "Attitude is how a drone steers."
- **Angle mode:** stick = "be at 20° roll". (Acro = rate; position mode = go there.)
- **Contract:** `sensors_t` in, `actuators_t` out, no registers/RTOS → runs on PC (`host/sitl.c`). **`seq`** (+1 per sample) makes a frozen sensor visible. Pilot stick = just another input.
- **Sensors:** accelerometer **never drifts but noisy** (vibration). Gyro **smooth but bias integrates into a ramp**.
- ★ Gyro only: flew "level" by its estimate while truly leaning 26°; failsafe didn't fire. **A failsafe is only as good as the number it checks** (the estimate, not the truth).
- **Complementary filter** α = 0.98: `τ = α·dt/(1 − α)` ≈ **0.2 s** at dt 4 ms. Leftover error = **bias × τ, a constant, not a ramp**. α → 1: smoother, more bias error. α → 0: less bias error, more noise. α = 0 accel only, α = 1 gyro only. Error has a minimum: pick α by measuring.
- **Two loops:** outer angle → rate request (≤ 200 °/s); inner rate → differential thrust. **Inner must be several times faster.** Inner uses the gyro directly.
- **Rate PID:** I trims a weak motor; **D on the measurement** (stick jump doesn't kick the motors).
- **Anti-windup:** stop integrating while output is pinned. Without it: held still, released → **flipped**. Integrators zeroed while disarmed.
- ★ **Mixer sign flipped → not a drift, it runs away (positive feedback), crash in < 1 s.**
- **Clamps:** rate ±200 °/s, each axis ±0.25 (roll must not starve pitch), motor 0..1.
- **Arm** only: throttle low, after 0.5 s good samples, level. **Disarm:** > 60° tilt, NaN/absurd reading, `seq` frozen. Failsafe never re-arms itself: cycle the switch.
- ★ **`!(x < 35)` not `x > 35`:** every comparison with NaN is false; `x > 35` lets NaN through.
- **Kp too low → oscillates** (inner can't keep up with outer). **Too high → buzzes** (lags add up to half a cycle).
- Tasks: world 500 Hz (top), ctrl 250 Hz, pilot, shell, display. Measured: **the simulated IMU cost more CPU than the flight controller** → measure before you optimise.

## 14. Drone missions (where to go, how to come home)

**Big idea:** aircraft decides in time; ground sends intentions. Estimate from late/noisy sensors, cascade with limits, failsafes first.

- **Two tiers:** aircraft (C, RTOS, 50 Hz) owns estimation, control, modes, **failsafes**. Ground (Python) owns mission, log, score. Link dies → aircraft keeps flying, decides itself. Ground sends **intentions, never stick movements**.
- Contract: `sensors_t` = accel, compass, baro, **GPS 200 ms old**. `actuators_t` = **tilt, thrust, yaw rate** (not motor speeds).
- **Time-scale separation:** lesson 13's whole attitude loop replaced by an 80 ms lag, fair because inner ≫ faster. **Each loop 5-10× slower than the one inside.** Near 1×, hold falls apart.
- **Tilt costs lift:** 25° loses `1 − cos 25° ≈ 9 %`. Drag on speed **relative to air**: hover in 8 m/s wind needs `0.35 × 8 = 2.8 m/s²`.
- Wind gusts from xorshift32: same seed = same storm = bit-identical flight.
- Battery drain ∝ thrust^1.5. **`BAT_LOW` 25 % → RTL; `BAT_CRIT` 10 % → LAND in place.**
- **Sensors:** accel fast but biased → drifts. GPS 10 Hz, 200 ms late, wanders (0.65 m). **No filter removes an error every fix shares.**
- **Alpha-beta filter:** predict with accel every 20 ms, correct with GPS every 100 ms. α = share of surprise to position, β = to velocity. Fixed-gain cousin of Kalman.
- ★ **Delayed-state fusion:** compare a late fix with the estimate **from 200 ms ago** (ring buffer `fc.hx[]`), not now. Comparing with now blames GPS for distance flown (4 m/s × 0.2 s = 0.8 m).
- Altitude: complementary filter (accel fast, baro average).
- **Cascade:** position → velocity setpoint → velocity PI → acceleration → tilt + thrust → lesson 13 → physics. **Tilt capped at 25°**: no error can command more. Limits make cascades safe.
- ★ **Integral = wind gauge:** P only settles **downwind** (needs an error to lean). With I: leans into wind, no offset; the integral value reads the wind.
- ★ **Seen / blind / true:** seen = estimate − setpoint (tuning fixes); blind = truth − estimate (better sensors fix); true = truth − setpoint (both). **Reports seen, judged on true.**
- **Modes:** DISARMED → TAKEOFF → HOLD/MISSION → RTL → LAND → DISARMED, all through `enter()` (logs + defined setpoint). **RTL: climb to ≥ 10 m, fly home, land on home.**
- Line following: split along-track and cross-track so the correction back to the line has its own budget.
- **Waypoint "reached"** when the **estimate** is within 1 m (so truly missed by up to 1 m + blind error).
- ★ **Failsafes every 20 ms, before mode logic.** Critical battery checked **first** → LAND (going home at 9 % is wrong). Low battery or fence → RTL.
- **Pre-flight:** mission breaking the fence refused on the ground; arming needs 1 s of GPS + battery.
- **Link:** `$...` frames, positions **integer decimetres** (no floats on wire). No handshake: wait `$ACK`, resend ≤ 3.
- ★ **Parser trusts nothing:** checksum, length (**refused, never truncated**), field count, strict numbers ("12abc" ≠ 12), range. **Valid checksum = undamaged, not sensible.**
- Scoring uses `$TRU` (simulator truth). Tasks: `world` highest. **One lock order** (`fc_lock` then `world_lock`) = no deadlock. "Copy, then work" under a lock. M0+ no FPU: each float op = library call.

## 15. Line follower (robot inside the chip)

**Big idea:** SITL robot; steer by wheel-speed difference; tyres set the corner limit; D is what speed costs.

- `world` prio 5, 200 Hz (5 ms) = physics + **the judge**. `control` prio 4, 100 Hz. Rate-monotonic: shorter period = higher priority. Late physics step = robot that teleports. Display (100 ms) gets leftovers.
- Controller gets 7 line readings, 2 encoders, knob, time; returns left/right wheel speeds (mm/s). **Never told where it is.** Swap `world.c` for drivers: `control.c` unchanged.
- Readings 0..1000: **1000 = black tape, ~100 = white floor.**
- **Differential drive:** `v = (wl + wr)/2`, `ω = (wr − wl)/100 mm`. **Right faster = turn left.** `left = v − turn, right = v + turn`.
- ★ P12: 300/300 → straight at 300 mm/s. 300/−300 → forward speed 0 → **spins on the spot**.
- **Motor lag** τ = 40 ms (63 % after 40 ms) → lap 1 slower than lap 2 (standing start).
- **Friction circle 0.7 g** shared by braking, accelerating, cornering. Ask more → slides. **Corner limit `v = √(0.7 g × R)`**: tighter corner, lower speed. Physics, not code.
- ★ **Encoders count wheels, not ground:** sliding → wheels keep turning → phantom distance. So this controller ignores them.
- **Line position:** `pos = Σ(w·y)/Σw`, `w = reading − thr`. Subtracting `thr` **keeps the white floor from voting**. Interpolates to a few mm (not 13 mm steps).
- **Why D:** sensors 70 mm ahead give a free lead (70 mm ÷ v). At high speed it shrinks below the 40 ms motor lag → **P alone weaves**. At 1400 mm/s P only was ~3.3× slower; PD clean. "**The D term is what speed costs.**"
- **D's cost:** differentiates noise → motors chatter. Low-pass filter on D halves chatter, but **too much filter = delay**, and delay is what D was cancelling.
- **Behaviours:** big error → corner → slow down (up to half). Lost line near middle → **gap** → drive straight (≤ 400 ms). Lost at an edge → overshot corner → **spin toward that side**. ≥ 5 sensors dark → **crossing** → hold last error.
- ★ **Judge lives in `world.c`** because it needs the truth. Lap counts after half distance. **DNF:** no tape for 1 s, or > 150 mm from line.
- **Centre sensor dead** → thinks line lost while it's right underneath. **Bright room** (+400): floor reads 500, every sensor votes → **raise `thr` to 650**: calibration, not cleverness.
- Sharing: one writer per struct; track points behind a **mutex**; **priority inheritance** lends the display prio 5 while the world waits. `$LAP` frames checksummed; leaderboard ranks controllers, not manual drivers.
- Timing: 5 ms at 48 MHz = **240 000 cycles** (model: ~84 % used). Slow simulator → **overrun guard** → slow motion, not a frozen board.

## 16. Navigation (room it has never seen)

**Big idea:** where am I (estimate), what's around me (map), how do I get there (plan). Deliberative = smart, reactive = alive; reactive wins.

- `nav.c` never includes `world.h`; only `sensors_t`/`actuators_t` cross.
- World is wrong on purpose (lag, wheel sizes, gyro bias, noisy/lost echoes). **A wall stops the body, not the wheels** → collision also corrupts odometry.

| Layer | Job | Kind |
|---|---|---|
| 1 Estimate | wheels + gyro → pose | |
| 2 Map | beams → occupancy grid | |
| 3 Plan | A* | deliberative: slow, clever, only as good as the map |
| 4 Follow | pure pursuit → v, ω | deliberative |
| 5 Protect | brake, back off | **reactive: fast, dumb, may override everything above** |

- **Dead reckoning:** distance from wheels, **heading from gyro**. Heading from wheels: small wheel mismatch → big heading error → 0 of 25 arrived.
- ★ **Gyro bias:** 4 mrad/s even when still (14°/min raw). **Stand still 2 s at start-up, average 50 samples**: standing still, the reading IS the bias. Noise falls as **√N**.
- **Occupancy grid:** 32 × 14 = **448 cells** of 10 cm, one `int8_t` each = 448 B. Beam passes: **−1** (floor); echo cell: **+3** (wall). ≥ +2 wall, ≤ −1 floor, else unknown.
- ★ **Resolution is a memory decision:** halve the cell → 4× cells → 4× RAM per array; at 5 cm the nav state exceeds the chip.
- ★ **Optimism: unknown = free** (small cost +3), then **replan** as walls appear. (Unknown = wall → no path at all.)
- **A\*:** lowest **f = g + h**. g = cost so far (10 straight, 14 diagonal ≈ 10√2). **h must never overestimate** → cheapest path. No corner cutting. All integers. Open list (160) **measured, not guessed**; overflow reported loudly.
- **Costmap:** wall 255 (never), next to wall +12, two away +4, unknown +3, floor 0. **Inflation** keeps the plan off walls.
- **Replan** when a path cell becomes wall, a diagonal cuts a new wall's corner, or robot far from path.
- **Pure pursuit:** carrot one lookahead (220 mm) ahead; drive the arc (curvature = 2 sin α / L).
- **Reactive brake:** stop if `gap < 25 mm + v²/(2a)` (2× speed → 4× braking part). Turning on the spot still allowed. ★ **Never reads the map → a wrong map can't fool it.** Brake off ≈ 10 collisions/run; on: 0.
- ★ **Plan vs brake disagree (stuck 1.5 s): reactive wins**, vetoes the cell for 20 s; planner plans around it.
- **Timing:** world (20 ms) higher priority than robot (40 ms): physics never waits for a slow plan. A* ≈ 10-11 ms on M0+. No cycle counter: `ms × 48 000 + how far VAL counted down`.

## 17. Balancing: PID vs LQR

**Big idea:** an inverted pendulum on wheels must drive under its own lean. Estimate first, then control. PID on tilt is not enough; cascade works; LQR computes all four gains from costs.

- SITL: world 1 kHz (1 ms), control 200 Hz (5 ms). In: gyro, accel, encoder, speed command. Out: **one motor voltage**. `control.c` never includes `world.h`; true tilt only in the world.
- **Must drive forward to stop falling forward** (wheel acceleration swings the body upright).
- **`params.h` = one source of truth** for `world.c`, `control.c`, `lqr.py` (Python parses it). Edit it and forget to paste K → `run.sh` fails.
- **Motor:** back-EMF: a volt buys less torque the faster the wheels turn. Never above 7.4 V (clipped).
- **Semi-implicit Euler:** speeds first, then positions from the NEW speeds (plain Euler adds energy). **Not RK2:** doubles CPU time; every float op is a library call.
- ★ **Pole +7.04/s:** tilt grows e-fold every 142 ms. **5 ms is 28× shorter (> 10×) → 200 Hz is enough.**
- **Sensors:** gyro has bias (integrated → grows forever); **accelerometer can't tell leaning from accelerating**; encoder measures wheel angle **relative to the body** (add tilt back).
- **Complementary filter** α = 0.98 (τ ≈ 0.25 s at 5 ms). Gyro only: error only grows. Accel only: **fell**.

| Controller | Sees | Gains | Result |
|---|---|---|---|
| PID on tilt | θ, ∫θ, θ̇ | hand-tuned | balances but **rolls away, falls at 7.8 s** |
| Cascade | outer: position, speed → lean; inner: lean → volts | hand-tuned | works; **settles fastest**, carries most |
| LQR | all 4 states, `u = −Kx` | **computed** by `lqr.py` | **biggest push, least voltage** |

- ★ **Failsafe** (tilt > 50° → 0 V) runs **before** any control law.
- **PID on tilt** knows nothing about wheel position → nothing restores it (eigenvalue exactly 1). Adding I → 89 s swing, inside the unit circle: ★ **"stable is not good."**
- **Cascade:** to go forward, first lean forward. Tune inner first, outer several times slower. **Lean clamp ±6° too tight → fell** (windup through the set-point).
- Cascade multiplied out ≈ the same 4 gains as LQR; the difference is **how you get the numbers**.
- **LQR:** minimise `J = Σ(xᵀQx + uRu)`. Q = how much each error hurts, R = how much each volt costs. **Only ratios matter.** Raise R → lazier motor, more wander. Raise q_θ → stands straighter. Raise q_x → holds spot harder.
- `lqr.py`: discretise (u held 5 ms), iterate Riccati, check **all closed-loop eigenvalues |z| < 1** (stable). **LQR is optimal for the cost you wrote, not the one you meant.**
- **Firmware:** one writer per variable (others post requests); multi-field snapshot copied in a short `__disable_irq()` section.
- ★ **TIM14 as stopwatch** because the **M0+ has no cycle counter** (DWT CYCCNT is M3+). `48 MHz / (47 + 1) = 1 MHz` → 1 count per µs. `EGR.UG` loads the buffered PSC at once.
- CPU estimate was 3× low: soft-float calls cost far more than guessed.

## 18. Sumo competition

**Big idea:** contracts, budgets and determinism make a tournament fair and checkable.

- SITL: 5 of 6 files compile on a PC; only `Main.c` is chip-specific. Every robot is the same machine; only the brain differs.
- **`strategy_step()`:** in = `robot_view_t` (own sensors only, no position/map). Out = `left`, `right` (−100..100 %). Memory = `strategy_mem_t`, **64 bytes, zeroed every round**.
- ★ **No globals, no `static`:** student vs student = same code twice, a static would be **shared**; a global surviving into the next match makes results depend on history (can't re-run to check). Checked with `nm` → REJECT.
- **Differential drive:** equal forces straight, opposite forces spin. Forward = F_L + F_R; turn from F_R − F_L. Sideways: only grip. Top speed 0.8 m/s; above grip the wheel slips.
- **Angle:** pushes back only along its wheels; side grip weaker (0.6 vs 1.0). **Nose to nose, equal robots don't move.** Hit from the side can't fight back. **Never be side-on.** On `BUMP_LEFT/RIGHT`: turn your nose to it.
- **Sensors:** 3 distance cones to 600 mm, **3 % of reads miss** → don't trust one reading. Encoders measure the **wheel**: commanding forward + wheels stopped = **stall** (pushing match); being pushed back → encoders still say forward.
- ★ **Line arithmetic:** 0.8 m/s × 20 ms = **16 mm per call**; border 25 mm → **1-2 reads → act on the first**.
- **Referee:** sense both, think both, move both (else robot 1 sees 20 ms into robot 0's future). Sides alternate.
- **Two rates:** physics 5 ms (contact needs small steps: 4 mm), control 20 ms (16 mm/call). Distance per step = speed × period.
- ★ **Determinism (P10):** same seed → **everything bit-for-bit identical**, same hash. How: one xorshift32 per purpose, noise drawn on every read, no state outside the match, no fused multiply-add.
- ★ **Budget 20 000 cycles ≈ 417 µs** per call, judged on the **worst** call, not the average. Over budget → rejected. Time from SysTick: `ticks × 48 000 + (47 999 − VAL)`.
- ★ **P11:** CPU can't keep up → match **slows down, never skips steps** (skipped steps would change the result).
- **Submitting:** TA re-runs your `student.c` with the same seed → must get the same `$RESULT` hash. Same strategy = same hash (the hash is the behaviour).

---

## Numbers worth knowing (only these)

20 ms tick / 50 ups · MAX_CATCHUP 4 · hover 31 % · `a = g tan θ` · α 0.98 · `τ = α dt/(1−α)` (0.2 s at 4 ms, 0.25 s at 5 ms) · leftover = bias × τ · 250 Hz drone loop · ±200 °/s, ±0.25, 0..1 · disarm > 60° · cascade 5-10× · tilt cap 25° · 1 − cos 25° ≈ 9 % · drag 0.35 × 8 = 2.8 m/s² · GPS 10 Hz, 200 ms late · BAT_LOW 25 % RTL, BAT_CRIT 10 % LAND · RTL ≥ 10 m · ACCEPT 1 m · `v = (l + r)/2` · right faster = left turn · motor τ 40 ms (63 %) · 0.7 g · `v = √(0.7 g R)` · 1000 tape / 100 floor · thr 650 in bright room · 240 000 cycles per 5 ms · 448 cells · −1 / +3 · f = g + h, 10 / 14 · inflation +12 / +4 / unknown +3 / wall 255 · lookahead 220 mm · brake `25 mm + v²/2a` · stand still 2 s · world 1 kHz, control 200 Hz · pole 7.04 → 142 ms, 28× · failsafe 50° · `u = −Kx`, |z| < 1 · PSC 47 → 1 µs · 64 B mem · 16 mm per call, 25 mm border · 20 000 cycles ≈ 417 µs.

## The 12 practice problems (one-line answers)

1. $SCORE checksum: catches accidents, not cheating.
2. `!(x < 35)`: comparisons with NaN are false; this catches NaN, `x > 35` doesn't.
3. Flipped mixer sign: runs away, crashes in under a second (positive feedback).
4. Reports seen (estimate − setpoint), judged on true (truth − setpoint).
5. Judge in `world.c`: needs the truth the controller never gets.
6. Sliding encoders: wheels keep turning while the robot slides.
7. Brake ignores the map: a wrong map can't fool it.
8. TIM14 not a cycle counter: M0+ has none (DWT CYCCNT is M3+).
9. 5 ms vs 142 ms: 28× shorter, acts many times before the tilt grows.
10. Same seed twice: everything identical (same hash).
11. Slow down, not skip: skipped steps would change the result.
12. 300/300 straight at 300 mm/s; 300/−300 spins on the spot.
