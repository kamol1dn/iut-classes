# Wallets, Forks and Types of Blockchain (Part 1)

**Blockchain · Week 8 · 1:00:05 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).txt) · Subtitles: [srt](../../vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).srt)
Slides: [pdf](../../slides/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(slides).pdf) · Part 2: [md](week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%202).md)

**Who controls the key and the rules**: the Binance hack, **hot vs cold** wallets, hardware wallets, **custodial vs
non-custodial** (FTX), **multisig** and "how many keys can you lose", then **forks**: soft vs hard, Bitcoin Cash (2017) and
the DAO split into Ethereum and Ethereum Classic (2016). Replay attacks, chain IDs, blockchain types and proof of stake are in Part 2.

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part. A small joke [06:30]: students are already sending test ETH to his course address. "Imagine your
  parents walk in and you say you're sending money to your professor." It's not real ETH, but the chain is public: anyone can see what he "earns", which is the point.
- **Homework nudge** [07:34]: "Only one student submitted it by now. Speed up, guys, the deadline is approaching." The homework includes
  restoring a wallet from its **12 words** [12:17, 18:12]. That's [Homework 2](../../../homework/hw2/README.md) (due 9 Nov, 23:55 eClass clock).
- **Project announcement** [48:05]: "I'm preparing a project, I think I will propose it tomorrow." It became [Term Project I](../../../homework/term-project-1/README.md)
  (posted 9 Nov, **replaces the midterm**).
- **"This word should be very important for this course"** [03:18]: **volatile**. Crypto prices react sharply to news, unlike gold or the dollar. He may dedicate a slide to it.
- **"Not your keys, not your coins"** [22:59]: the slogan to remember (shown with a *Friends* meme).
- **Pace** [38:08]: "We lost two weeks at the beginning of the course", so the load is heavy. **Pause the video, rest, digest**, then go on.
- **Security advice** [27:20]: always turn on **two-factor / multi-factor authentication** on exchange accounts (his code changes every 30 s).
- **Promised for Part 2**: the **replay attack** [59:22], and why Ethereum is "no longer mined" [58:16].
- **News opener vs slide**: he says "six billion", stolen "three days ago". The slide says **$6.3 bn** with **$3.0 bn frozen**. BTC fell to a six-week low **below $77k** (from ~$80k), Binance's own coin fell 5 %, crypto stocks fell ~5 %.
- Things he says that are wrong or shaky:
  - ⚠️ **"Vitalik, the owner of Ethereum"** [43:28]: he's a **co-founder**. Nobody owns Ethereum, which is the whole point of the fork section.
  - ⚠️ **"There was an actual bug in the Ethereum chain"** [54:32]: the bug was in **The DAO's own contract code**. Ethereum's protocol did exactly what the code said,
    which is why the "code is law" side refused to change it.
  - ⚠️ **2FA as multisig** [33:56]: two-factor login at an exchange is **not** multisig. Multisig is m-of-n **signatures** that every node checks on-chain.
  - ⚠️ **The hardware wallet "doesn't share my public key"** [15:32]: it does hand public keys and addresses to the computer (that's how balances show). What never leaves is the **private key**.
  - ⚠️ **"Coinbase still got hacked"** [31:41]: as publicly reported, Coinbase's 2025 incident was a **customer-data leak** through bribed support staff, not theft from its wallets.
  - ⚠️ **Deposit insurance** [29:33]: he says Uzbek law makes the national bank repay at least 200 million so'm if a company fails, but he himself isn't sure it covers crypto platforms. Treat it as unverified.
  - "The largest hack since Bitcoin's launch in 2008": the whitepaper is from 2008, the network from January 2009.
  - Bitcoin Cash "lets you buy coffee without waiting for validation" [51:19]: BCH payments wait for blocks too. The argument was **capacity and fees** (bigger blocks).
  - "Same history until July 16" [59:22]: the split was at block **1,920,000** on **20 Jul 2016**.
  - He says the Ethereum Classic block 1,920,000 "is written in Chinese". That isn't on the slides and isn't verified here. The slide only shows the forking side's `dao-hard-fork`.

## 1. News: the Binance hack [00:36]

- **Binance** is the world's largest crypto exchange, "where we usually store money, exchange money", with its own coin (BNB).
- An estimated **~$6 bn** was stolen, the largest known crypto hack. Compare Mt. Gox, about half a billion (week 6). Around **$3 bn was frozen**.
- He skips the technical details (it's a cybersecurity topic) and draws the lessons: **volatility**, and later **custody** (section 6).

## 2. The six questions [04:20]

A blockchain has **no boss**, so who controls **the key, the rules and the membership**? Where should a key live, can one key be too few, how do the rules change,
what happens to my coins when a chain splits, who may join, and can a network agree without mining.

## 3. Everything is public [05:57]

Students' test payments to his course address show up live. Anyone can follow money from address to address, **if they know the address**. You can use
many addresses to keep amounts apart.

## 4. Pocket, safe or bank? [08:08]

Each place trades **convenience against safety**, and the bank adds a third thing, **trust in someone else**, which is what blockchains wanted to remove.
Pocket: quick, but lost or stolen in a second. Safe at home: slow, but safe from pickpockets. Bank: only as safe as the bank. "Remember this picture."

## 5. Hot vs cold [10:40]

| | Hot wallet | Cold wallet |
|---|---|---|
| Key sits | on an internet-connected device: browser extension (**MetaMask**, your course wallet), phone app | where the internet can't reach: on **paper** (the 12 words) or a device that stays offline |
| Use | quick, any time | slow: plug it in only to sign |
| Risk | anything that reaches the device | safe from remote thieves |

- **Hot for spending, cold for saving.** His own split [13:20]: most savings on his hardware wallet (a Trezor), small amounts in **Telegram Wallet** and on an
  **Asterium HUMO crypto card** he pays with in cafés.

## 6. Hardware wallets [15:01]

A small device made only to **keep the private key and sign**:

1. The computer sends the payment.
2. The device shows it **on its own screen**. You press **Yes** or **Cancel** on the device.
3. Only the **signature** goes back. The private key never leaves the device, even if the laptop is infected.

- It **protects the key, not your judgement**: it signs whatever you approve. **Read the device's screen, not the laptop's.**
- Downside: it can break or get lost. Keep the **seed words** on separate paper and you can restore.

## 7. Custodial vs non-custodial [17:04]

| | Non-custodial | Custodial |
|---|---|---|
| Who holds the key | **you**, plus the 12 words | a **company** (usually an exchange) |
| What you hold | the key | a **login**: password, or a phone number + SMS (Telegram) |
| Forgot the password | restore from the 12 words | the company resets your *password*, not your keys |
| Company goes bankrupt | nothing changes | your coins are **only a promise in its books** |
| Examples | hardware wallet, MetaMask | Binance account, **Telegram Wallet** (live demo: you can buy BTC, but you never see a private key), Asterium account |

- Why do people still use custodians? Convenience. Most people don't study a semester of Bitcoin.
- **"Not your keys, not your coins."** A custodian is an **intermediary**, exactly what blockchains were built to remove.
- Self-custody has its own risk: the device is stolen or the house burns down along with the seed phrase.

## 8. FTX, November 2022 [24:43]

One of the largest exchanges and the **custodian for millions**, heavily advertised (sports sponsorships). Reports that customer money was used by a sister company led to
a rush to withdraw. **Withdrawals stopped (8 Nov)**, then **bankruptcy (11 Nov)**. The founder (Sam Bankman-Fried) was sentenced to **25 years for fraud**, and about **$10 bn** was taken.
Years of court cases followed. **Engineering lesson** [32:16]: no blockchain failed. Bitcoin and Ethereum kept producing blocks. **The custodian failed.** "A custodial balance is a promise, not a coin."

## 9. Multisig [32:52]

**Multisig** = a lock that needs signatures from **several keys, any m of n**. Lecture 6's **P2SH 2-of-3** is one: any two of three keys can spend, and the third can sit in your safe at home.
The real 2-of-3 address from lecture 6 (`3CTkLec3…`) has about **4,000** transactions (slide: 4,134), most likely a company treasury or a service.

## 10. How many keys can you lose? [34:58]

Pause and try it first, he says. For an **m-of-n** lock: **you may lose n − m keys; a thief must steal m.**

| Lock | May lose | Thief needs |
|---|---|---|
| 1 of 1 (a normal wallet) | 0 | 1 (fails at both) |
| 2 of 2 | 0 | 2 |
| **2 of 3** (the classic) | **1** | **2** |
| 3 of 5 | 2 | 3 |

**Family, 3-of-5, three keys at home.** House burns down → 2 keys left, 3 needed, so they **can't spend**. A burglar takes the three home keys → **yes, he can spend**.
Keeping m keys in one place defeats the lock.

## 11. Changing the rules: football with no federation [38:42]

Thousands of referees around the world, each with a printed rulebook, and someone publishes a new edition:

- **Stricter**: "no more than 5 substitutes instead of 7". A game under the new rule is still legal to an old referee, so it's **one game**.
- **Looser**: "goals from your own half count double". Old referees refuse the score, and now referees disagree on who won, so it becomes **two games**.

## 12. What a fork is [41:21]

A **fork** is a change of a blockchain's rules that **every node must choose to accept or not**. There's no federation, and **nobody can force a node to update**:
the rules are whatever the nodes run. A change works only if enough people run it ("declare the chain blue on your own and your update is simply lost").
Volunteers and researchers write the changes as numbered proposals (**BIP** for Bitcoin, **EIP** for Ethereum) and argue for them in public.

## 13. Soft fork [44:32]

Only makes the rules **stricter**. New blocks still obey the old rules, so **nodes that didn't update stay on the same chain**, and you get one chain.
Example you've met: **SegWit** (block 481,824, 24 Aug 2017). Old and SegWit nodes kept working together.

## 14. Hard fork [47:05]

**Loosens** the rules or changes them outright. New blocks are **invalid under the old rules**, so **everyone must update**.

| | Soft fork | Hard fork |
|---|---|---|
| New blocks under old rules | still valid | **invalid** |
| Nodes that didn't update | stay on the same chain | split off |
| Result | one chain | one upgrade if everyone follows, otherwise **two chains with one shared past** |

In his diagram, block 100 is the last one both sides accept. After it the old rules and the new rules each keep their own chain. "That's the one I don't like."

## 15. Bitcoin Cash, 1 August 2017 [49:41]

- One side wanted **bigger blocks**. Both built on block **478,558**, and Bitcoin Cash's block **478,559 was 1,915,175 bytes**, illegal under Bitcoin's **1,000,000-byte** limit.
- The new chain's first block came **about 5 hours** after the last shared one: few miners followed, and blocks stayed as hard to make as before.
- Result: **Bitcoin** (orange) and **Bitcoin Cash** (green). BCH's price and miner count never grew like Bitcoin's.

At the split, **every unspent output existed on both chains** [51:50]:

| Your coins were… | After the split |
|---|---|
| in a **non-custodial** wallet | you hold both: the same key opens the same outputs on each chain |
| at an **exchange** | you get the new coins **only if the exchange decides** to give them to you |

The catch: a signature valid on both chains can be **copied from one to the other** (the replay attack, Part 2).

## 16. The DAO, June 2016 → Ethereum and Ethereum Classic [53:59]

- **The DAO** was an investment fund that was itself a program on Ethereum, holding money from thousands of people. An attacker used a bug to drain **~3.6 million ETH**.
- Two camps: **"fix the theft, the rules exist to serve people"** vs **"code is law: if the rules can be changed after a loss, nothing is certain."**
- Most of the community **hard-forked at block 1,920,000** and moved the funds to a refund program. The rest kept the old rules. Both chains survived:
  **Ethereum** (refunded) and **Ethereum Classic** (where the attacker still has the coins).
- The forking miners wrote `dao-hard-fork` into the block's extra data. As hex it starts `6461 6f2d` = ASCII `dao-`, which you can decode yourself.

| | Ethereum | Ethereum Classic |
|---|---|---|
| Chain ID | 1 | 61 |
| Block gaps | **12 s**, like a clock | random (16, 8, 5, 41 … s) |
| Difficulty | **0**, no longer mined (Part 2) | still mined, ≈ 2.2 × 10¹⁵ |

One parent, two children: the same history until July 2016, then two networks, each with its own block writers, coin and explorers. **Chain IDs** tell them apart.

---

**Next (Part 2):** the replay attack and the chain ID in every signature (v = 35 + 2 × chain ID + 0/1), public / private / permissioned chains, proof of stake and finality, and wallet products.
