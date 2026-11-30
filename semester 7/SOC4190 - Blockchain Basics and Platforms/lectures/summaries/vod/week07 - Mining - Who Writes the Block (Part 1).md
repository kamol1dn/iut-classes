# Mining: Who Writes the Block (Part 1)

**Blockchain · Week 7 · 54:53 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%201).txt) · Subtitles: [srt](../../vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%201).srt)
Slides: [pdf](../../slides/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(slides).pdf) · Part 2: [md](week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%202).md) · Source files: [`resources/week07 - Mining source/`](../../../resources/week07%20-%20Mining%20source/README.md)

**Who writes the next page**: mining as a lottery where every ticket costs real work, the five-step mining loop,
**proof of work** (hard to find, easy to check), why rewriting history means redoing every later block, the
**target** and how the **bits** pack it, why a 4-byte nonce runs out, **difficulty** and **hashrate**.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part.
- **Homework preview** [12:51, 29:51, 47:18]: you'll mine **by hand** on andersbrownworth.com/blockchain/block. Start at
  nonce 1 and count up until the hash has **two leading zeros**. "Some students will be lucky", others will need many tries.
  **No two leading zeros = zero points**, because he checks it with one look. He says "take your student ID" as the data, but the
  posted handout uses **Block = 1, Data = your surname in capitals**. Go by the handout: [Homework 2](../../../homework/hw2/README.md) (due 9 Nov, 23:55 eClass clock).
- **"You must know this before starting"** [01:40]: the header's six fields, the block hash, SHA-256 and its five promises,
  the Merkle root, the transaction fee, the mempool, double spending and little-endian.
- **"After this course you have to understand proof of work"** [26:40]. It's the biggest difference between Bitcoin and
  Ethereum (proof of stake), and every coin uses one or the other.
- **Pace** [20:12]: "In a normal class I would teach this in two or three lectures." The videos are short because nobody
  asks questions, so ask in the eClass channel / Q&A section, and keep watching to the end before deciding it's unclear [29:20].
- **Feedback request** [54:15]: he wants feedback on the pace from the ~250 students ("just saying 'it's fine' is enough"). He may
  hold an **online meeting** if he finds a platform for that many. He also wonders aloud whether quiz answers come from AI.
- **Promised**: the demo files (shared as [`resources/week07 - Mining source/`](../../../resources/week07%20-%20Mining%20source/README.md)) [42:59], and the next video plus the homework [53:41].
- Numbers he gets wrong or rounds:
  - ⚠️ **"4 million fresh nonces"** [46:13, 47:18]: it's 2³² ≈ **4.29 billion**. He says "billion" elsewhere.
  - ⚠️ **Difficulty "5.7 × 10¹³"** [49:25]: the slide's difficulty is **132,757,073,449,488 ≈ 1.3 × 10¹⁴**. 5.7 × 10²³ is the number of *tries*.
  - ⚠️ **"Someone tried 3 billion times"** [43:30]: the winning nonce is 3,682,494,035, but that's a *value*, not a count. The real search
    was ~5.7 × 10²³ hashes spread over many Merkle-root changes and many machines.
  - ⚠️ **"Not deterministic at all"** [44:05]: SHA-256 *is* deterministic (same input, same hash). He means **unpredictable**: there's no pattern to follow.
  - ⚠️ **"Hundreds of millions of transactions in the mempool"** [19:08]: a big exaggeration. The mempool usually holds tens of thousands to a few hundred thousand.
  - ⚠️ **"Every block in the mempool contains the difficulty target"** [40:56]: he means every block **header** (the bits field). The mempool holds transactions, not blocks.
  - Laptop **"about 1 million H/s → 12 billion years"**, network **"nine minutes"**. The slide has 1,530,978 H/s → 11.8 billion years, and the exact network time is 570 s = **9.5 min**.
  - **"An ASIC costs $539 on Amazon"** is his own check and isn't on the slides (they show an Antminer S19 Pro: 104 TH/s, 3,400 W).
  - "Difficulty is almost related to the Bitcoin price, but not always" [48:21]: he hedges it himself. Difficulty follows **hashrate**.

## 1. Where we are [00:01]

Recap of the header: version, previous block hash (32 B), Merkle root (32 B), timestamp, and the two fields he kept
postponing, **bits** and **nonce**. Then the body: **tx #0** ("a strange one", the coinbase, Part 2), tx #1 … tx #451 (week 6's payment).
Questions for today: **who writes the next block, what the nonce is, what the bits say, what the miner gets, and the dangers.**

## 2. Who gets to write the next page? [03:16]

- The notebook story: 300 students, thousands of copies, but **only one person writes the next page**, choosing which payments go in and in what order.
  If the wrong person writes it, they can **write their own payment twice**.
- Rejected options: **the teacher decides** (an intermediary again), **taking turns** (who is the real next student?), **voting**
  ("one person online can pretend to be a thousand people").
- **Bitcoin's answer: a lottery.** Anyone may try, even on a phone, but **every ticket costs real computer work** (energy, CPU).

## 3. The role of a miner [07:00]

Not a passive participant: **validating accountant** (checks every transaction), **security guard** (makes changing history
expensive), **currency issuer / mint** (creates the new coins) and **governance body**. They're economically driven: their pursuit of
profit is what secures the network, and without miners the network stops. They give **decentralization, security, consensus**.
⚠️ "Governance body" is debatable: every full node enforces the rules, and a miner who breaks them gets its blocks rejected.

## 4. Demo: the hash and the nonce [10:14]

On andersbrownworth.com: even empty data has a hash. Hashes of "1", "2", "3" are unrelated, and you compare them as numbers.
A block has a **block number, a nonce and data**. The nonce is "just a number with no meaning" that lets you find a hash that's small enough.

- **Mine** finds a nonce giving **4 leading zeros** in a moment. He counts by hand 1, 2, 3, … 24 (at 114 he saw one zero) to show how miners
  "go crazy every single day".
- Bitcoin doesn't ask for 4 zeros: it asks for about **20 leading hex zeros** [17:35].
- **There's no shortcut**: no pattern gives the answer, and you can start counting anywhere (even at 1 million and go down).

## 5. The mining loop [18:37]

Every miner in the world runs this loop at the same time, each on its own candidate block:

1. **Collect** payments from the **mempool**. A low fee means a lower chance of being picked.
2. **Build**: tx #0 pays me, compute the Merkle root, fill in the header. This is cheap.
3. **Try a nonce**: SHA-256 **twice** over the 80-byte header. This is the expensive part.
4. **Small enough?** The system (like the teacher's "two zeros") says how small. If not, change the nonce and go back to 3.
5. **Send it**: the first to succeed broadcasts the block and gets paid, and every node **verifies** it.

"Mining is the loop; proof of work is the small hash it leaves behind."

## 6. Proof of work: hard to find, easy to check [23:30]

- **Proof of work** = a block hash small enough to show that a great many tries were made. It looks like wasting energy, but
  **nobody can fake it**: the only way to the hash is to spend the energy.
- The **luggage-lock** analogy [25:37]: forgot the code? Try 000, 001, 002 … up to 999. Finding is hard. Checking is one try.

| | The miner | Every other node |
|---|---|---|
| Job | find a nonce that makes the hash small enough | check that it does |
| Work | about **5.7 × 10²³** hashes (block 968,391) | **one** hash |
| If someone cheats | the block with a big hash is thrown away | caught at once |

- "If we found it we'd be rich in this course: three bitcoins for this work." You won't try every value, since the answer can sit anywhere in the range.
- Terms: the **proof-of-work algorithm** is the whole procedure. The **proof** itself is the nonce you found.
- Preview [27:12]: **proof of stake** (Ethereum) replaces computing power with **how much money you're willing to put at stake**.

## 7. Why this protects the past: the blockchain demo [30:25]

The multi-block demo: each block holds the previous block's hash. Red = hash doesn't meet the rule (4 leading zeros there).
He mines a new block from two mempool payments ("it's struggling … found it").

- Change an old payment (50 → 51 coins): **that block's hash changes**, the next block's stored previous-hash no longer matches, and **the chain breaks**.
- To be believed, the attacker must **re-mine that block and every block after it**, **faster than everyone else** (who keep adding blocks), and then
  get that version onto everyone's ledger. "Almost impossible, not impossible."

## 8. The target [36:44]

The **target** is a 256-bit number, set by the rules of the moment. A block is valid only if its hash, read as a number, is **below** it.

```
hash   000000000000000000006a6ecfff40e7f73228dd2302732b917e38769c398da3   (20 leading zeros)
target 000000000000000000021ec50000000000000000000000000000000000000000   (19 leading zeros, then 2)
```

Read left to right like two prices: the first 19 digits are equal, then the hash has **0** where the target has **2**, so the hash is smaller ✓.

## 9. Bits: the target packed into 4 bytes [38:49]

The target has 64 hex digits, but the header has room for only 4 bytes, so it's written in short form:

```
header bytes   c5 1e 02 17          (little-endian)
backwards      0x17021ec5
exponent       0x17 = 23            → the target is 23 bytes long
coefficient    02 1e c5             → its first digits
target         021ec5 + 40 hex zeros, padded to 64 hex digits
               = coefficient × 256^(exponent − 3)
```

**Lower target = fewer good hashes = harder work.** Two zeros (the homework) is easy, four is harder, and Bitcoin's ~20 is very hard.

## 10. Demo: `blockhash.py` [41:28]

```
python blockhash.py header_968391.hex              → 000000000000000000006a6e…   (instant)
python blockhash.py header_968391_nonce_plus1.hex  → 483cd7a0…                   (no leading zeros)
```

It's instant because the winning nonce is **already in the header**: verifying is one hash. Nonce **3,682,494,035** gives 20 zeros (below the target).
**Nonce + 1** and not a single zero is left. "The nonce is the winning ticket." Files: [`resources/week07 - Mining source/`](../../../resources/week07%20-%20Mining%20source/README.md).

## 11. Four billion tries are not enough [44:36]

| | |
|---|---|
| possible nonces | 2³² = **4,294,967,296** ≈ 4.29 × 10⁹ |
| tries needed (block 968,391) | ≈ **5.7 × 10²³** |
| the nonce runs out | ≈ **1.3 × 10¹⁴ times** |

When all 2³² nonces fail, the miner changes a few **free bytes in its own tx #0**. That changes the **Merkle root**, so the header is new
and a fresh set of nonces is ready. His homework analogy: if you can't find it, change the block number and you get a new set of chances.
(For the homework, block 1 will be enough.)

## 12. Difficulty [48:55]

**Difficulty** = how many times harder today's target is than the first one in 2009 = **first target ÷ today's target**. Satoshi
"was very lucky": the first target was easy.

```
first target   00000000ffff0000…           (bits 0x1d00ffff)
block 968,391  000000000000000000021e…     (bits 0x17021ec5)
difficulty = 132,757,073,449,488 ≈ 1.3 × 10¹⁴      (expected tries = difficulty × 2³² ≈ 5.7 × 10²³)
```

## 13. Hashrate [49:57]

**Hashrate** = hashes per second, of one machine or of the whole network. **time = tries ÷ hashrate.**

| | rate | time for 5.7 × 10²³ tries |
|---|---|---|
| a laptop CPU | ≈ 1.5 × 10⁶ H/s | ≈ **12 billion years** (universe ≈ 13.8 billion) |
| the network | ≈ 1.0 × 10²¹ H/s | ≈ **9.5 minutes** |

Early miners used CPUs. Today mining runs on **ASICs**, machines built only to compute SHA-256, in big farms. "It's not rocket science, it's just
some mathematics": you should now be able to explain mining to anyone.

---

**Next (Part 2): the pay and the dangers.** Coinbase, subsidy and halving, 21 million, difficulty adjustment, pools, orphans, the 51 % attack.
