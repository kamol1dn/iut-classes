# Wallets, Forks and Types of Blockchain (Part 2)

**Blockchain · Week 8 · 36:21 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%202).txt) · Subtitles: [srt](../../vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%202).srt)
Slides: [pdf](../../slides/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(slides).pdf) · Part 1: [md](week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).md)

**Who may join, and how they agree**: the replay attack and the chain ID, **public / private / permissioned** chains,
**proof of stake** and the day Ethereum stopped mining, **finality**, a tour of wallet products (Trezor vs Ledger, licensed crypto in
Uzbekistan), and a first look at the **sandbox.eth.build** drag-and-drop lab.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part. Two memes: a clip from **The Office** for public vs private [05:17], and a "stake, not *steak*"
  joke [10:51], probably the steak scene from *The Matrix*. His reason for the memes [08:21]: "Humor is the best thing to memorize stuff."
- **"I'll be asking some questions on this"** [08:09]: know the difference between **permissioned and permissionless**. He'll use these
  words for the rest of the course.
- **Slides v2** [02:05, 36:09]: he uploads a **version 2** of the deck ("I just removed some of the topics for the future"). Our copy is
  the v2.0 file, and it **still has** the proof-of-stake and finality pages, so whatever he cut, it wasn't those.
- **Homework 2 check** [36:03]: "I have still one student, but you have **nine days**." That fits [Homework 2](../../../homework/hw2/README.md)
  (due **9 Nov**, 23:55 eClass clock).
  - The sandbox's mining demo uses **Keccak, not SHA-256** [32:19], so **don't use it for HW2 Part 3**. That part is mining by hand on
    Anders Brownworth's SHA-256 site.
- **Term project plan** [09:19]: "a term project where you will propose some **use case for the blockchain**", and you'll need the
  permissioned idea there. That sounds like [Term Project II](../../../homework/term-project-2/README.md) (a small dApp for INHA or
  Uzbekistan, team work, **replaces the final**).
- **Promised material**:
  - proof of stake and finality "in the separate Ethereum slides" [16:45]. That's the week-10 Validators deck.
  - private-permissioned use cases "by almost the end of the course" [07:40].
  - sandbox.eth.build "very extensively when we go to the Ethereum topic", maybe in later homeworks [32:29, 34:32].
  - NFTs (the sandbox's image and QR blocks) [35:21], though he also says "NFTs are history now" [21:06].
- **Not financial advice** [23:31, 27:09]: "I will not give you many advices in this course, it's just my own experience."
- **Personal story** [24:04]: he took this course over last year after its previous professor passed away. He opened the first class
  with "you can't use blockchain in Uzbekistan, it's prohibited" and closed it with "now you can, in a licensed way" (Asterium).
- **He changes plans mid-lecture**: at [01:58] "about agreement I decided not to include it here… we will leave it for the future", but at
  [10:14] he teaches proof of stake and finality anyway, as "the brief idea".
- **The chain-ID formula from Part 1's promise isn't worked in the video.** It's only on the slide (p. 17 CALCULATE box, see section 1).
  The slide marks it as likely quiz material, so learn it from there.
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **"In block 50 million, they stopped mining"** [14:26]: the slide's block is **15,537,394** (15 Sep 2022). Either "fifteen million" was
    misheard or he slipped.
  - ⚠️ **"32 Ethereums if you want to join as a miner"** [11:46]: 32 ETH is the stake for a **validator**. Proof of stake has no miners.
  - ⚠️ **Cheat and "your money will be blocked"** [12:32]: the slide (and the protocol) **destroys part of the deposit** (slashing). It isn't just frozen.
  - ⚠️ **Energy saving "99%"** [15:21]: the usual figure for the Merge is **~99.95%**. In the week-9 video he says "99.9%", so his numbers drift.
  - ⚠️ **"Even if your text is quite long… you get the same hash"** [30:33]: you get a hash of the **same length** (Keccak-256, 64 hex
    characters), not the same hash. He had just shown that "Hello" and "hello" give completely different hashes.
  - ⚠️ **"Anders' website… there it was not the actual hash"** [33:01]: as far as I know that demo computes real **SHA-256**. He may mean it
    isn't Ethereum's hash. Unclear.
  - ⚠️ **ZenGo "not best number one today, it's a bit old"** [17:54] vs the slide's **"#1 best overall"**. He says that ranking is out of date.
  - ⚠️ **The 24-word phrase "you will use it as a private key"** [21:34]: the seed phrase **generates** all your private keys. It isn't one key itself.
  - ⚠️ **The Ledger news** [19:16–20:06]: "one week ago", then "two weeks ago", **"$9 million"**, then **"$90 million"**. The headline he reads
    seems to be about thieves hiding password readers in **USB devices**, which isn't the same as Ledger itself being hacked. He also guesses
    Ledger "got hacked" because its code is closed. None of this is verified here.
  - **Telegram Wallet is "approved by the national bank of Uzbekistan"** [27:57]: unverified. As far as I know, crypto licences there come from
    the **National Agency of Perspective Projects**, not a bank.
  - **The demo's numbers drift**: Alice gets **51** BTC [33:48], then "instead of 50 you say 52" [34:48]. The point stands either way.

## 1. The replay attack and the chain ID [00:00]

- After a hard fork, both chains share the **same history and the same coins**. A **replay attack** copies a payment signed for one chain and
  sends it on the other, **where the same signature is valid too**.
- People **lost coins this way after the 2016 split** (Ethereum / Ethereum Classic).
- **Fix: the chain ID.** Since late 2016 (slide: Nov 2016, Ethereum block **2,675,000**), every signature includes the chain ID: **1 = Ethereum,
  61 = Ethereum Classic**. A payment signed for chain 1 is invalid on chain 61. "The chain ID inside every signature stops the payment from crossing."

From the slide (p. 17, not said in the video):

**v = 35 + 2 × chain ID + (0 or 1)**

| Chain | v | Working |
|---|---|---|
| Ethereum | 38 | 35 + 2 × 1 + 1 |
| Ethereum Classic | 157 | 35 + 2 × 61 + 0 |

Backwards: chain ID = (v − 35) ÷ 2, rounded down.

## 2. Four questions done, one left [01:42]

The key, the keys, the rules and the split are answered. Left: **who may read, write or join?** The "agreement" question was officially
postponed (v2 slides), then he covers it briefly anyway (section 5).

## 3. Public vs private [02:21]

| | Public | Private |
|---|---|---|
| Who may write | **anyone** who follows the rules: send transactions, run a node, help write blocks. "We joined last time, we created our wallet" | only computers **the owner approves** |
| Who may read | everyone | whoever the owner allows |
| Who changes the rules | whoever the nodes follow (forks) | **the owner** |
| Trust | in the rules and the work | in "the big guy", an **intermediary again** |
| Examples | Bitcoin, Ethereum, Ethereum Classic | a bank's internal ledger shared between its own branches. A company (Akfa, or Korzinka where only the delivery staff can write) |

## 4. Permissioned, and the 2 × 2 picture [05:47]

- **Permissioned**: run by a **known group of organisations** (several banks, a group of shipping firms), admitted **by name**, each running nodes,
  **none in charge**. It sits between public and private.
- The members know each other, so they **don't need mining** to keep each other honest. They use **voting** algorithms instead.
- His matrix [06:47]:

| | Permissionless (anyone may join) | Permissioned (you need permission to take part) |
|---|---|---|
| **Public** (anyone may see) | Bitcoin, Ethereum: lower scalability | you can see the transactions but can't take part without permission. Ethereum tech can be used this way |
| **Private** (only members see) | — | "the very strange one": nobody outside sees, only members join. Interesting use cases later in the course |

- **When it makes sense** [07:57]: several organisations that **don't fully trust each other** must keep **one shared record** that the public mustn't see.
- **Brochure vs reality** [08:46]: many such projects claimed to do everything, and most didn't survive. "If it is private, if it is permissioned,
  why not use a private database?" Study the dead ones anyway, "not to repeat the errors".

## 5. Proof of stake [09:52]

**Proof of stake** chooses who writes the next block **without mining**. People **lock coins as a deposit** (the **stake**), are **picked at
random, more often the more they lock**, and **cheating destroys part of the deposit**.

- Most cryptocurrencies use one of two families: **proof of work** (Bitcoin, mining) or **proof of stake** (Ethereum and chains like it).
- To join Ethereum as a validator you lock **32 ETH** ("I don't remember", he says, but that's the number). No kilowatts, no nonce search
  "like the random generator you're doing for your homework".
- "Not your computer, but your stake will decide." An attacker risks a lot of their own money.

| | Proof of work (Lecture 7) | Proof of stake |
|---|---|---|
| Cost of writing | electricity, spent guessing hashes | coins locked as a deposit |
| Who writes next | whoever guesses first | a **validator** picked at random, **weighted by stake** |
| Punishment for cheating | wasted (expensive) electricity | part of the deposit is **destroyed** |

## 6. The day Ethereum stopped mining [14:17]

- Ethereum **started on proof of work** and switched to proof of stake on **15 Sep 2022**. On the slide: block **15,537,393** (the last miner,
  06:42:42 UTC) and **15,537,394** (the first validator, 06:42:59), **17 seconds** apart.
- The block fields survived, but **difficulty and nonce are now always zero**. "If you see difficulty and nonce zero, don't worry, we are not doing mining anymore."
- **A hard fork that everyone followed**, so **no split** (the Part 1 idea). It was popular because of the **energy saving** (he says 99%, see the flags above).

## 7. Finality [15:36]

**Finality** = the point after which a block can **no longer be undone under the rules**. Blockchains are **tamper-resistant**: changing the past
costs so much it doesn't pay (lecture 2).

| | Bitcoin (PoW) | Ethereum (PoS) |
|---|---|---|
| When is a block final? | **never completely**: each block on top makes undoing harder | after a **two-thirds vote of validators on a checkpoint**, about **14 minutes** behind the newest block |
| Undoing it would need | more work than the rest of the world, block after block | breaking a two-thirds vote, which **destroys the voters' deposits** |

"Finality is slowly earned on Bitcoin and voted on Ethereum." He stresses this is only a preview. The details come in the Ethereum lectures.

## 8. Wallet products [17:46]

- **ZenGo**: "not number one today, it's a bit old". **Crypto.com**: very famous. **Binance**: you can open a wallet there, "now I have to make
  it smaller because of this week's hack". **Pionex**. He "always advocates for hardware wallets".
- **Trezor** (his own, a cold wallet): several models and prices. His cost about **$100** (slide: $79). Pricier ones add a touch screen or wireless,
  "but the basic one is enough". It stores only the keys, so **buy from a trusted company**: "if the hardware can be easily hacked, it's not the best idea".
- **Ledger Nano** (the main competitor, cold, pricier): 100+ crypto apps, Bluetooth and USB. Setup is a **PIN + a 24-word seed phrase**, and it
  pairs with the Ledger Live phone app. He mentions recent news of Ledger-related theft (see the flags above).
- **Trezor vs Ledger**: Trezor's **hardware design and software are fully open source**, and Ledger doesn't publish its code. Trezor's motto:
  **"Don't trust, verify."** Read the code, and if you find a bug, don't trust them.
  - Trezor is made by **SatoshiLabs** ("not the same Satoshi"), and it was the **world's first hardware wallet (2014)**. He got his around 2015–16.
- **The tamper-evident seal** [23:00]: his device came with a seal proving it **wasn't opened in transit**. If someone slips malicious software
  in, every payment you send is at risk, so you also have to trust the delivery. This was one reason he chose Trezor.

## 9. Crypto in Uzbekistan [24:04]

- **Asterium**: one of the first **licensed** crypto exchanges in Uzbekistan ("an earlier one was quite a fishy website"). It issues a **HUMO crypto card**
  (co-branded with Visa Platinum). You can register and do **licensed** operations.
- **Telegram Wallet** (a news story he looks up) is now usable in Uzbekistan, and HUMO cards can be attached. It's **custodial**: "everything is kept by
  Telegram, and I don't advise you this". It's fine for small amounts and for testing. "Trading in your days is not a good idea, you have to know a lot of stuff."

## 10. Demo: sandbox.eth.build [28:07]

An **educational sandbox**: open-source, drag-and-drop blocks, built for Ethereum, with tutorials.

1. **Hash** [29:16]: a text block → a hash block → a display. "1", "2", "3", "Hello blockchain" each give a different hash. **"hello" in lowercase gives a
   totally different one.** A long text still gives a hash of the same length. The hash is Ethereum's **Keccak-256**.
2. **Mining** [31:16]: block data + nonce → hash, with a **timer looping** through nonces and a **difficulty** (e.g. the hash must start with two zeros).
   Data "Alice pays Bob 1". It took longer than expected, then said **"block mined: true"** [34:08]. Since it uses **Keccak, not SHA-256**, it's for understanding only, not for HW2.
3. **A chain of blocks** [33:48]: block 1 holds "Alice gets 51 BTC", and each block's hash is built from the **previous block's hash**. Change one amount
   (say to 52) and **every hash below changes**, so the tampered chain is no longer valid. He calls this the avalanche effect. Strictly, the avalanche
   effect is why one changed character scrambles the hash, and the chain of previous hashes is why every later block breaks too.

The slide's demo (generate a key pair, sign "Salom hammaga", recover the address) **isn't shown** in this video. "Go crazy here", and share anything useful for the course.

---

**Next: Ethereum.** Where it came from and what it is, then gas, wei and fees.
