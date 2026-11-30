# Ethereum: Gas, Wei, Fees (Part 2)

**Blockchain · Week 9 · 1:16:18 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).txt) · Subtitles: [srt](../../vod/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).srt)
Slides: [pdf](../../slides/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(slides).pdf) · Slide notes: [md](../week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(slides).md) · Part 1: [md](week09%20-%20Ethereum%20Introduction%20(Part%201).md) · Remix demo: [md](week09%20-%20Remix%20DEMO.md)

**Reading every line of your own Etherscan page**: Ethereum keeps a **book of balances** (the state) instead of unspent notes,
each account is a **120-byte line** locked into one **state root**, the **nonce** counts your transactions, and you pay
**gas used × gas price**, where since 2021 the price is a **base fee (burnt)** set by the network plus a **tip** for the validator.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part. Asides:
  - A phone assistant wakes up mid-sentence [15:19]: "is it listening, Gemini? OK Google… I always turn it off."
  - **The Turin taxi** [42:09]: his first taxi in Italy, 500 m from the train station, **about €15**, and the meter kept counting at a red light. That's the gas meter.
  - A spam SMS arrives during recording [45:43], and he complains about it.
  - **US tipping** [70:18]: asked to tip for a $1.50–5 espresso. "According to our culture we don't have this tipping culture." Then: Ethereum has tips too.
  - "Random fun fact": **memecoins** [12:27], cryptocurrencies inspired by internet memes that "can balloon in value".
  - Zuckerberg "spent so many billions" on the metaverse, "now it's dropped" [76:08].
- **Homework 2 nudge** [00:18]: "I'm receiving a lot of money now in my account" (the 0.001 ETH payments), but not everyone has submitted.
  "Speed up, even a partial solution is OK." ([Homework 2](../../../homework/hw2/README.md) was due 9 Nov.) The homework said to ignore every
  other field on the Etherscan page. This video explains them.
- **"You must know them"** [04:06]: Bitcoin's unspent outputs vs Ethereum's book of balances.
- **"Recap the topic on the Merkle root, this is very, very important"** [17:20], because the state root is the same idea.
- **"Two accounts now you have to remember"** [22:14]: EOA and contract account. "Later on I will create another account, which will be a smart contract,
  and you will be interacting with it. This is something about your project" [22:20]. That's the guestbook contract in
  [Term Project I](../../../homework/term-project-1/README.md) Part C.
- **"Remember, guys, it's a standard: 21,000 gas"** [46:08] for a plain transfer.
- **"You have to know what the virtual byte is"** [47:28]. If not, review the week 6 slides.
- **Exercise** [50:07]: "now do the same [fee calculation] for your own two transactions". That's Term Project I **B.3** (handwritten).
- **"You can calculate it in your homeworks, you will do it"** [74:52]: the next base fee from gas used and target. It isn't in Term Project I's
  task list, so expect it in a quiz instead (the slide notes flag pp. 15, 21, 22 as **CALCULATE** boxes; bring a calculator).
- **"Pause the video and try to answer"** [60:07]: why not just keep raising the block gas limit?
- **What he says won't be asked**:
  - "After 2025 an EOA can also point at code (EIP-7702)… forget that for now. **I'm not going to ask you this**" [21:51].
  - The pre-2021 auction: "this is coming from the previous year… **next year I will remove this slide**. Try not to care about what was in the past" [65:52–67:00].
    Then: "But **this one is important**": base fee and tip [67:02].
  - "We're not becoming blockchain engineers in this course" [22:04].
- **Promised material**:
  - **Txn Savings**: "I don't even have time for this in this video, I will separate it into another video" [02:06]. It's never explained here. See the
    worked example in section 20 (from slide p. 20).
  - Burning: "I will explain this in the next part" [67:38].
  - "There will be a part three, hopefully, and there will be a demo. **I will do the demo before part three**" [23:56]. The demo is the
    [Remix DEMO](week09%20-%20Remix%20DEMO.md) video.
  - "Recently on Ethereum we have a very big update, **I have to prepare slides on this**" [66:21].
  - Validators, the London upgrade and the block-header fields (beneficiary, receipts root…) come "in the next videos" [12:20, 58:35, 59:06].
  - The infinite-loop demo in Remix shows a compiler error he says he'll explain later [40:28].
- **The video stops mid-sentence at 76:18**, in the middle of the May 2022 storm (slide p. 22). **Not covered on video**: p. 22's calculation
  (1.125⁶ ≈ 2, the price doubles in 72 s), **p. 23** (issuance vs burn: up to **3,032 ETH** new vs **34 ETH** burnt a day, 7 Nov 2026) and the
  **p. 24** half-time table. Learn them from the [slide notes](../week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(slides).md).
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **"Also, this is another transaction"** [09:19], about pressing `retrieve` in Remix. It's a **call**: no signature, no fee, no block
    (Remix deck p. 10, and his own demo video).
  - ⚠️ **"We still have miners, but they do something else in Ethereum"** [28:49]. Since the Merge (Sept 2022) they're **validators**, which he says himself at [58:35].
  - ⚠️ **"In Ethereum it doesn't depend on the network"** [37:39]. In general it does: the **base fee** rises when blocks are busy (his own
    section on EIP-1559). The slide's point is narrower: these two payments were 10 blocks apart, so traffic can't explain the 9.7×.
  - ⚠️ **"0.02 ETH"** [36:48] for payment 2. The slide says **0.002 ETH**.
  - ⚠️ **"Gas price can be $1, sometimes $100"** [46:30]. Gas price is quoted in **gwei per gas**. What changes in dollars is the fee.
  - ⚠️ **"So one million is the gwei"** [47:02], a second after saying it right: **1 gwei = 10⁹ wei** (one billion).
  - ⚠️ **"1.5 gwei × 21,000 = 31,000 gwei"** [48:27]. It's **31,500 gwei**.
  - ⚠️ **The faucet failure** [53:08–53:20]: he says it ran out of gas "because this faucet didn't have enough Ethereum to pay". The slide's
    reason: the faucet's **30,000 gas limit** was below the **204,600** needed to create a new account. The faucet's balance had nothing to do with it.
    Then "200,004 gas is actually used because I was able to pay from my account" [53:46]: it's **204,600**, used by the faucet's **second** send (limit 630,000).
  - ⚠️ **"183 gases for transferring 128 bytes for creating these eight bytes"** [55:40], garbled. The slide: **120 bytes × 1,530 gas = 183,600 gas**.
  - ⚠️ **"Eventually Ethereum will also charge this much"** [57:14]. Testnets do run upgrades before mainnet, but nothing guarantees this EIP reaches
    mainnet with the same numbers. The slide only says Sepolia charges it and mainnet doesn't yet.
  - ⚠️ **Validators "actually decide the price"** [58:41]. Here he means the **block gas limit**, which validators nudge by less than 1/1024 per block.
    The **base fee** is set by a formula.
  - ⚠️ **"Base fee is controlled by the validators. Validators decide the base fee"** [73:25]. Wrong, and so is the story around it ("608 million wei was
    expensive, so few people joined, so validators cut it to 564 million"). The protocol **computes** each base fee from the parent block's **gas used vs target**;
    nobody chooses it. The fall to 564 M happened **because** block 26,350,266 used 12.5 M gas, under the 30 M target. He half-corrects himself at [75:19]:
    "every block sets it from the block before… it automatically calculates it".
  - ⚠️ **"The target will be the half of the base fee"** [72:28]. Half of the **gas limit** (60 M → 30 M target).
  - ⚠️ **"If you pay the base fee you're guaranteed that your transaction will go to the block"** [67:53]. Not guaranteed. The base fee is the minimum to be
    **eligible**. A validator gets nothing from it (it's burnt), so with no tip and full blocks you can wait.
  - ⚠️ **"If you are paying this one and a half million…"** [69:02]. The gas price in that mainnet example was **1,608,496,482 wei ≈ 1.61 gwei**, of which the tip was **1 gwei**.
  - ⚠️ **"Some people proposed 21 gwei"** [63:41] in the last auction. The slide's lowest bid is **27.0 gwei** (middle 31.0, highest 58.2).
  - ⚠️ **"Increase the nonce or increase the state root"** [61:43], garbled. The trade-off is **bigger blocks** (more transactions) vs **cheaper nodes** (more people can validate).
  - ⚠️ **"Since it's Sepolia, it has this transaction ID"** [31:04]: he means **chain ID 11,155,111**.
  - The May 2022 land sale (my note, not on the slide): it was **Yuga Labs' "Otherside"** sale, not Meta. The Zuckerberg remark is a separate aside.

## 1. What every line of your page means [00:05]

You know 5 lines of your Homework 2 transaction page (status, block, from, to, value). By the end you can read the rest: **transaction fee, gas price,
gas limit & usage, gas fees, burnt & savings, nonce**. "Gas limit is very strange stuff." (Input Data and Logs belong to later lectures.)

## 2. Notes vs a book: the state [02:14]

**State** = the full list of accounts and what each one holds, right now. **Every node keeps a copy, and every block changes a few lines.**

| Bitcoin: notes in your pocket | Ethereum: one line in a book |
|---|---|
| keeps **UTXOs**. **No balance is written anywhere**; your wallet adds them up (e.g. 0.82 BTC). To pay, you spend whole notes and get change | keeps a **book of balances**: an address with its balance. A payment doesn't move notes: **one line goes down, one goes up, and the fee is paid** |

"Bitcoin asks: which notes are unspent? Ethereum asks: **what is written on your line?**"

## 3. Sneak peek: Ethereum is a program [06:38]

A preview of the demo (full version in the [Remix video](week09%20-%20Remix%20DEMO.md)): in **Remix** he compiles the `Storage` contract, deploys it,
calls `store(10)` (a transaction, in **block 2**, with a **transaction cost** and an **execution cost**), then reads it back.
"It's not only about sending money in Ethereum. You can now **run actual code on the Ethereum computer**", which isn't one machine: every node runs it.
Each function shows its estimated gas.

## 4. Why a book? Race conditions [09:49]

- A Bitcoin payment happens once. A **program** has to live somewhere: **same address, same money, same data, call after call**.
- With notes, two customers spending the program's one note at the same time is a **race condition** (as in an operating-systems course): one wins,
  the other fails and must redo everything.
- With a book: balance 40 → 41 → 42. Two people paying at once both succeed, because each only changes a number.
- Notes keep one advantage: payments that spend different notes can't clash, so they can be checked at the same moment. In a book the order matters.
- **"Notes suit payments. A book suits programs."** Ethereum wanted programs.

Ethereum's block is more complex than Bitcoin's [11:35]: it records transactions **and snapshots of the computer's state**, hence many header fields
(parent hash, beneficiary, difficulty, gas limit, nonce, **state root, transactions root, receipts root**), studied later. "Watching one video will not be
enough… I'm dedicating only two, three lectures for this" [12:56].

## 5. An account: one 120-byte line [13:35]

**Account** = one line of the state: an address with four things under it.

| Field | Size | Meaning |
|---|---|---|
| address key | 32 B | whose line it is |
| **nonce** | 8 B | how many transactions it has sent (not Bitcoin's nonce) |
| **balance** | 16 B | how much ETH it holds |
| **code hash** | 32 B | hash of its program, if any |
| **storage root** | 32 B | hash of its saved data, if any |

**32 + 8 + 16 + 32 + 32 = 120 bytes**, and **every node keeps it**. No program and no data still give a hash: hashing nothing gives a hash (Lecture 4).

## 6. State root: one hash for the whole book [15:34]

- **State root** = one hash that stands for the **whole state**. Change one balance and it changes. **Every block carries it** in its header.
- It's the **Merkle root** idea again, arranged as a **trie** you search like the tabs of a phone book: the hash of your address gives **64 hex digits**,
  and each digit picks the next tab.
- He walked from a block header down to **his course address**: **8 pages, about 3,000 bytes** (slide: 3,612), every hash matched. Change one digit of a
  balance and the root changes.
- **"One hash locks the whole book, and a few pages can prove any line of it."**

## 7. Two kinds of account [18:48]

| | EOA (externally owned account) | Contract account |
|---|---|---|
| Controlled by | a **private key**: whoever holds it signs and acts. Your MetaMask Account 1 and 2 are EOAs | its **code**; **no private key exists** |
| Starts a transaction? | yes: to another EOA (students paying the course address) or to a contract | **never on its own**: "a dumb address" that reacts when a transaction calls it (e.g. `store(100)`) |
| Calls other contracts? | | yes, once **you** started the call |

**"One kind of account signs. The other kind runs code."** Since 2025 an EOA can also point at code (EIP-7702): not examined.

## 8. The nonce, Ethereum's version [24:06]

**Nonce (of an account)** = a **counter of transactions this account has sent**. First transaction: nonce **0**, second: **1**. **It can't skip**:
nonce 5 waits until nonce 4 is in a block. Same word as Lecture 7's mining nonce (the number a miner keeps changing), different job: "don't mix them up".

- A student's example: nonce 0, then nonce 1 → the counter is now **2**. "Next one must be 2, not 3."
- **Replay attack**: a thief copies your signed payment (nonce 0). The signature is valid, but the network **rejects** it: this account is past nonce 0.
- **Why Bitcoin needs no counter**: a spent output is **gone**, so a copied payment finds nothing to spend. On Ethereum **the balance is still there** after a payment.
- **Chain ID** stops a copy on **another chain**; the **nonce** stops a copy on **the same chain**.

"Bitcoin: a spent output is gone. Ethereum: a used nonce is gone."

## 9. A stuck transaction [27:34]

Fee too low and nobody picks it up? **You can't take it back**: it sits in the **mempool of many nodes**. Worse, it blocks everything after it.

- Example: nonce 7 in a block, **nonce 8 stuck** (fee too low), 9 and 10 waiting behind it.
- Fix: **sign a new transaction with the same nonce (8) and a higher fee**. Only one of the two can enter a block; the new one goes in, the old one is dropped, then 9 and 10 go through.
- Wallets call this **Speed Up** (or **Cancel**, when the new one sends 0 ETH to yourself; slide p. 9).

"A nonce is a queue: one stuck transaction holds back every later one."

## 10. Where is "From"? [29:45]

- **Transaction hash** = **Keccak-256** of the signed bytes: Ethereum's transaction ID. (Bitcoin used SHA-256 twice, Lecture 6.) His example: **119 bytes**, hashed, gives the same hash as the page.
- The signed bytes hold: **chain ID** (Sepolia **11,155,111**), **nonce 0**, **to** (the course address), **value** (0.001 ETH), **data** (empty: EOA to EOA,
  no program called), **three fee numbers** (gas limit and fees, next sections) and the **signature**.
- **"From" isn't in the bytes.** Nodes take **signature + signed bytes → recover the public key** (elliptic-curve crypto) **→ Keccak-256 → keep the last 20 bytes → the sender's address**.
  Change any byte and a different address comes out. "Your signature is your 'From'."

## 11. The life of a transaction [32:57]

Seven steps after you press Confirm: **sign** (wallet, private key) → **wait** (mempool) → **pay** (a price is set) → **run** (every node runs it) →
**write** (someone writes the block) → **vote** (others check and vote) → **final** (can't be undone).
About **12 s** to be in a block, about **15 min** to be final. "Thousands of machines that do not trust each other must run, write down and agree."

## 12. The puzzle: 9.7× the fee [35:52]

The same student, two minutes apart:

| | Sent | Fee |
|---|---|---|
| Payment 1, to the course address (exists), 06:41 | 0.001 ETH | **0.0000315 ETH** |
| Payment 2, to a **brand-new** Account 2, 06:43 | 0.002 ETH | **0.0003069 ETH** |

**Almost 10× the fee** for 2× the money. The fee **isn't a percentage** of the amount, and the network wasn't busier. Every first payment to a brand-new
address checked: **43 out of 43** show the jump. The reason: the fee follows the **work** you ask for, and creating an account is extra work.

## 13. Why a meter? [39:28]

- He types an infinite `while` loop into the Storage contract in Remix (the compiler complains; "I will explain this later").
- **Every node must run every program**, so one endless loop could **freeze every node in the world, for free, forever**.
- **You can't check first**: no program can always tell whether another will finish (**Turing, 1936**). So Ethereum doesn't try.
- **Bitcoin's answer**: no loops (Script isn't Turing-complete). **Ethereum's answer: a meter**, like a taxi. Don't guess the trip; count every step and make the
  **sender pay per step**. "Even if you have an infinite loop, **your money is not infinite**", so the program stops.
- IDEs show the **estimated gas** next to each function.

## 14. Gas, wei, gwei [44:48]

| Word | Meaning |
|---|---|
| **Gas** | the measure of **work**. Every step costs some gas. **A plain transfer = 21,000 gas** |
| **Wei** | the **smallest** piece of ETH (as the satoshi is for bitcoin) |
| **Gwei** | **10⁹ wei**. Gas prices are quoted in gwei |

**1 ETH = 10⁹ gwei = 10¹⁸ wei.** So 1,500,000,019 wei = **1.500000019 gwei**; 31,500 gwei = **0.0000315 ETH**.

| | amount | × price | = you pay |
|---|---|---|---|
| A car | litres | × price per litre | the bill |
| Bitcoin (Lecture 6) | size in **vB** | × **sat/vB** (changes with traffic) | the fee |
| Ethereum | **21,000 gas** | × **1.5 gwei/gas** | **31,500 gwei = 0.0000315 ETH** |

**"Bitcoin charges for space. Ethereum charges for work."** In his Remix contract: storing a value costs **~22,000 gas**, reading **~2,000** [48:54].
**Reading is much cheaper than writing.**

## 15. CALCULATE: the two fees [49:43] (Term Project I B.3)

**fee = gas used × gas price**, by hand **in wei**, then **wei → ETH: move the point 18 places left**.

**Payment 1** (to the course address):
```
gas used   21,000
gas price  1,500,000,019 wei
fee        21,000 × 1,500,000,000 = 31,500,000,000,000
         + 21,000 × 19            =            399,000
         = 31,500,000,399,000 wei = 0.000031500000399 ETH
balance    0.05 − 0.001 − 0.000031500000399 = 0.048968499999601 ETH ✓
```

**Payment 2** (to a brand-new address):
```
gas used   204,600
gas price  1,500,000,020 wei
fee        204,600 × 1,500,000,000 = 306,900,000,000,000
         + 204,600 × 20            =           4,092,000
         = 306,900,004,092,000 wei = 0.000306900004092 ETH
balance    0.048968499999601 − 0.002 − 0.000306900004092 = 0.046661599995509 ETH ✓
```

Ratio: 306,900,004,092,000 ÷ 31,500,000,399,000 ≈ **9.74**, almost exactly 204,600 ÷ 21,000. **"The price barely moved. The gas went from 21,000 to 204,600."**
The puzzle isn't about finding a nonce, as in Bitcoin. It's about gas. A payment to an address that **already exists** costs 21,000.

## 16. Gas limit: the fuel tank [51:35]

**Gas limit** = the **most gas you allow** a transaction to use. Your wallet proposes it and you sign it (Remix's default is 3,000,000).

- **Unused gas isn't charged.** Payment 1: tank **31,500**, trip **21,000**, so you paid for 21,000 (the page's **66.67 %**).
- If the work needs **more** than the limit: the transaction **stops and fails, and the gas is still paid**.

**War story: 9 Oct 2026, the day the course address was born** [52:37]:

| Time (UTC) | Faucet sends | Gas limit → used | Result |
|---|---|---|---|
| 10:46 | 0.15425 ETH | 30,000 → **30,000** | **out of gas**, nothing arrived, fee **0.00006 ETH** still paid |
| 10:48 | 0.05 ETH | 630,000 → **204,600** | success: the account is created |
| every later payment | | → **21,000** | the line already exists |

*(My note: 0.00006 ETH ÷ 30,000 gas = 2 gwei per gas on that first try.)* **"Out of gas: the work was done, so the fee is paid, and nothing moves."**

## 17. Why 204,600? A new line in the book [54:39] (Term Project I B.4)

Account 2 had **no line in the state**, so every node had to add one and **keep it forever**:

```
120 bytes × 1,530 gas per byte = 183,600 gas   (the new line)
 21,000 + 183,600              = 204,600 gas ✓ (transfer + new line)
```

- **Sepolia only, since 6 Oct 2026** (an EIP: **EIP-8037**, part of the Glamsterdam upgrade, per the slide). **Mainnet today: still 21,000**, even to a never-used address.
- **"Testnet is ahead of mainnet."** Changes are tried on Sepolia first: "you have already paid a price the real Ethereum hasn't charged yet".

## 18. Block gas limit [57:36]

**Block gas limit** = the most gas **all the transactions in one block** may use together. **Today 60,000,000** → at most
60,000,000 ÷ 21,000 = **2,857** plain transfers ("almost 3,000").

- **Validators** set it, **by small steps**: each block may move it by **less than 1/1024**. 60,000,000 ÷ 1,024 ≈ **58,594**; on 7 Nov 2026 the biggest step in 100 blocks was **58,592**.
- One exception: **London (2021) doubled it** at once (~15 M → 30 M). It stayed at **30 M for years**, then rose to **~60 M**.

**The yearly fight** [59:39]: bigger blocks hold more transactions, but **every node must run every block**. Raise the limit far enough and only
a few very powerful machines (his example: "20 CPUs, 1,000 GB of RAM") can keep up: fewer players, **towards a monopoly**. Smaller blocks let everyone play.
The limit keeps rising partly because **computers keep getting better**. "More gas means more room, and heavier work for every node."

## 19. Before August 2021: an auction [62:38]

The same answer as Bitcoin: **you name a price, block writers take the highest bids.** Nobody knows the right price: **bid low and you wait, bid high and you
overpay, and nobody gives it back.** In the last auction block (12,964,999, slide) bids for the same 21,000 gas ranged from **27.0 to 58.2 gwei**, middle **31.0**.
Today, on a quiet day: **0.04–2.74 gwei**, "nearly all of it voluntary tips".
Since 2021 **the network names the entry price**; you decide only how much to add. "An auction makes everyone guess, and charges them for guessing wrong."
(He says to not worry about this history; see the small print.)

## 20. Base fee, tip, burnt [67:02] (Term Project I B.2, B.3)

| Word | Meaning |
|---|---|
| **Base fee** | the **lowest gas price a block accepts**. **The network sets it, not you.** It's **burnt**: destroyed, on nobody's line |
| **Tip** (priority fee) | what you add **on top**, per gas. Goes to the **validator**. Pay more → better chance of the next block |
| **Max fee** *(slide)* | the ceiling per gas your wallet signed |
| **Txn savings** *(slide)* | (max fee − price charged) × gas used: stays with you |

**gas price = base fee + tip.**

**Mainnet transfer, block 26,350,266** (gas price 1,608,496,482 wei, 21,000 gas):
```
base fee    608,496,482 wei × 21,000 = 12,778,426,122,000 wei   burnt
tip       1,000,000,000 wei × 21,000 = 21,000,000,000,000 wei   to the validator
total     1,608,496,482 wei × 21,000 = 33,778,426,122,000 wei = 0.000033778426122 ETH
```
(The whole block: 168 transactions, **0.00759 ETH burnt, 0.00679 ETH in tips**; slide.)

**A student's page on Sepolia**: base fee **19 wei** (a testnet is nearly empty, "the fee doesn't make sense, there's no money"), tip **1.5 gwei**,
so **almost the whole fee is tip**. People still tip on testnets to get in faster. Worked out (the savings part is slide-only):
```
gas price = 19 + 1,500,000,000                         = 1,500,000,019 wei
fee       = 21,000 × 1,500,000,019                      = 31,500,000,399,000 wei = 0.000031500000399 ETH
burnt     = 19 × 21,000                                 = 399,000 wei
tip part  = 1,500,000,000 × 21,000                      = 31,500,000,000,000 wei
savings   = (1,500,000,026 − 1,500,000,019) × 21,000 = 7 × 21,000 = 147,000 wei
```

**"Bitcoin pays the whole fee to the miner. Ethereum burns the base fee and pays only the tip."**

## 21. EIP-1559: the next base fee [71:59]

**EIP-1559** (since Aug 2021): each block aims at **half its gas limit**, the **target** (60 M → **30 M**). Above target, the next base fee goes **up**;
below, **down**; **never by more than 1/8**. Blocks can go up to the full limit (2× target), never beyond.

**next = base ± base × |used − target| ÷ target ÷ 8**

```
block 26,350,266: base 608,496,482 wei, used 12,473,253 gas, target 30,000,000
used < target → down
change = 608,496,482 × (30,000,000 − 12,473,253) ÷ 30,000,000 ÷ 8
       = 608,496,482 × 17,526,747 ÷ 30,000,000 ÷ 8 = 44,437,349 wei
next   = 608,496,482 − 44,437,349 = 564,059,133 wei ✓ (as on chain)
```

The chart in million wei: 40.3 M used → **585 rises to 610**; 24.7 M → 610 falls to 597; 12.5 M → **608 falls to 564**.
"Nobody sets this price. **Every block sets it from the block before.**" This keeps the network balanced: not too many transactions, not too few.
(Watch the flag above: on video he says the validators decide it.)

## 22. A storm: one night, one sale [75:43] (cut off)

**May 2022**: a company sold **55,000 plots of digital land** (the metaverse craze) at one fixed price, all at once. The video ends here. From the slide (p. 22):
buyers bid with gas instead, the night cost about **$160–180 M** in gas, and the base fee went from **97 gwei** to a peak of **8,629 gwei** (block 14,688,911).
**CALCULATE**: a full block adds 1/8, so six in a row is **1.125⁶ ≈ 2.03**: the price can **double in 72 s** (6 × 12 s).

---

**Next: the [Remix demo](week09%20-%20Remix%20DEMO.md)**: write, compile, deploy, store, retrieve, the machine behind Input Data and Logs.
