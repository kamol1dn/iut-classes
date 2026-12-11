# Scaling: Ethereum Beyond One Chain (Part 1)

**Blockchain · Week 13 · 51:31 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%201).txt) · Subtitles: [srt](../../vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%201).srt)
Slides: [pdf](../../slides/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).pdf) · Slide summary: [md](../week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).md) · Part 2: [md](week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%202).md) · Homework 4: [README](../../../homework/hw4/README.md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 16, Part 1: the world doesn't fit in one block.** It covers CryptoKitties and the 60M-gas limit, the **TPS arithmetic**,
the **trilemma** and three ways to speed, **layer 2 / rollup / sequencer**, **optimistic vs ZK rollups**, the **zero-knowledge cave**,
**blobs**, the map of eight chains, the **Base** close-up, TPS and fees measured, and **your dApp priced on four chains**
(slides pp. 1–19). It stops at "where is the catch?", just before the **bridge** (p. 20).

---

## 🥚 Hidden messages and small print

- **No easter egg.** He opens with "a bit boring topic compared to the previous cases" [00:02] and goes straight in.
- **Two videos** [51:15]: "about the catch I will prepare it in the next video". **Part 2 starts at p. 20, the bridge**, then Ronin,
  the four "who is in charge" questions, Polygon, Lightning, smart accounts, EIP-7702 and the upgrades.
- **Quiz/homework hints** (Quiz 3, 4%, closes **Fri 12-11 23:59**; Quiz 4, 3%, comes later):
  - On the TPS table [07:20]: "you can see where we are going with this: **you will have to solve some exercise in the quiz or
    homework** later on." Expect gas ÷ gas-per-tx ÷ 12 with new numbers (§3).
  - On the cave [30:08]: "it's really interesting algorithm, **I will ask this algorithm definitely because it's my favourite**."
    Expect a ZK question; in a calculation quiz, that means **(1/2)ⁿ** (§8).
  - "Two bills in one" [48:37] is the title of Homework 4's Part B (§13).
- **The AI aside** [09:07–09:43, 19:47–20:44]: "according to the news", AI can now break "elliptic curve, RSA, all this stuff", which
  is why "Ethereum dropped a lot in the last days" and Bitcoin is "shaking". "According to NSA, this is going to hell very soon…
  I can **cancel my course next year**… let's hope for the best." ⚠️ Not checked here, and it's not course material. Take it as
  an aside, not a fact for the quiz.
- **Market check mid-lecture** [39:59]: "Where is my chart? Under pressure again… 100 million liquidations." (The week-12 liquidation
  idea, live.)
- **The pause button** [29:32]: "I'm really fast with the ideas, but you can pause… that's the brilliance of this course." In live
  lectures some of his ~300 students can't keep up and have no pause button.
- **His slides are measured by script**: the fee table comes from "a small Python script… I just ran it yesterday" [48:09].
- **Personal**: he has taught the algorithms and programming course for almost 10 years, and the cave is one of his favourite
  algorithms [27:41]. He teaches ZK in another course too (the name is unclear in the audio) [26:47]. He admits "I'm not
  familiar with these two" chains on his own table [39:06].
- ⚠️ **Misstatements and loose numbers** (checked against the slides and the slide summary):
  - **8 billion people, one payment a day** [09:51]: he says "the TPS would have been **25,000** per second". The slide and the arithmetic
    give 8,000,000,000 ÷ 86,400 = **92,592.6** (the slide truncates to 92,592).
  - **ClassVote votes** [08:23]: "you can fit in that case only **975** transactions per second". The slide's row is **902 per block**
    (60,000,000 ÷ 66,448 = 902.96) and **75 per second** (902 ÷ 12 = 75.2). He seems to have run the two columns together.
  - **ClassToken** [07:57]: "TPS of 95%" is **95 per second**, not a percentage. "Twice less can fit": 2,857 → 1,149 is about **2.5×** fewer.
  - **Gas-limit history** [03:03, 12:09]: the audio has "30 million… in March they increased into **66** million… then 60 million" and
    "Ethereum increased the gas limit to **16** million". The slide's history is **30M (Mar 2024) → 36M (May 2025) → 60M (Dec 2025)**.
  - **Blob price** [36:10]: "**98 billion** wei per byte". The slide says **98,827,831 wei** per byte, about **98.8 million** (0.0988 gwei).
  - **Retention** [37:11]: "an epoch is… **6 minutes**… **4,000** epochs… multiply by 6 minutes is 18 days". With his rounded numbers
    it's 24,000 min = **16.7 days**. Use the slide's: epoch = 32 × 12 s = **384 s = 6.4 min**, and **4,096** × 384 s = 1,572,864 s = **18.204 days**.
  - **"Nodes keep it for 18 days, depending on which chain you are working on"** [33:58]. It doesn't depend on the chain: it's an
    **Ethereum** rule (4,096 epochs), the same for every rollup that posts blobs there.
  - **Base's 1 million ETH** [45:53–46:09]: he calls it "a **security deposit**… if Base tries to cheat, Ethereum can take the money. You
    see the same **staking** issue." No: the 1,023,736 ETH is **users' ETH locked in Base's bridge** (p. 20: every ETH on a layer 2 is a
    promise that one real ETH is locked on Ethereum). It isn't Coinbase's stake, and nothing slashes it. **Homework 4's A.5 (1) needs the
    correct version**: lock on L1, burn the L2 copy to unlock, after the challenge period.
  - **Base's batches** [45:07–45:30]: "it requires **six minutes to write the batch**" and "**every transaction becomes a blob**… 27
    transactions are now carrying 107 of them". The 6 minutes is just the **sampling window** (30 blocks × 12 s). It's **27 batch
    transactions** from Base's sequencer carrying **107 blobs**, and each blob (131,072 bytes) packs **many** users' transactions.
  - **ZK rollups "not that fast… but still they hold a lot of money there"** [42:12–42:27]. On the slide's table, their blocks (ZKsync
    2.4 s, Scroll 2.0 s, Linea 7.0 s) are no slower than OP Mainnet's 2.0 s, and they hold **$5–16 million**, against Arbitrum's $1.1 B.
  - **ZK fees, "since they are zero-knowledge… that's why they are comparatively cheaper"** [49:27]. It's the reverse: the ZK rollups
    are the **least** cheap layer 2s on p. 18 (only **12–38×** cheaper than Ethereum, against 89–1,600× for the optimistic ones).
    ⚠️ Hedged, my reading: they're nearly empty (0.25–0.58 TPS), so the fixed cost of proofs and posting is shared by few users.
  - **"Ethereum holds $35 billion currently, market cap is 30 billion… so 55 billion"** [39:50–40:49]. The $35.0 B is the **money
    inside** Ethereum's dApps (the slide's last column), **not** ETH's market cap, which is far larger. The "55" is a slip.
  - **Arbitrum "every 26 milliseconds, or… 260 milliseconds, almost every second"** [41:11]. It's **0.26 s**, so about **4 blocks a second**.
  - **Polygon** [02:06]: he counts it among the chains "on top of" Ethereum. The deck's p. 23 (Part 2) says it's a **sidechain, not a rollup**.
  - **The slide's cashier** (p. 4): "scan and bag 5 items **per minute**, their TPS is 5". Per minute isn't per second. He reads it without the unit [06:21].

### For Quiz 3, Homework 4 and Term Project II: what this part gives you

- **The quiz method, in his words** [06:04]: **TPS = block size ÷ size of one transaction ÷ time between blocks.** He reads every row of
  the table aloud. Learn the formula, not the numbers (the quiz uses new ones).
- **"For your projects… instead of running it on top of the real Ethereum, you can run it on top of Base"** [44:39], then at the end:
  "just change one line in MetaMask, you change the network… the contract, Remix and your address stay the same… **the project itself stays
  on Sepolia**" [51:03–51:15]. ⚠️ **Term Project II is Sepolia only** (handout rule 4). Moving the same contract to a layer 2 is
  **Homework 4's** job (Storage on **OP Sepolia**, Base Sepolia as plan B).
- **"Same EVM, same Remix"** [16:05, 50:47]: "your ClassVote compiles once and then it can run on all… eight" chains [38:52]. That's HW4's
  A.1–A.3 idea: one address, two chains, the same contract.
- **The two bills** [48:37]: on a layer 2 you pay the **sequencer** for running your transaction **and** a **share of the blob** that carries it
  to Ethereum. "Some receipts only show the second part." HW4 Part B is built on this.

## 1. The cats that stopped Ethereum [00:00]

- **CryptoKitties, December 2017**: collecting cartoon cats as NFTs. At one point **a quarter of all Ethereum traffic was cats**, and "everybody
  else had to wait for their transaction to pay for the coffee".
- A block has a size: **60,000,000 gas every 12 seconds**. "8 billion people do not fit into the same block, and **no upgrade will make them fit**."
- So most transactions today **don't run on Ethereum**. They run on other chains (layer 2s, sidechains) that **report back** to Ethereum.
  Today: measure seven of them (how fast, how cheap, who runs them) and price **your course dApp** on them [02:06].

## 2. Where it came from: bigger blocks, and why not 600M [02:30]

- The first answer was always **bigger blocks**: Bitcoin Cash forked for it in 2017, and Ethereum raised its limit a little (30M → 36M → 60M).
- **Why not 600 million?** "Every node must run the transaction." A 10× block needs 10× the computer, so fewer people can afford a node, and
  "we should not have a **monopoly of very fast computers**". Fewer nodes means fewer checkers.
- Timeline he reads [04:09]: Arbitrum One's first block (May 2021), the **fee storm** (May 2022, one NFT sale filled the blocks), **Dencun**
  (13 Mar 2024, cheap space for the layer 2s' data), **Pectra** (more space; accounts can run code), **Fusaka** (60M and more space again).

## 3. How many fit? TPS by hand [05:58]

**TPS = (block gas limit ÷ gas per transaction) ÷ 12 s.** His analogy: a **Korzinka** cashier who scans and bags 5 items has a "TPS" of 5 [06:21].

| What goes in | Gas each | Fit in 60,000,000 | ÷ 12 s | What he says |
|---|---|---|---|---|
| plain ETH transfers | 21,000 | 2,857.14 → 2,857 | **238.1** | "of course 2,800… 238" ✓ |
| ClassToken transfers | 52,189 | 1,149.66 → 1,149 | **95.75** (slide 95) | "95%" (per second) |
| ClassVote votes | 66,448 | 902.96 → 902 | **75.2** (slide 75) | ⚠️ "975" |
| real Ethereum, 100 blocks to 26,551,422 | mixed | 32,196 in 1,188 s | **27.1** | "32,000… 27" ✓ |
| 8 billion people, 1 payment a day | | 8,000,000,000 ÷ 86,400 | **92,592.6** | ⚠️ "25,000" |

- **Why 1,188 s and not 1,200?** *(My check.)* 100 blocks have **99 gaps**: 99 × 12 = **1,188 s**. Watch for this in a quiz.
- **Why the program matters** [07:57]: a token transfer or a vote "runs your code on every node", so it uses more gas and fewer fit. A contract
  call costs 2.5–3× a plain transfer.
- **"A few hundred per second at the very best; the world needs tens of thousands."**

## 4. The trilemma and three ways to speed [10:15]

- **Trilemma**: secure (history can't be rewritten) · decentralised (anyone can run a node and check) · fast and cheap. **You can fully have only
  two.** Ethereum chose **secure + decentralised**, so "the block stays small enough for an ordinary computer to check, and the speed has to come
  from somewhere else".
- The three ways [11:36]:
  - **Bigger blocks** on the same chain: fewer node runners (Bitcoin Cash; Ethereum a little).
  - **A separate chain** with its own, fewer validators: you trust **those** validators, "and it will not be Ethereum anymore… slightly shady area,
    but people still use it" [12:34].
  - **A second layer** that does the work and **reports back to Ethereum**: new parts to trust, but "you will still have **Ethereum's trust**",
    so it's "much more trustworthy compared to separate chains". **This is the lecture.**

## 5. Layer 2, rollup, sequencer [14:00]

- **Layer 2** = a chain that handles transactions off Ethereum (layer 1) and relies on it. **Rollup** = runs them outside and posts the results to
  Ethereum in **batches** (one collection of data). **Sequencer** = "just sits there", the **one computer** that orders and runs them and hands
  the batches to Ethereum.
- **What stays on Ethereum**: the money (in a contract), the data (anyone can re-check), and the **last word in a dispute**.
- **Why it's cheaper** [16:18]: one computer runs each transaction, **not thousands of nodes**, and thousands of transactions are squeezed into
  a batch ("like archived in zip files"). Same **EVM**, same contracts, blocks every second or faster.
- **His analogy** [17:11]: the teachers mark the midterm papers ("I have a lot of them here") and post only the **signed list of grades** on
  eClass. The dean's office **trusts** the list and doesn't re-check every solution. Ethereum is the dean's office: **it keeps the result, not the work.**
- So why should Ethereum believe the report? **Two answers** [18:18].

## 6. Optimistic vs ZK rollup [18:28]

| | Optimistic | ZK (zero-knowledge) |
|---|---|---|
| his image | an **airport fast-track lane**: "**innocent until proven guilty**" [21:17] | the student hands in the test **with a magical mathematical proof**; the teacher grades it at once [23:14] |
| how | the batch is assumed honest; during the **challenge period** (OP Mainnet **7 days**) anyone can be a **watchdog** and submit a **fraud proof**; then the transaction is re-run on Ethereum, the bad batch is thrown out and the operator penalised [22:24] | each batch carries a **validity proof**; a contract on Ethereum checks it once, **no waiting** |
| cost | somebody must keep watching | making the proof is heavy maths, more overhead |
| examples | Arbitrum One, OP Mainnet | ZKsync, Linea, Scroll ("the most famous one today") |

The name: they **roll up** (bundle) thousands of transactions into one batch and post the summary, like the grade list [21:45].
**"Either wait for one objection, or bring the proof."** [24:21]

## 7. Zero-knowledge proof: convince without showing why [24:27]

- **Convince someone a statement is true without showing why.** The checker learns only *that* it's true: "you don't tell me how you computed
  it. Maybe you used AI, I don't know." The proof is short and quick to check, even when the work behind it was long.
- **Second use, privacy** [25:21]: "I am over 18" without showing the ID; proving you hold a password without showing it.
- **Sudoku** [25:41]: an ordinary proof shows all **81 squares**, and then the checker knows the solution too. A ZK proof is a short token
  you check in a moment, learning nothing about the solution.
- **For a rollup**: "5,000 transactions were executed correctly", checked by **one contract without running them again**.

## 8. The cave [26:54]

He tells it slowly and says it **will be asked** [30:08]. (The paper on the slide is Quisquater's 1989 one.)

1. A cave splits into **path A and path B**, joined at the far end by a **magic door** that opens only with the password.
2. **V** (verifier) waits outside. **P** (prover) goes in and picks a path at random; V doesn't see which.
3. V walks to the fork and **calls out a path at random**: "come out from A" (or B) [30:59].
4. With the password, P can always come out the called path (through the door if needed). **Without it, P can only come out the path he went
   in by**, so he matches V's call **50 : 50** [32:10].
5. **Repeat.** Being lucky every time is "almost impossible". V never sees the password, but is sure P has it: **zero knowledge**.

**P(a cheater survives n rounds) = (1/2)ⁿ** *(the formula from the slide; he says only "50 to 50… zero zero zero… one percent")*:

| n | (1/2)ⁿ | as a % |
|---|---|---|
| 1 | 0.5 | 50% |
| 5 | 0.03125 | 3.125% |
| 10 | 0.0009765625 | 0.0977% |
| 20 | 0.00000095367 | 0.0000954% |
| 30 | 9.31 × 10⁻¹⁰ | 0.0000000931% |

## 9. Blob: cheap space that Ethereum forgets [33:31]

- **Blob** = a block of data of exactly **131,072 bytes** ("131 kilobytes"; 128 KiB) attached to a transaction. **Contracts can't read it**, it has
  **its own fee, separate from gas**, and nodes delete it after about **18 days**. Introduced by **Dencun** (2024). "Don't ask me why" that size [33:50].
- **What he adds to p. 14** (the slide's answer cell for this row is covered by the yellow banner) [34:39]: in the **100 blocks** ending at
  26,551,422 about **1,000 blobs** were used, **97 of the 100 blocks** had at least one, and the **fullest had 21**, the current cap.
  *(My check: p. 27's average of 10.9 per block gives ~1,090.)*
- Cap per block: **6** at the start → 9 (Pectra) → 15 → **21**, "to allow more data and lower fees over time".
- **Price** [36:10]: 98,827,831 wei per byte (⚠️ he says "billion"), against **2.18 gwei** for ordinary gas in the same block.
  He says "we will see why" blobs have their own fee, but doesn't come back to it. ⚠️ *My addition, hedged:* without blobs, a rollup posts
  its batch as **calldata**, at 16 gas per non-zero byte (40 for data-heavy transactions since Pectra). 16 × 2.18 = **34.9 gwei per byte**,
  about **350×** the blob price of 0.0988 gwei. That gap is why rollups moved to blobs.
- **Who filled them, 30 blocks (6 min)** [36:32]: **Base 107**, Arbitrum One 18, OP Mainnet 10 (26 others 175). *(My check: 310 blobs in 30
  blocks = 10.3 per block, and Base alone is 35%.)*
- **Why 18 days** [36:57]: an epoch = **32 slots × 12 s = 384 s = 6.4 min**, and blobs are kept **4,096 epochs** = **18.2 days**
  (⚠️ his "6 minutes × 4,000" gives 16.7).
- **Contract storage is forever; a blob is temporary** [37:34]. "**Rollups rent cheap, temporary space on Ethereum.**"

## 10. The map: eight chains [38:00]

- One family: **layer 1 that everybody trusts**, many chains on top doing the daily work. A wallet reaches each by its **chain ID**, the same number
  that protects against **replay attacks**, because "the address will be the same everywhere" [38:22]. Same MetaMask, Solidity, Remix.
- Ethereum: chain ID **1**, first block **2015**, a block every **12 s**. "People really don't want to wait 12 seconds… or pay the fee."
- **Arbitrum One** [40:49]: optimistic rollup, chain ID **42,161**, from 2021, a block every **0.26 s**, **$1.1 B** inside.
- **Base**: ~**$4.3 B**, Coinbase's, built on OP Mainnet's open code. The **ZK rollups** are below them (⚠️ his speed and money remarks; see small print).

## 11. Close-up: Base, a chain run by an exchange [42:43]

- **Coinbase**, one of the "companies' exchanges" on week 12's DefiLlama map, runs it on the **OP Stack**, the open code of OP Mainnet:
  "anybody may copy it and start a chain".
- Chain ID **8,453**. Every batch goes to one Ethereum address ending in those digits, and **all come from one sender: "the sequencer's hand"**.
  "We trust only these accounts" [43:17].
- Started **June 2023**. A block every **0.2 s** (Ethereum 12, so **60×** as many blocks), **140 TPS** against Ethereum's ~29, and a plain transfer
  "**hundreds of times cheaper**" ($0.00024 vs $0.099 = **412×**).
- 27 batch transactions carried **107 blobs** in the 6-minute window, and **1,023,736 ETH** is locked on Ethereum for it
  (× $1,577.52 ≈ **$1.6 billion**: "billions of dollars in a contract") (⚠️ it's users' bridged ETH, not a deposit; see small print).
- **"The company can run a chain and Ethereum keeps its books."**

## 12. Measured: where the transactions are [46:27]

- TPS over 50 blocks: **Base 140 · Polygon 53 · OP Mainnet 37 · Arbitrum One 33 · Ethereum 29** (the ZK rollups under 1).
  *(Ethereum's 29 here is a different sample from p. 4's 27.1: 50 blocks in the same hour, against 100 blocks.)*
- **"Fast blocks are not the same as many users"** [47:18]: Arbitrum makes a block every 0.26 s but carries only 33 TPS.
- **The daily work has moved up**, to the second layer.

## 13. Measured: what a plain transfer really paid [47:57]

The median of **eight plain transfers** per chain, read from their receipts by his script.

| Chain | Cheaper than Ethereum | What he says | Share to Ethereum |
|---|---|---|---|
| Arbitrum One | 0.0000628 ÷ 0.000000706 = **89×** | "90 times" ✓ | not shown |
| Base | ÷ 0.000000152 = **413×** | "400 times" ✓ | **9.8%** ("10%") |
| OP Mainnet | ÷ 0.0000000391 = **1,606×** | "thousands of times" ✓ | 53% |
| ZK rollups | **12–38×** | ⚠️ "comparatively cheaper" | Scroll 100% |

- **Two bills in one** [48:37]: the **sequencer** (it runs your transaction and has to pay Ethereum itself) **plus your share of the blob** carrying it
  to Ethereum. Some receipts show only one part, because "the others are not public".
- "They spend **cents** on Ethereum, and **fractions of a cent** above it."

## 14. Your team's dApp, priced on four chains [49:47]

**Dollars = gas × gas price (gwei) × 10⁻⁹ × ETH price.** The gas comes from the Remix runs; the gas price is what each chain's transfers paid.

| Action | Gas | Ethereum | What he says | Arbitrum | Base |
|---|---|---|---|---|---|
| one ClassVote vote | 66,448 | × 2.99 gwei = 0.000198680 ETH × 1,577.52 = **$0.313** | "30 cents… three gwei" ✓ | $0.0032 | $0.00068 |
| deploy ClassTicket | 1,944,418 | 0.0058138 ETH × 1,577.52 = **$9.17** | "$9" ✓ | **$0.092** ("$0.09" ✓) | **$0.020** ("two cents" ✓) |

- **Why the ticket is expensive**: "you have to include the libraries" (the OpenZeppelin ERC-721 code comes along).
- **Moving is one line** [51:03]: the same contract on any of these layers, "same EVM, same Remix". In MetaMask you change the network; the contract,
  Remix and your address stay the same. **"The project itself stays on Sepolia."**
- (The slide summary's caveat holds: this method leaves out a layer 2's **L1 blob fee**.)

---

**Continued in [Part 2](week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%202).md)**: "**Where is the catch?**" (the **bridge**, lock/burn/unlock, the **Ronin** hack, the four
"who is in charge" questions for OP Mainnet, **Polygon** as a sidechain, Bitcoin's **Lightning**, smart accounts, **EIP-7702**, and the upgrades). Slides pp. 20–30.
