# Ethereum Introduction (Part 1)

**Blockchain · Week 9 · 31:16 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week09%20-%20Ethereum%20Introduction%20(Part%201).txt) · Subtitles: [srt](../../vod/week09%20-%20Ethereum%20Introduction%20(Part%201).srt)
Slides: [pdf](../../slides/week09%20-%20Ethereum%20Introduction%20(slides).pdf) · Part 2: [md](week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).md)

**Why stop at coins?** Bitcoin does one job. Ethereum asks whether a network of strangers could run **any program**. This part covers
Script's four limits, the **smart contract**, Vitalik Buterin, **Turing-complete**, the old ideas Ethereum combined, block 0 (30 July 2015),
the four meanings of "Ethereum", who does what, and Bitcoin vs Ethereum side by side.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part. Memes:
  - Ethereum's logo is an **octahedron** [00:22]. He half-remembers it standing for air, chakras, "love and compassion". Treat that as an aside.
  - **White panda + black panda = panda** [06:40]: Bitcoin's philosophy + new technology = Ethereum.
  - **Steve Jobs' one-device keynote** [07:43].
  - Vitalik "famous for his looks, famous for his memes" [17:14].
- **Project timing** [04:22]: "I didn't share the project yet, because I decided to first deliver the content and then give you **Term Project One**.
  We still have to decide **Term Project Two**, then we have to build the teams." [Term Project I](../../../homework/term-project-1/README.md)
  was posted two days after this deck's date (9 Nov, replaces the midterm). [Term Project II](../../../homework/term-project-2/README.md)
  is a team project (posted 29 Nov, replaces the final).
- **"We'll be coding a lot in this course from now on"** [12:34]. You'll write and deploy smart contracts "in a few weeks" [28:31].
- **"The next video is very important"** [20:36]: Part 2 ([Gas, Wei, Fees](week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).md))
  is where "how it actually works" starts [02:56].
- **"This is what you have to know"** [19:46]: the definition of **Turing-complete**.
- **A running joke** [23:46, 24:04]: "You sent me some money on Sepolia already… you will be sending me more money in the future."
- **Personal**: "I'm into Ethereum quite a lot, actually I have invested a lot in this field" [04:00]. In week 8 he said the course gives no financial advice.
- **Skipped slide content**: he doesn't read out the block-0 table (timestamp 0, 0 transactions, gas limit 5,000), **Keccak-256** for addresses,
  **no fixed supply** vs Bitcoin's 21 million, or the **812,322 validators** count. They're all on the slides (see the slide summary), so learn them there.
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **The four reasons** [11:12–12:08]: he says "in Ethereum they wanted to have **blind amounts**", and "they wanted to have **no memory**". These are
    **Script's weaknesses** that the whitepaper lists. Ethereum was built to **fix** them (amounts, state, chain data, loops). The slide gets this right.
  - ⚠️ **"Infinite loop… there is a deadlock"** [11:02]: an infinite loop never ends, but it isn't a deadlock (two processes waiting on each other).
    Ethereum allows loops and stops runaway programs with **gas**, which is Part 2.
  - ⚠️ **"The Ethereum's owner is there, we can see him on the news"** [19:10]: Vitalik is the **author / co-founder**. Nobody owns Ethereum.
    He also says "he invented this system" [20:56] right after "he didn't invent anything". The slide's line is the second one: old ideas, one new combination.
  - ⚠️ **"Ethereum's first block quotes a hash of this prime number"** [25:31]: block 0's extra data holds the **hash of testnet block number 1,028,201**,
    not a hash of the number itself. The number (a palindrome and a prime) was just the team's fun choice of which block to quote. It works like
    Bitcoin's newspaper headline: nobody could know that block's hash in advance.
  - ⚠️ **"Ether, we use capital letters for the coin"** [23:22]: the slide says the opposite. **Ethereum** with a capital E is the system, and
    **ether** is the coin. Capitals belong only to the ticker **ETH**.
  - ⚠️ **"Every 12 seconds you see a block, because there are a lot of transactions"** [30:06]: 12 s is a **fixed slot time** set by the protocol.
    It doesn't depend on how busy the network is.
  - ⚠️ **"If we keep working on Ethereum, we'll eat up all the energy of the Earth"** [30:24]: he means **Bitcoin** (proof of work). The next sentence
    says Ethereum "does not spend energy".
  - ⚠️ **"If this is spending 99.9% of energy it will just spend 0.01%"** [30:45]: garbled. The usual figure is that the Merge cut Ethereum's energy use
    by **~99.95%**. In week 8 he said 99%.
  - **"Even if he's a billionaire now"** [17:26]: reported estimates of Vitalik's wealth rise and fall with the ETH price. Unverified.
  - **"Some countries actually implemented this [voting on Ethereum]"** [06:12]: no example given. Unverified.
  - **"In 2005 your pocket held…" + Steve Jobs**: the slide's year is 2005. The keynote he's thinking of (the iPhone launch) was **January 2007**.
  - **"We'll study the DAO in Lecture 8"** [13:10]: already done, in [week 8 Part 1](week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).md).

## 1. Why stop at coins? [01:08]

- Bitcoin does **one job**, and after ~18 years still does it well: move coins from one person to another **with nobody in the middle**.
- If thousands of computers that don't trust each other can agree on **who owns which coin**, why not agree on:
  - **a bet**: "if X happens, pay A". "If the Republicans win, do something. If the Democrats win, do something else."
  - **a loan**: pay back or **lose the deposit**, decided by a program without the other party stepping in.
  - **a vote**: count every member once (e.g. electing a city governor).
  - **a game** whose rules nobody can change.
  - **any program** that no company can switch off and nobody can quietly change.
- Bitcoin can't: "Bitcoin is only for sending money." It "has the philosophy, but not the tools". **Ethereum = Bitcoin's philosophy + the technology.**
- A **19-year-old programmer** asked exactly this, wrote a paper (Nov 2013), and less than two years later the first block was running (2015).
  Ethereum is often called an **altcoin** (an alternative coin to Bitcoin).

## 2. One device for every job [07:21]

In 2005 your pocket held a phone, a camera, a music player and a map, until one device did it all. Until 2013 every blockchain idea was its own device:

| Device | Project | Job |
|---|---|---|
| calculator | **Bitcoin** | money |
| camera | **Namecoin** | registering names (Bitcoin-like, but a separate chain) |
| music player | **colored coins** | bitcoins marked to stand for something else ("the red bitcoin is for shares") |
| map | **Mastercoin** | features built on top of Bitcoin |

Ethereum's idea: **one machine, anyone can add programs, nobody asks permission, no new coin needed.** For the future too: "if you have a new idea,
don't implement a new blockchain for it, put it on top of Ethereum." "Bitcoin was a very good calculator, but we wanted a smartphone." It's an analogy:
"we are not building a phone".

## 3. What Bitcoin's Script cannot do [09:52]

Script (Lecture 6) has a stack and a lock, and it is **small on purpose**. It asks one question: **may this coin be spent?** Its makers wanted it safe and
simple, so it wouldn't overload the system. Ethereum's whitepaper doesn't call Script bad. It calls it **too weak to carry bigger agreements**, for **four reasons**:

| Reason | What it means |
|---|---|
| **No loops** | on purpose: loops allow long jobs and **infinite loops** |
| **Blind to amounts** | an output is spent **whole**. In Ethereum you can spend just a part of it |
| **No memory** (no state) | it remembers only **spent or unspent**, nothing else. Ethereum adds **state** |
| **Blind to the chain** | it can't read the block it lives in: **no time, no nonce**. "It just does the transaction" |

"A program needs more."

## 4. Smart contract [12:11]

**Smart contract** = a **program that lives on a blockchain, holds money and follows its own rules; nobody has to approve each step.**
(He first mentioned the term in lecture 2.)

- **The name is unfortunate** [12:58]. It's **not smart**: "it does only what is written, it's not like AI" (see the DAO, Lecture 8). And it's **not a legal
  contract**: no court is involved. The name stayed anyway.

| A shop | A vending machine | A smart contract |
|---|---|---|
| a person takes your money and can cheat, refuse, or **close for lunch** | rules built into the machine, but its owner wrote them, it can give the wrong change, and the owner can **switch it off** after you pay | the rules are a **program on a blockchain**. **Thousands of nodes run it, no single person can switch it off**, and **everyone can read it** |

The vending-machine program [15:19], which "we will write very soon":

```
IF coins ≥ price THEN give drink and change
ELSE give the coins back
```

Every node holds and executes it, so you can be sure the transaction happens as written. "A vending machine is an old smart contract", here without an owner.

## 5. Who wrote it: Vitalik Buterin [16:58]

- Unlike Satoshi, Ethereum's author is **known**: you can follow him, watch him on video, read his tweets. He's still on the team and still codes.
- Born in **Russia**, moved to **Canada**, heard of Bitcoin **from his father**, worked on **Bitcoin Magazine**, studied at **Waterloo** and left for Ethereum.
  He wrote the whitepaper at **19**.
- **The World of Warcraft lesson** [17:52]: the company running the game **changed his favourite spell for everybody**. He "cried himself to sleep" and saw
  what centralised services can do. One company changed one rule for everyone, and that is what a blockchain is built to prevent.
- He "didn't invent anything" [21:15]. Like Satoshi, he **put existing pieces together**.

## 6. Turing-complete [19:14]

A machine is **Turing-complete** if it can run **any program a computer can run, loops included**. It's named after **Alan Turing**, who described such a machine in **1936**.

- **Bitcoin's Script is not Turing-complete. Ethereum was built to be.**
- "Bitcoin's paper said: here is **cash without a bank**. Ethereum's said: here is **a computer without an owner**."
- Ethereum is the **second-biggest coin** in the world after Bitcoin, by market cap.

## 7. Old ideas, one new combination [21:15]

| Year | From | Idea |
|---|---|---|
| 1936 | Alan Turing | one machine can run any program |
| 1996 | Nick Szabo | rules enforced by a machine, not a court ("if A is bigger than C, do something") |
| 2008 | Satoshi Nakamoto | strangers agree with nobody in the middle |
| 2009 | Bitcoin Script | small programs inside a transaction |
| 2010–13 | Namecoin, Mastercoin | people want a chain to do more than pay |

Ethereum's contribution: **a blockchain with one machine built in**, so the record holds **programs** as well as who owns what, and **all nodes run them the
same way**. The team's dream: the **"world computer"** [22:51]. "Bitcoin combined old ideas to make money. Ethereum combined old ideas to make a computer."

## 8. 30 July 2015: the first block [23:20]

- **Ether (ETH)**: Ethereum's coin, used to **pay for transactions and for running programs**. Ether is to Ethereum what bitcoin is to Bitcoin. You've been
  spending it, in **Sepolia** form, since the faucet lecture.
- **Block 0** has its own "proof of date", like Bitcoin's newspaper headline (Lecture 3: the headline shows the block wasn't made before that day). Ethereum's
  block 0 quotes the **hash of testnet block 1,028,201**. That number **reads the same both ways and is prime**, "the team just chose it for fun". He reads it
  slightly wrong; see the flags above.
- "Bitcoin's first block quotes a newspaper. Ethereum's first block quotes a hash."

## 9. Four things, one name [25:39]

| A network | The rules | The software | The coin |
|---|---|---|---|
| thousands of **nodes** all over the world, connected, distributed, decentralised | a **protocol**: what counts as valid, written in the **Yellow Paper** and **EIPs** | free programs anyone may run: **Geth**, **Nethermind** and others | **ether / ETH**: what you pay with, and what **validators lock up** |

**One difference from Bitcoin**: Bitcoin has **one main program**. Ethereum has **several, written by separate teams**, so **one bug doesn't stop everybody**.
**EIP** = Ethereum Improvement Proposal, the numbered public proposal from Lecture 8. "A network, its rules, the software and a coin: that's all a blockchain ever is."

## 10. Who does what [27:32]

Mostly the same cast as Bitcoin. Ethereum keeps users and nodes, **replaced miners in 2022** (proof of stake, week 8), and adds **developers**.

| Users | Developers | Nodes | Validators |
|---|---|---|---|
| hold keys in a wallet, send transactions, pay fees | write smart contracts and put them on the chain for others to use: **you, in a few weeks** | keep a full copy, check every block, refuse what breaks the rules | **lock ETH as a guarantee**, propose and vote on blocks, earn rewards |

"On Bitcoin you send money. On Ethereum you can also send a program."

## 11. Bitcoin vs Ethereum [29:09]

| | Bitcoin | Ethereum |
|---|---|---|
| First block | 3 Jan 2009 | 30 Jul 2015 (about six years later) |
| Author | Satoshi Nakamoto: unknown | Vitalik Buterin, then a team |
| Built for | electronic cash | programs, and money as one of them |
| Programs | Script: small, no loops | a full **Turing-complete** machine |
| A block comes | ~every **10 min** | every **12 s** |
| Agreement | proof of work | proof of stake, since 2022: a tiny fraction of the energy |
| Hash for addresses *(slide)* | SHA-256 + RIPEMD-160 | Keccak-256 |
| Total coins *(slide)* | 21 million | no fixed limit |

The point of the design: future developers use **Ethereum as the skeleton** and build on top of it, instead of a new blockchain per use case. Hashes, keys, signatures,
blocks and forks all still hold. "Same foundations, different ambition."

---

**Next (Part 2): gas, wei and fees**, "the complete details of Ethereum".
