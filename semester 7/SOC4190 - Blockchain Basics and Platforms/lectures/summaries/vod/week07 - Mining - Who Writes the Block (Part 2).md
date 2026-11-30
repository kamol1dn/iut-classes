# Mining: Who Writes the Block (Part 2)

**Blockchain · Week 7 · 52:19 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%202).txt) · Subtitles: [srt](../../vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%202).srt)
Slides: [pdf](../../slides/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(slides).pdf) · Part 1: [md](week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%201).md) · Games: [`resources/week07 - games/`](../../../resources/week07%20-%20games/)

**The pay and the dangers**: the coinbase transaction, **subsidy vs block reward**, reading the height in the coinbase,
**halving** and the **21 million** cap, the genesis coins nobody can spend, **difficulty adjustment**, mining pools, **orphan
blocks**, **confirmations**, the **51 % attack** and why services wait for six blocks.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part.
- **The HTML games on eClass** [04:13]: "I strongly suggest you try them, **before doing the homework you really need this**." He
  won't check your results, "but you need to know this". He didn't have them last year and built them with AI ("I burned a lot of tokens").
  Local copies: [Lock & Key](../../../resources/week07%20-%20games/game1-lock-and-key.html) (Script on the stack) ·
  [Byte Detective](../../../resources/week07%20-%20games/game2-byte-detective.html) (reading amounts in little-endian) ·
  [Shapeshifter](../../../resources/week07%20-%20games/game3-shapeshifter.html) (malleability, Mt. Gox, SegWit) ·
  [Block Packer](../../../resources/week07%20-%20games/game4-block-packer.html) (weight, vbytes, fee rate).
- **"You have to know this"** [22:01]: **HODL**, slang for holding your coins through crashes instead of panic selling or day trading. "We will be using this term a lot in this course."
- **Homework this week** [52:02]: "wait for the homework text". That's [Homework 2](../../../homework/hw2/README.md) (posted 25 Oct, due 9 Nov 23:55). Its Part 3 is this lecture (mining by hand, coinbase sums, confirmations).
- **Study advice** [25:53]: watch the video a couple of times. The **book in the syllabus** has the details.
- **Asides**: the exchange called Coinbase has nothing to do with the coinbase transaction (he used to trade on Coinbase Pro). **Asterium**, the licensed Uzbek exchange, "now offers gold" and is coming in the next lectures (week 8). His Bitcoin price ballpark is ~$80,000.
- Numbers that don't match the slides:
  - ⚠️ The **explorer coinbase he opens shows 3.17 BTC** (≈ 900 million so'm) [05:57]. That's a different block (the slide's Foundry screenshot). Block 968,391 paid **3.18883485 BTC**.
  - ⚠️ **"They got 300,000 satoshis"** [07:34]: it's **318,883,485 sat** (≈ 319 million).
  - ⚠️ **"Four bitcoins rather than 3.8"** [13:24]: the reward is 3.18…, and asking for more than that gets the block rejected.
  - ⚠️ **"For the Genesis block [the height] is one"** [15:32]: the genesis block is **block 0**, and its coinbase holds no height at all
    (the height rule only came in 2012). That spot held Satoshi's newspaper headline instead.
  - ⚠️ **"Halving every year"** [20:56]: it's every 210,000 blocks, about **every four years**. Also "in 2020 it becomes six" means 6.25.
  - ⚠️ **"About 21 million satoshis"** [23:41]: **21 million BTC** (2,099,999,997,690,000 sat).
  - ⚠️ **"After 32 halvings"** [24:18]: the slide's **33** is right. 5,000,000,000 sat ÷ 2³² ≈ 1.16 rounds down to 1 sat, and ÷ 2³³ gives 0.
  - ⚠️ **"Every 2,000 blocks"** and **"average gap 600 s"** [30:07, 32:49]: it's **2,016** blocks, and the slide's gap is **579 s**.
  - ⚠️ **"Only 60 % is mined by the smaller groups"** [35:27]: it's the other way round. The **top three pools wrote 64 %**, and "all others" is 16 %.
  - ⚠️ **Pool payout "by your electricity bill"** [37:06]: pools pay by **shares** (easier-target hashes you submit), i.e. by work *proven*, not power used.
  - ⚠️ **Orphan race "four minutes later"** [40:20]: the slide has 03:33:06 → 03:47:02, about **14 minutes**.
  - ⚠️ **45 % → "one in 20"** [48:23]: 0.45⁶ ≈ 0.0083 = **1 in 120**.
  - ⚠️ **"When you have six blocks you can easily do the 51 % attack"** [48:56]: a slip. He means that after six confirmations an attack becomes very unlikely.
  - ⚠️ **"The longest chain"** [39:19, 45:14]: the rule is the chain with the **most work**, which he says correctly at [43:37].
  - "The nonce isn't an integer, it's a number in hexadecimal" [00:32]: it **is** an unsigned 32-bit integer, just *displayed* in hex.
  - His "if height > 200, do the halving" [19:54] is pseudo-code. The real rule is **subsidy = 50 BTC ÷ 2^⌊height / 210,000⌋**.

## 1. Recap [00:00]

The writer is the miner who first finds a nonce that makes the block hash small enough (**proof of work**). The nonce is a 4-byte counter,
the bits pack the target into 4 bytes, and **difficulty** says how much smaller the target is than the first one. Still open: **what the winner gets**, and the dangers.

## 2. SpiderPool and the coinbase transaction [01:02]

- **SpiderPool**, a large mining pool (miners who combine computing power and share the win), mined block 968,391. One computer alone can't find the hash any more.
- **Coinbase transaction** = the **first transaction (#0) of every block**, written by the miner. Its **input points to no earlier output** (`0000…0000`, no UTXO behind it),
  so its coins are **new**: that's the miner's incentive. Shown live on mempool.space: no input, an output to SpiderPool's address, a text note, and some zero-value outputs ("for debugging" in his words, notes other systems read).
- "Every block starts with the miner paying itself." The coinbase transaction has **nothing to do with the exchange Coinbase** [08:07].

## 3. Subsidy vs block reward [10:12]

- **Block subsidy** = the new coins a block may create, fixed by the rules: **3.125 BTC today**. It shrinks over time.
- **Block reward** = subsidy **+ every fee** in the block. So the miner has two incentives, the block itself and your fees.

```
subsidy                      312,500,000 sat
+ fees of 4,116 payments       6,383,485 sat      (week 6's 1,356 sat is in here)
= block reward               318,883,485 sat  = 3.18883485 BTC
```

**Every node checks this sum** [13:24]. If a miner writes itself 4 BTC instead, the nodes do the math (subsidy + fees), and the block is **rejected** by consensus.

## 4. Reading the coinbase [14:59]

The coinbase input has **no signature to carry**, so the miner uses that space:

| Bytes | Meaning |
|---|---|
| `03` | "3 bytes follow" |
| `c7 c6 0e` | backwards `0ec6c7` = **968,391**, the block height |
| readable text | `SpiderPool/1376/` |

Check: 0x0ec6c7 = 14 × 65,536 + 50,887 = 968,391. Satoshi put a newspaper headline in this spot of block 0, and miners still sign their blocks this way.

## 5. Halving [16:37]

Every **210,000 blocks** (about four years) the subsidy is **cut in half**. This has been fixed in the rules since 2009.

| From block | Date | Subsidy |
|---|---|---|
| 0 | 2009-01-03 | 50 BTC (Satoshi's genesis block, no fee) |
| 210,000 | 2012-11-28 | 25 |
| 420,000 | 2016-07-09 | 12.5 |
| 630,000 | 2020-05-11 | 6.25 |
| 840,000 | 2024-04-20 | **3.125** ← block 968,391 is here |
| 1,050,000 | 2028 (estimate) | 1.5625 |

- **Why it shrinks** [18:50]: Bitcoin went from about a cent to ~$80,000, so even 3.125 BTC is now worth far more than 50 BTC was in 2009. No intermediary decides this. It's a rule in the code.
- Measured: block 839,999 created 6.25 BTC, and block 840,000, four minutes later, only 3.125 ("the poor guy").
- The **next halving is at block 1,050,000**, about 78,000 blocks away. Halving day moves the market, which is where **HODL** comes in.

## 6. Why 21 million [23:11]

```
210,000 × (50 + 25 + 12.5 + …) = 210,000 × 100 = 21,000,000 BTC   (almost)
rounded down to whole satoshis at each halving:  2,099,999,997,690,000 sat = 20,999,999.9769 BTC
```

- The subsidy is a **whole number of satoshis** (no fractions), so after **33 halvings** it hits zero and **only fees remain**.
- Satoshi's idea: by then the system is mature and **fees alone** keep the miners working.
- The money supply is decided "not by a bank, not by a vote, but by the rule every node checks in every coinbase".

## 7. The genesis coins [26:24]

Block 0's 50 BTC can **never be spent**: that coinbase was never added to the **UTXO set**. People still send small amounts as a **tribute**. He gives two stories:
(1) a real bug from the first days, or (2) deliberate, to show Satoshi "was not doing this for money" but to build an alternative to the banking system he was angry at.
Nobody knows which is true.

## 8. Difficulty adjustment [29:33]

What if miners leave because the pay drops? Every **2,016 blocks** (about two weeks) every node recomputes the target from how fast the last 2,016 blocks came.
**Too fast → target goes down (harder). Too slow → target goes up (easier).** It's like **limbo**: the bar moves to match the players. That's why Bitcoin averages
**~10 minutes per block** however many machines join, and the adjustment is done by software, not by a person.

| | |
|---|---|
| Last adjustment | 16 Oct 2026, difficulty **up** (+5.92 %), more miners joining |
| This period so far | ~7.9 % done |
| Next adjustment | about 30 Oct 2026, expected to rise again |

new difficulty ≈ old × (2,016 × 600 s) ÷ (actual time for 2,016 blocks).

## 9. Mining pools [34:22]

**Mining pool** = miners who search together and **share each reward by the work each one did**: a steady small income instead of a rare big win.
Last 7 days: Foundry USA 24 %, AntPool 22 %, F2Pool 18 %, ViaBTC 10 %, MARA 6 %, SpiderPool 5 %, others 16 %.

- **How to join** [35:58]: sign up with a pool, tell it about your hardware (and electricity cost), install its mining software, connect your **wallet**, and start.
- Example: you contribute 10 %, others 90 %. When the pool wins 3.125 BTC, you get your 10 % share automatically.
- **Whitepaper vs today**: 2008 says "proof-of-work is essentially one-CPU-one-vote". Last week **three pools wrote 64 %** of blocks, but each pool is many independent miners who can leave.

## 10. Orphan blocks [38:12]

Two miners on opposite sides of the earth can find **different valid blocks at the same height** at about the same time.

- Real case, **14 Oct 2026, height 971,345**: one block from F2Pool, one from another miner (valid, 19 zeros). Nodes split until **AntPool built 971,346 on F2Pool's**, and everyone followed.
- **Orphan block** = a valid block that **loses the race**. Its miner **gets nothing** despite all the energy, and its transactions **go back to the mempool** (payers lose nothing).
- Causes [40:50]: **network latency** (Alice in Tokyo vs Bob in Berlin: most nodes hear Bob first), **propagation delay**, and **many miners racing** on the same puzzle.
- "When two blocks tie, the next block decides; the loser is orphaned."

## 11. Confirmations [42:29]

A payment has **one confirmation** when it's in a block, and one more for every block on top. Each makes it harder to undo.
**Rule every node follows: when there's a choice, take the chain with the most work in it.**

```
newest block   971,871
our block    − 968,391
             +       1
confirmations = 3,481        (he says "almost 3,000")
```

## 12. The 51 % attack [44:10]

An attacker builds a **secret chain** from block 1 (2′, 3′, 4′ …). If it controls **more than half of all hashing**, it outpaces everyone, publishes the longer
chain, **replaces recent blocks** and undoes its own payments (**double spending**). It's very hard on Bitcoin (you'd have to buy or bribe a huge amount of hashing), but it has **happened on smaller chains**.

What it **still cannot** do:
- spend anybody else's coins (no signature)
- create coins beyond the rules (every node checks every coinbase)
- rewrite old history cheaply (every block on top must be redone)

"More than half of the work can rewrite recent blocks, never someone else's signature."

## 13. Why wait for six blocks? [47:53]

A miner with share *q* wins a block with chance *q*, so it wins **six in a row with chance q⁶**:

| q | 6 in a row: q⁶ |
|---|---|
| 10 % | 0.000001 (1 in 1,000,000) |
| 30 % | 0.00073 (1 in 1,372) |
| 45 % | 0.0083 (1 in 120) |

Six blocks ≈ **one hour**, so services wait for **six confirmations before treating a large payment as final**. A $10 coffee shop doesn't care, but a **$1 M house**
("there are houses like this in Tashkent now") should wait the hour. ⚠️ q⁶ is the slide's simplified model. An attacker only needs to *eventually* overtake, so the real
odds are higher (Nakamoto's formula gives ≈ 0.77 at 45 %). Use q⁶ for the quiz.

## 14. War story: Bitcoin Gold, May 2018 [50:31]

Bitcoin Gold is a separate, much smaller copy of Bitcoin with far fewer miners. Someone **rented enough machines to control more than half** of its mining, deposited coins at
exchanges, traded and withdrew, then **replaced the blocks holding the deposits**. Reported loss: **about $18 million**, borne by the exchanges that trusted too few
confirmations. Ordinary holders kept their coins. "Little work, little security."

---

**Next: wallets, forks and types of blockchain.** Where your key lives, multisig, soft vs hard forks, and proof of stake.
