# Scaling: Ethereum Beyond One Chain (Part 2)

**Blockchain · Week 13 · 41:36 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%202).txt) · Subtitles: [srt](../../vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%202).srt)
Slides: [pdf](../../slides/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).pdf) · Slide summary: [md](../week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).md) · Part 1: [md](week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%201).md) · Homework 4: [README](../../../homework/hw4/README.md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 16, Part 2: the catch, and what is changing now.** It covers the **bridge** (lock, message, burn, unlock), the **Ronin** hack,
the **four "who is in charge" questions**, **Polygon** as a sidechain, Bitcoin's **Lightning Network**, **smart accounts**, **EIP-7702**,
the **upgrades** read from blocks, the **six questions** before choosing a chain and the five answers (slides pp. 20–29). It ends with
**course announcements**: Quiz 3, Homework 4, Quiz 4, grades, attendance, Term Project II groups and office hours [36:47–41:30].

---

## 🥚 Hidden messages and small print

- **No easter egg.** It picks up exactly where Part 1 stopped: "if it's so cheap, why isn't everyone using these layer 2 chains?" [00:02].
- **Recorded on Sun 12-06** *(my dating)*: "when is the deadline? **today** is the deadline" for the TP2 groups [39:30], and the team poll
  closed Sun 12-06. Quiz 3 opened "three days ago, I guess" (it opened 12-04).
- **Announcements at the end** [37:11–41:30]:
  - **Homework marking**: "I started to check the homeworks now"; marks will go up on eClass.
  - **Quiz 3** "is available… will close on **December 11**". **Homework 4** "will be available on **December 9**… save this in your
    calendars; the instructions will be available when it's open". Then **Quiz 4**: "**this is the last one**" [38:14].
  - **Grades** [38:23]: he's updating the eClass grading so the final grade is calculated automatically; "you can already start looking at your grades".
  - **Attendance** [38:46–39:20]: "not that important in this course this time, you are **300**". Next year he plans to switch on **video-watching
    progress**. "The same rule stands: I'll be using **points from the quiz**, so if you don't reach a certain point, of course **you will fail
    because of the attendance**." That's the syllabus rule: a submitted weekly quiz = attended, and **under 75% is an F**.
  - **Term Project II groups** [39:30–40:50]: the poll closes today. About **28 students** haven't joined a group; he'll add them to
    **randomly generated groups or to groups with fewer students** (the handout: "teams under 6 get random members"). **You can't submit until he
    sets up the groups**, and only group members can submit. Then he'll share a **timetable to pick presentation slots** (the handout: on
    eClass Fri 12-18; presentations 21–27 Dec).
  - **Office hours** [41:09]: **Saturdays 10–11, online**. Send him a message to book. Otherwise use the Q&A section.
- **Quiz/homework hints:**
  - The four questions [08:10] are **Homework 4's A.5 (3)** ("name two of the lecture's four 'who is in charge' questions and what each answer
    costs an optimistic-rollup user"). The bridge story [00:46–04:08] is **A.5 (1)** and the sequencer is **A.5 (2)**.
  - "**Which row would you worry about most if you kept savings there?**" [08:05]: a likely open question.
  - "**Read what you are signing**" [30:34], now with EIP-7702 as the reason.
- **A penalty for losing your key** [21:46–22:03]: "some students already lost their wallet… in that case you will have a **penalty in the
  course**". Your registered address carries HW2, TP I, HW3 and HW4, so guard the twelve words.
- **The AI aside, corrected** [20:57–21:06]: in Part 1 he said AI can break elliptic curves and RSA. Here: "not the AI but **quantum machines**
  eventually, but we don't know many things yet." The quantum version is the standard worry.
- **Market check** [19:43–20:27]: "let me check the market right now… it's starting to go up… morning was really strange", but "look at the drop"
  over one month ("almost 50%", in his words). Not checked here.
- **Personal**: Amazon asks him for his last three purchases when he forgets something (his picture for social recovery) [25:22]. "Look guys,
  it's all about coding, that's why this course is amazing" [25:40].
- ⚠️ **Misstatements and loose numbers** (checked against the slides and the slide summary):
  - **Ronin** [06:32]: "they stole **25 million of USDC** in just two transactions". That's the smaller part. The slide says **173,600 ETH and
    25.5 million USDC**, about **$620 million**. (The two transactions, the six days, Lazarus and the full refund are right.)
  - **Arbitrum "has almost 1 million"** ETH locked [04:14]. The slide says **766,615 ETH**. Base's "1 million" (1,023,736) and OP Mainnet's
    "more than 177,000" (177,597) are right.
  - **"A true layer 2… always sends cryptographic proofs, validity proofs back to Ethereum"** [10:22]. Only a **ZK** rollup sends validity
    proofs. An **optimistic** rollup (Base, Arbitrum, OP Mainnet) posts its data and relies on **fraud proofs** during the challenge period
    (Part 1 §6). A rollup is run by a **sequencer**, not "layer 2 validators".
  - **Lightning "proposed in 2005"** [18:30]. The slide says **February 2015** (Poon and Dryja). "**Tens of thousands of nodes**" [18:37]: the slide
    says **16,237** nodes and 32,676 channels. His **~3,800 BTC** locked is right (3,794).
  - **Six questions, transfer cost** [35:04]: "Ethereum has **one cent**… the sidechain is **even less** than OP Mainnet". The slide says
    Ethereum **$0.099** (about **10 cents**), OP Mainnet **$0.000062** and Polygon **$0.00050**. The sidechain is **8× dearer** than OP Mainnet, not cheaper.
  - **"Two out of two, three out of two"** multisig [35:56]. An m-of-n multisig needs m ≤ n. He means things like **2-of-3**.
  - **Fusaka** [33:23–33:56]: "the nodes only have to hold part of each **block**, which allows them to increase the block capacity from 15
    to 21". It's part of each **blob**, and 15 → 21 is the **blob cap per block** (15 from 9 Dec 2025, 21 from 7 Jan 2026).
  - **Pectra "just increased the gas limit"** [32:47]. On the slide's table the limit was 30M at Dencun and 36M by Pectra's block, so he's broadly right.
    The scaling change was **6 → 9 blobs**, plus EIP-7702.
  - **"People are actually most of the time using side chains"** [19:24]. His own Part 1 numbers (p. 17) put the **rollups** ahead: Base 140 TPS,
    the sidechain Polygon 53.
  - **Lightning "the only time we touch the main blockchain"** [15:56] is said about opening. Closing is a second on-chain transaction, as he
    then says himself: "**two transactions** on the chain, any number of payments between them".

### For Homework 4 and Term Project II: what this part gives you

- **HW4 A.2 is the bridge in this lecture.** You send 0.001 Sepolia ETH to the bridge contract (**lock**), a **message** goes to OP Sepolia,
  and the same amount appears **at the same address** there (your OP explorer's *Internal txns*). "**Nothing actually travels**… every ETH
  on layer 2 is just a promise that one ETH is locked in the contract on the real Ethereum… it's a **receipt**" [03:08–03:48].
- **HW4 A.5, model lines from his words:**
  - (1) Where is the 0.001 ETH? **Locked in the bridge contract on Sepolia.** To spend it on Sepolia again: **burn** the L2 copy, a message
    goes back, the bridge **unlocks**, after the **7-day** challenge period on an optimistic rollup [02:02, 09:26].
  - (2) Who ordered your deploy/store? **The one sequencer** ("one address in charge"). Sepolia learns of them from its **batches** (blobs) [08:29].
  - (3) Two of the four questions and their cost: **who orders?** → it "can delay or reorder you"; **who can replace the contracts?** → a
    **2-of-2 multisig** behind a proxy; **how long to leave?** → **7 days**; **where is the data?** → blobs, ~18 days, then "somebody else
    must have the copy, otherwise the history of your transactions is lost" [09:49].
- **TP2's Q5 "who can stop or change it?"** gets a chain-level layer here: on Ethereum "nobody, just an upgrade where everybody agrees"; on
  OP Mainnet a 2-of-2 multisig; on a sidechain "its own validators and developers" [35:30–36:13].
- **"For your project… if it ever holds real value, the six [questions] decide where it should live"** [34:46]. "Where would you put
  ClassVote and the savings fund?" The project itself stays on **Sepolia** (Part 1).

## 1. The bridge: the door between chains [00:46]

A **bridge** moves your money from one blockchain to another, e.g. from Ethereum down to Base or Arbitrum to pay cheaper fees.

| Step | Going over | Coming back |
|---|---|---|
| 1 | **Lock**: send 1 ETH to the bridge contract on Ethereum, "like a **safe deposit box**"; you can no longer use it there | **Burn**: send the L2 ETH into the bridge contract there, where it's destroyed |
| 2 | **Message** to the layer 2: "I just locked 1 ETH, please give this user 1 ETH on your side" | **Message** back to Ethereum |
| 3 | The layer 2 creates (or unlocks from its pool) 1 ETH at **your same address** | The original contract **unlocks** your 1 ETH |

- **"Nothing actually travels"** [03:08]: two books kept in step, and only **messages** move. ETH on Base or Arbitrum is **a receipt**: it has value
  only because everyone trusts the real coin is locked.
- **Locked, checked "three days ago"** [04:08]: Base **1,023,736 ETH**, Arbitrum One **766,615** (⚠️ he says "almost 1 million"), OP Mainnet **177,597**.
  "You can trade billions of dollars on Base, but the actual backing money is sitting in the Ethereum chain."
  *(This also corrects Part 1, where he called Base's locked ETH a "security deposit".)*

## 2. War story: the Ronin bridge, March 2022 [05:04]

- **Axie Infinity** (the NFT-creature game he mentioned before) runs on its own chain, **Ronin**. Players move ETH and dollars over a bridge.
- The bridge **pays out when its guards say so**. The guards are **validators/signers**: off-chain, and together a **single point of failure**.
  "Whoever takes over the guards takes everything locked in the bridge." The same lesson as the security lecture: you are trusting them.
- **23 March 2022**: thieves broke into the network that guards the bridge. "If I'm not mistaken… the attackers just **stole the keys**" of the
  multisig [07:23]. **Two transactions**, noticed **six days** later, the **Lazarus Group** (state-sponsored) [06:44]. The players were **paid
  back in full** with newly raised money. (⚠️ Haul: **173,600 ETH + 25.5 M USDC ≈ $620 M**, not just the USDC.)
- **"A bridge is only as safe as its guards."**

## 3. Who is in charge of a layer 2? Four questions [08:05]

"Faster and cheaper, but for a reason: there is something you are sacrificing." It's the **trilemma** again: **one computer orders the
transactions and few people can change the rules**. "**Which row would you worry about most if you kept savings there?**"

| Question | OP Mainnet | What it means |
|---|---|---|
| who orders the transactions? | **one sequencer**: "every batch in our six minutes came from this one address" | it **can delay or reorder** you, like a block builder |
| who can replace the contracts? | one address: a **2-of-2 multisig** | a **proxy with an admin** (security lecture); "this was also the problem in the Axie" case |
| how long to take money out? | **at least 7 days** | the **challenge period** (a ZK rollup uses "a different algorithm") |
| where is the data? | in **blobs**, kept **18 days** | then "somebody else must have the copy", or the history is lost |

**"Ask who orders, who upgrades, how to leave, and where the data is."**

## 4. Polygon: a sidechain, not a rollup [10:22]

- A true layer 2 relies on Ethereum for safety: if it tries to steal, **Ethereum steps in**. A **sidechain** is a separate chain beside
  Ethereum whose **safety comes from its own validators**, with its own coin (**POL**) and its own economic security.
- "**If Polygon's validators all decided to steal the money, they can actually do it. Ethereum cannot do anything**" [10:38].
- Its bridge is **two-way**: lock on the main chain, a proof is sent, you get tokens on the sidechain. But **Ethereum never verifies Polygon's
  transactions**. "It's just a vault on the main chain and a separate parallel chain."
- Cheap and fast: **53 TPS**, a block every **1.5 s**, running since **2020**. "**Layer 2 is just a marketing word**" here. "Read all the specifications."

## 5. Bitcoin's answer: the Lightning Network [14:08]

- Bitcoin is very secure but very slow, about **7 TPS**. Its scaling answer is the **payment channel**.
- **His analogy** [15:04]: a **kids' playground** sells you coins once with your card. You play any game with the coins, and settle at the end.
  (Or a bar tab. "I don't want to tell you about casinos.")
- **How it works** [15:56–17:30]:
  1. **Open**: one transaction on Bitcoin locks, say, **10 BTC** in a **2-of-2 multisig** "joint digital safe" that needs both signatures.
  2. **Pay off-chain**: each payment is a **signed note** of the split: "nine are mine, one is yours", then "eight mine, two yours"… 10 or
     **10,000 times a day**, instant and almost free, because nothing goes to the chain and no electricity is burned.
  3. **Close**: broadcast one final transaction. The chain pays out by **the last signed note**.
- **Two on-chain transactions, unlimited payments between them.** Channels link into a web, so **you can pay Bob through a friend**
  even without a direct channel with Bob [18:13].
- Real: proposed by Poon and Dryja (⚠️ 2015, not "2005"), ~**3,800 BTC** locked (slide 3,794).

## 6. Smart accounts: an account with rules [19:30]

- **The plain account we used all year** [21:42]: one private key, "**security is all or nothing**". Lose the twelve words, or get phished,
  and it's gone forever: "**no undo button, no customer service**… one key that rules them all".
- **Smart account** = a smart contract that acts as your wallet, so its **behaviour is a program**:

| Plain account | Smart account | His example |
|---|---|---|
| approve, then swap: two transactions, two fees; "if one fails you are stuck" | **batch** them: one transaction, all or nothing | [23:02] |
| you must hold ETH for gas | **someone else pays your gas** (a dApp sponsors it) | "like asking your friend to pay in Click"; received only USDC? you can still move it [23:44] |
| one key signs any amount | **rules by amount** | phone fingerprint for the daily coffee (the audio sounds like up to "$550"); **$10,000 needs a second hardware key** [24:26] |
| key lost = money lost | **social recovery** | lose the phone and **three best friends vote** to set a new key [25:11]; cf. the man who threw away a hard drive with his keys |
| twelve words on paper | **passkeys**: the phone's fingerprint reader | "just like Apple Pay" [26:04] |

**"An account can be a program too"**: from a dumb, fragile system to programmable, user-friendly wallets.

## 7. EIP-7702: your old address learns new tricks [26:33]

- Do you have to abandon your MetaMask address to get these features? **No.** Since **Pectra (2025)**, an ordinary account can point to a program.
  **The address and the private key stay exactly the same.**
- "Until now an ordinary account had no code" (what we learned). Now it may hold **exactly 23 bytes**: a pointer, `0xef0100` + the program's
  address, saying "this contract manages my rules" [28:15].
- **Read from the chain** [28:51]: **71** such transactions in **30 blocks (6 min)**. One account (0x6000…9898) has a 23-byte code pointing to a
  program of **3,318 bytes** ("over 3,000").
- **The danger** [29:52]: scammers no longer need your seed phrase. "If you sign it without reading, you are essentially **giving the whole
  account to this malicious program**." **"Never just click confirm without knowing what permissions you are giving."**

## 8. Upgrades: don't trust announcements, read the chain [31:00]

- "How do you know if it's live or just hype, like NFTs?" **Don't read the press release; open the block.** The **block header** shows which rules
  are in force. "If it's not there, it's not real" [31:27–31:54].
- "This course is not about Ethereum", so only the recent ones:

| Upgrade | What he says it brought |
|---|---|
| **Dencun** (2024) | **blobs**, up to **6** per block |
| **Pectra** (~14 months later, 7 May 2025) | a bigger gas limit, up to **9** blobs, **EIP-7702** |
| **Fusaka** (Dec 2025) | the **60M gas limit**; nodes hold only **part of each blob**, so the blob cap rose (15, then **21**) |
| today | **10.9 blobs** per block on average: "the network is very actively using this space" |
| **Glamsterdam** | coming |

## 9. Before you choose a chain: six questions [34:46]

"If it ever holds real value, the six decide where it should live. **Where would you put ClassVote and the savings fund?**"

| Question | Ethereum | Rollup (OP Mainnet) | Sidechain (Polygon) |
|---|---|---|---|
| transfer cost | **$0.099** (⚠️ he says "one cent") | $0.000062 | $0.00050 (⚠️ he says less than OP) |
| time to a block | 12 s: "are you paying for a coffee, or buying a house, which can wait 12 seconds?" | 2.0 s | 1.5 s |
| who orders | whoever assembles the block | one sequencer | its own validators, "who can go crazy and steal the money" |
| who changes the rules | nobody alone: an upgrade everybody agrees on | a 2-of-2 multisig | its validators and developers |
| getting money out | already there | bridge, 7 days | bridge, guarded by its validators |
| same contract? | yes | yes | yes |

## 10. The five answers [36:24]

"The block cannot simply grow; tell a rollup from a sidechain; read a chain's fee and speed from its own node; and ask the four questions."
(1) **why one chain isn't enough**, (2) **what layer 2 is**, (3) **which exist**, (4) **what's the catch**. *(The fifth on p. 29 is what's changing:
accounts that run code, and more blobs each year.)* Then the announcements (see small print).

---

**Back to [Part 1](week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%201).md)**: TPS by hand, the trilemma, rollups, the ZK cave, blobs,
the eight chains measured and your dApp priced on four chains. **Next:** Homework 4 (OP Sepolia, two bills) and Quiz 4, the last quiz.
