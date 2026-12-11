# Week 13: Scaling: Ethereum Beyond One Chain (slides)

**Blockchain · Week 13 ("Lecture 16" in Homework 4) · 30 pages · Dr. Jalolliddin Yusupov · dated 12/4/2026 · online, asynchronous**
Source: [week13 - Scaling - Ethereum Beyond One Chain (slides).pdf](../slides/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).pdf) *(4.8 MB, eClass `Slide 16 Scaling.pdf`)*.
VODs: Part 1 (51:31) and Part 2 (41:36), not transcribed yet.

Quiz 3 (4%) is built on this lecture. The instructor says its questions are **new calculations on these topics**,
not look-ups, so the formulas below matter more than the numbers. **Answer format:** decimals as the question asks
(e.g. `1904.762`), a dot for decimals, no commas or spaces inside numbers (`800000`).

---

## The one-line story

One Ethereum block holds 60,000,000 gas every 12 s. At most a few hundred transactions per second fit, and the
world would need tens of thousands. Making blocks much bigger would cost decentralisation, because fewer people
could run a node. So the daily work moves to **layer 2** chains, which run transactions themselves and post the
data to Ethereum. **Ethereum became the court and the vault; the daily work moved upstairs.**

## Part 1 · The limit

**Timeline (p. 3):** Dec 2017 CryptoKitties is ~25% of traffic · 28 May 2021 first block of Arbitrum One · 1 May 2022
the fee storm (one NFT sale fills blocks) · 13 Mar 2024 **Dencun** (blobs) · 7 May 2025 **Pectra** (more blobs,
accounts may run code) · 3 Dec 2025 **Fusaka** (60M gas blocks).
Gas limit history: **30M** (Mar 2024) → **36M** (May 2025) → **60M** (since Dec 2025).
Why not 600M? Every node runs every transaction. A 10× block needs a computer and connection fewer people can afford.

**TPS = (block gas limit ÷ gas per transaction) ÷ seconds per block** (p. 4)

| What goes into the block | Gas each | Fit into 60,000,000 | Per second (÷ 12 s) |
|---|---|---|---|
| plain ETH transfers | 21,000 | 2,857 | **238** |
| ClassToken transfers | 52,189 | 1,149 | **95** |
| ClassVote votes | 66,448 | 902 | **75** |
| what Ethereum really carried (100 blocks to 26,551,422) | mixed | 32,196 in 1,188 s | **27.1** |
| 8 billion people, one payment a day | | 8,000,000,000 ÷ 86,400 s | **92,592** |

Note the slide **rounds the "fit" down** to whole transactions (1,149.66 → 1,149) before dividing by 12, and
truncates the result (95.75 → 95). Read the question for whether it wants the floor or the decimals.

**Trilemma (p. 5):** secure · decentralised · fast-and-cheap. Pick two. Ethereum chose secure + decentralised.

| Three ways to more speed | What is given up | Who chose it |
|---|---|---|
| bigger blocks, same chain | fewer people can run a node | Bitcoin Cash 2017; Ethereum a little |
| a separate chain with its own, fewer validators | you trust *those* validators | many other chains (sidechains) |
| a **second layer** that reports to Ethereum | new parts to trust | the chains measured in this lecture |

## Part 2 · Layer 2

- **Layer 2:** a chain that handles transactions off Ethereum (layer 1) and relies on it.
- **Rollup:** runs transactions outside and posts the data to Ethereum in **batches**.
- **Sequencer:** the one computer that orders and runs the layer 2's transactions.
- What stays on Ethereum: **the money** (in a contract), **the data** (anyone can re-check), **the last word in a dispute**.

**Two kinds of rollup (p. 7)**

| | Optimistic rollup | ZK rollup |
|---|---|---|
| idea | innocent until proven guilty; **fraud proof** during a **challenge period** | every batch carries a **validity proof** |
| what Ethereum does | waits for an objection | checks a proof in one transaction |
| withdrawing to Ethereum | OP Mainnet **604,800 s = 7 days**; Base set **86,400 s = 1 day** | as soon as the proof is accepted: hours |
| hard part | somebody must watch every day | making the proof is heavy maths |
| examples | Arbitrum One, OP Mainnet (and Base) | ZKsync Era, Linea, Scroll |

**Zero-knowledge proof (p. 8–13):** convinces someone that a statement is true without showing why. Short and quick
to check. Second use: privacy ("I am over 18" without the birthday). For a rollup: "these 5,000 transactions were
executed correctly", checked by one contract.
*Cave example (Quisquater 1989):* a prover who doesn't know the password matches the verifier's random choice of path
with probability ½ per round. **P(fooling V in n rounds) = (1/2)ⁿ.** For n = 30: 9.31 × 10⁻¹⁰ ≈ 0.0000001%.

**Blob (p. 14):** a block of data of exactly **131,072 bytes** (128 KiB) attached to a transaction. Contracts can't read it,
it has its own fee separate from gas, and nodes keep it about **18 days** and then delete it. Introduced by Dencun.

- One real batch: Base's tx 0x14f0…6790 carried **6 blobs = 786,432 bytes** and paid 0.0000933 ETH = **0.15 dollars**.
- Max blobs per block: **6** at the start → **9** since Pectra → **15** since 9 Dec 2025 → **21** since 7 Jan 2026.
- Blob price at block 26,551,422: **98,827,831 wei per byte**; ordinary gas cost 2.18 gwei at the same block.
- Who filled blobs in 30 blocks (6 min): Base 107 · Arbitrum One 18 · OP Mainnet 10 · 26 others 175.
- **How long nodes keep a blob:** 4,096 epochs × 6.4 min = **18.2 days**. An epoch = 32 slots × 12 s = 384 s = 6.4 min.

## Part 3 · The chains, measured

| Chain | What it is | Chain ID | First block | Block every | Money inside |
|---|---|---|---|---|---|
| Ethereum | layer 1 | 1 | 30 Jul 2015 | 12 s | $35.0 B |
| Arbitrum One | optimistic rollup | 42,161 | 28 May 2021 | 0.26 s | $1.1 B |
| Base | rollup on OP Mainnet's program | 8,453 | 15 Jun 2023 | 0.20 s | $4.3 B |
| OP Mainnet | optimistic rollup | 10 | 11 Nov 2021 | 2.0 s | $383 M |
| ZKsync Era | ZK rollup | 324 | 14 Feb 2023 | 2.4 s | $10 M |
| Linea | ZK rollup | 59,144 | 6 Jul 2023 | 7.0 s | $16 M |
| Scroll | ZK rollup | 534,352 | 10 Oct 2023 | 2.0 s | $5 M |
| Polygon | its own validators (sidechain) | 137 | 30 May 2020 | 1.5 s | $561 M |

A wallet reaches each chain by its **chain ID**, the same number that protects against replay attacks. Same addresses,
MetaMask, Solidity and Remix everywhere.

**Base close-up (p. 16):** built by **Coinbase** on **OP Stack** (the open program of OP Mainnet). Batches go to an Ethereum
address ending in its chain ID (0xff00…008453), all from one sender 0x5050…76c9 (the sequencer). Block every **0.20 s**
(Ethereum 12), **140 TPS** over 50 blocks (Ethereum 29 in the same hour), plain transfer **$0.00024** (Ethereum $0.099),
27 batch transactions carrying 107 blobs in 6 minutes, **1,023,736 ETH** locked on Ethereum, $4.3 B in its dApps.

**TPS measured over 50 blocks (p. 17):** Base 140 · Polygon 53 · OP Mainnet 37 · Arbitrum One 33 · **Ethereum 29** ·
ZKsync Era 0.58 · Scroll 0.58 · Linea 0.25. Fast blocks ≠ many users: Arbitrum makes a block every 0.26 s but carries
only 33 TPS; the ZK rollups are nearly empty.

**What a plain transfer really paid (p. 18):** median of 8 transfers per chain.

| Chain | Fee paid | Dollars | Cheaper than Ethereum | Share that went to Ethereum |
|---|---|---|---|---|
| Ethereum | 0.0000628 ETH | 0.099 | — | — |
| Arbitrum One | 0.000000706 ETH | 0.0011 | 89× | not shown |
| Base | 0.000000152 ETH | 0.00024 | 410× | 9.8% |
| OP Mainnet | 0.0000000391 ETH | 0.000062 | 1,600× | 53% |
| ZKsync Era | 0.00000442 ETH | 0.0070 | 14× | not shown |
| Linea | 0.00000164 ETH | 0.0026 | 38× | not shown |
| Scroll | 0.00000508 ETH | 0.0080 | 12× | 100% |
| Polygon | 0.00735 POL | 0.00050 | 200× | — |

**Two bills in one:** on a layer 2 you pay the **sequencer** for running the transaction, plus **a share of the blob** that
carries it to Ethereum (the "L1 fee"). "Cheaper than Ethereum" = Ethereum fee ÷ chain fee
(0.0000628 ÷ 0.000000152 = 413 ≈ 410).

**Your team's dApp on four chains (p. 19):** **dollars = gas × gas price (gwei) × 10⁻⁹ × ETH price**, with ETH = **1,577.52 dollars**
(the figure HW4 gives) and gas prices measured that week:

| Action | Gas | Ethereum (2.99 gwei) | Arbitrum (0.0301) | Base (0.00650) | OP Mainnet (0.00100) |
|---|---|---|---|---|---|
| one vote in ClassVote | 66,448 | 0.31 | 0.0032 | 0.00068 | 0.00011 |
| one gift to ClassFund | 68,135 | 0.32 | 0.0032 | 0.00070 | 0.00011 |
| one ticket from ClassTicket | 94,899 | 0.45 | 0.0045 | 0.00097 | 0.00015 |
| deploying ClassTicket | 1,944,418 | 9.2 | 0.092 | 0.020 | 0.0031 |

Worked: 66,448 × 2.99 = 198,679.52 gwei = 0.00019867952 ETH × 1,577.52 = **0.3134 dollars**.
Check: 0.0000628 ETH ÷ 21,000 gas = 2.99 gwei, the same Ethereum price. This method **leaves out the L1 (blob) fee** of a layer 2.

## Part 4 · The catch

**Bridge (p. 20):** a pair of contracts, one on each chain. Going over: **lock** on Ethereum, receive the same amount on the
other chain. Coming back: **burn** there, **unlock** here. Nothing travels; two books are kept in step. Every ETH on a
layer 2 is a promise that one real ETH is locked on Ethereum. Locked on 3–4 Dec 2026: Arbitrum One **766,615 ETH**, Base
**1,023,736 ETH**, OP Mainnet **177,597 ETH**.

**War story, Ronin bridge (Axie Infinity), 23 March 2022 (p. 21):** thieves took over the validators ("guards") of the bridge;
**173,600 ETH and 25.5 million USDC**, two transactions, about **620 million dollars**. Noticed **six days later**. FBI named the
**Lazarus Group**. The company paid players back in full. Lesson: a bridge is only as safe as its guards.

**Who is in charge of a layer 2? Ask four things (p. 22), answered for OP Mainnet:**

| Question | OP Mainnet | What it means |
|---|---|---|
| who orders the transactions? | one sequencer (one address 0x6887…2985) | it can delay or reorder you |
| who can replace the contracts? | 0x5a0A…3d2A, a **2-of-2 multisig** | a proxy with an admin (security lecture) |
| how long to take money out? | **604,800 s = 7 days** | the challenge period |
| where is the data? | in blobs on Ethereum, ~18 days | after that someone else must keep a copy |

**Polygon is a sidechain, not a rollup (p. 23):** its own validators and coin (**POL**). It writes checkpoints to Ethereum, but its
safety comes from its own validators. Chain ID 137, first block 30 May 2020, block 1.5 s, 53 TPS, transfer 0.00735 POL = $0.00050.
Polymarket runs there. "Layer 2" is also a marketing word.

**Bitcoin's Lightning Network (p. 24):** **payment channel**. One transaction opens it (locks coins both must sign to move),
any number of signed off-chain notes pay back and forth, and one transaction closes it at the last note's split.
Proposed Feb 2015 by J. Poon and T. Dryja; 16,237 nodes · 32,676 channels · 3,794 BTC locked (mempool.space, 30 Aug 2026).

## Part 5 · What is changing now

**Smart account (p. 25):** an account whose behaviour is a program.

| Plain account (this course) | Smart account |
|---|---|
| approve, then swap: **two** transactions, two fees | both in **one** transaction, all or nothing |
| you must hold ETH first | someone else (a dApp) may pay your gas |
| one key signs everything | daily limit; second key for large amounts |
| key lost = money lost | chosen people help set a new key |
| twelve words on paper | the phone's fingerprint reader can be the key |

**EIP-7702 (p. 26):** since Pectra (7 May 2025) an ordinary account can sign "run that program for me". It keeps its address and
key; its code becomes a **23-byte pointer**: `0xef0100` + the program's 20-byte address. 71 such transactions in 30 blocks.
**Danger:** the signature hands your whole account to that program, so a thief's site will ask for exactly this.

**Upgrades read from blocks (p. 27):**

| Upgrade | First block | Date | Gas limit then | For scaling |
|---|---|---|---|---|
| Dencun | 19,426,587 | 13 Mar 2024 | 30M | blobs arrive, up to 6 per block |
| Pectra | 22,431,084 | 7 May 2025 | 36M | up to 9 blobs; EIP-7702 |
| Fusaka | 23,935,694 | 3 Dec 2025 | 60M | nodes hold part of each blob; 15 blobs from 9 Dec 2025, 21 from 7 Jan 2026 |
| today | 26,551,422 | 3 Dec 2026 | 60M | 10.9 blobs in an average block |
| Glamsterdam | — | not set | — | header fields on Sepolia only |

Three upgrades in 21 months.

**Before you choose a chain: six questions (p. 28)**

| Question | Ethereum | Rollup (OP Mainnet) | Sidechain (Polygon) |
|---|---|---|---|
| transfer cost | $0.099 | $0.000062 | $0.00050 |
| time to a block | 12 s | 2.0 s | 1.5 s |
| who orders | the block builder, different each slot | one sequencer | its own validators |
| who changes the rules | nobody alone: every node upgrades | a 2-of-2 multisig | its validators and developers |
| getting money out | already there | bridge, 7 days | bridge, guarded by its validators |
| same contract? | yes | yes | yes |

**Five answers (p. 29):** (1) why one chain isn't enough: the world doesn't fit in one block · (2) layer 2: a rollup, work outside,
data on Ethereum · (3) which exist: same contract, a fraction of the fee · (4) the catch: who orders, who upgrades, how you leave ·
(5) what's changing: accounts that run code, more blobs each year.

---

## Quiz drill: the calculations this lecture sets up

Work these before Quiz 3. The quiz uses new numbers, so learn the method, not the answers.

1. **Transactions per block / per second.** Block 60,000,000 gas, 12 s.
   - A transaction uses 31,500 gas → 60,000,000 ÷ 31,500 = **1904.762** per block → ÷ 12 = **158.730** TPS.
   - With the old 30M limit: halve it. With 36M: ×0.6.
2. **Required TPS.** P people × k payments/day ÷ 86,400. E.g. 400,000,000 × 1 ÷ 86,400 = **4629.630**.
   How many Ethereums would that take? required TPS ÷ chain TPS.
3. **Dollar cost of an action.** gas × gwei ÷ 1,000,000,000 × ETH price.
   e.g. 100,000 gas at 2.99 gwei, ETH 1,577.52 → 299,000 gwei = 0.000299 ETH = **0.472** dollars.
   On OP Mainnet (0.001 gwei): 100 gwei = 0.0000001 ETH = **0.000158** dollars. Ratio = 2.99 ÷ 0.001 = **2990×**.
4. **Fee → gas price.** fee in ETH ÷ gas used = price per gas (×10⁹ for gwei). 0.0000628 ÷ 21,000 = 2.99 gwei.
5. **"How many times cheaper"** = fee on chain A ÷ fee on chain B.
6. **Blobs.** bytes = blobs × 131,072. Blob cost in ETH = bytes × wei/byte ÷ 10¹⁸
   (one blob at 98,827,831 wei/byte = 12,953,561,464,832 wei ≈ 0.00001295 ETH).
   Cost per user transaction = batch cost ÷ transactions in the batch.
7. **Retention.** epoch = 32 × 12 s = 384 s = 6.4 min. 4,096 epochs × 384 s = 1,572,864 s = **18.204 days**.
8. **Challenge period.** seconds ÷ 86,400 = days (604,800 → 7; 86,400 → 1).
9. **ZK cave.** P(cheat survives n rounds) = 0.5ⁿ. n = 10 → 0.000977 (0.0977%); n = 20 → 0.000000954.
10. **Layer 2 fee split.** L2 total = execution (sequencer) fee + L1 fee. Share to Ethereum = L1 fee ÷ total
    (OP Mainnet 53%, Base 9.8%).
11. **Bridge balances.** a layer 2's ETH supply should equal the ETH locked in its bridge; a hack drains the lock.
