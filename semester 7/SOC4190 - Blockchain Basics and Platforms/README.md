# Blockchain Basics and Platforms

**Instructor:** Jalolliddin Yusupov (j.yusupov@inha.uz) · **Mode:** online, asynchronous
**eClass course id:** `2635`

---

## Material by week

Every week's VODs and slides are summarised in `lectures/`. The `.mp4` files are git-ignored; the
transcripts (`.txt`/`.srt`) and summaries (`.md`) are tracked. The course has **no progress-tracked
activities**, so VOD windows don't affect attendance. The **weekly quiz** does.

### Weeks 13–15: scaling · Quiz 3 (4%) · Homework 4 (5%) · Quiz 4 (3%)

Lecture 16 on layer 2s: why one block can't hold the world, rollups (optimistic vs ZK), blobs, eight chains measured, bridges
and the Ronin hack, smart accounts and EIP-7702. **Quiz 3** (week 13) is calculations on this deck. **[Homework 4](homework/hw4/README.md)**
(week 14) bridges 0.001 test ETH to **OP Sepolia** and redeploys your Term Project I `Storage` there. **Quiz 4** (week 15) is "the last quiz".

| Item | Length | Notes |
|---|---|---|
| [QUIZ] 3 Week 13 - 4% (quiz 74438) | 1 h, 1 attempt | 🆕 **Opened 12-04 10:00, closes Fri 12-11 23:59.** "New exercises and calculations", not slide look-ups. Answers: a dot for decimals, no commas or spaces (`1904.762`, `800000`). Quiz drill at the end of the [summary](lectures/summaries/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).md) |
| [SLIDE] Scaling: Ethereum Beyond One Chain (ubfile 74577) | 30 pp | 🆕 Lecture 16. **Downloadable**: [pdf](lectures/slides/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).pdf) · [summary](lectures/summaries/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).md). TPS arithmetic, trilemma, rollups, ZK proofs (the cave), blobs, eight chains' speed and fees, pricing a dApp on four chains, bridges, Ronin, the four "who is in charge" questions, Polygon, Lightning, smart accounts, EIP-7702, upgrades |
| [VIDEO] Scaling (PART 1) (VOD 74578) | 51:31 | 🆕 Uploaded 12-04. [summary](lectures/summaries/vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%201).md): CryptoKitties and the 60M gas limit, TPS by hand, trilemma, rollup and sequencer, optimistic vs ZK, the ZK cave ("I will ask this algorithm definitely": (1/2)ⁿ), blobs and 18-day retention, eight chains, Base close-up, fees measured, a dApp priced on four chains. Pages 1–19, stops at bridges. The TPS table is "some exercise in the quiz or homework"; "two bills in one" is Homework 4 Part B. ⚠️ Several of his spoken numbers are off (blob price, 8-billion-people TPS, retention); the summary corrects them |
| [VIDEO] Scaling (PART 2) (VOD 74683) | 41:36 | 🆕 Uploaded 12-06. [summary](lectures/summaries/vod/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(Part%202).md): the bridge (lock, message, burn, unlock), Ronin, the four "who is in charge" questions (= Homework 4 A.5), Polygon as a sidechain, Lightning channels, smart accounts, EIP-7702, upgrades read from blocks. **Announcements at the end**: attendance = quiz points, under 75% is an F; about 28 students without a Term Project II team go into random or small groups, and nobody can submit until he sets the groups up, then a slot timetable follows; **office hours Saturday 10–11, online**; losing your wallet key costs a penalty. ⚠️ Spoken slips (Lightning "2005" is 2015, Ronin's loss, a "3-of-2" multisig) corrected in the summary |
| [SLIDE] Platforms and Applications: Who Else Uses a Blockchain? (ubfile 74950) | 37 pp | 🆕 Week 14, Lecture 17, posted 12-13. **Downloadable**: [pdf](lectures/slides/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).pdf) · [summary](lectures/summaries/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).md) with a quiz drill. Six-question "do you need a blockchain" test, public vs consortium vs private, pBFT (3f+1) and Raft, Hyperledger Fabric, dead and living projects (TradeLens, CHESS, Walmart Canada), stablecoins and the new rules, other public chains, IPFS. ⚠️ The p. 18 "how many liars" table disagrees with its own formula twice; the summary flags it |
| [VIDEO] Platforms and Applications (Part 1) (VOD 75034) | 1:02:46 | 🆕 Uploaded 12-13. [summary](lectures/summaries/vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).md): Lecture 17, pages 1–17: iced-tea company, the six-question test, consortium chains, pBFT, Raft with a live demo, Raft vs pBFT. Flags: a Raft leader-election exercise ("get ready") and the ⅔ supermajority formula. **Announcements at the end**: no messages about teams ("your part is enough"); he has a dashboard of every student's quiz times, and those who scored 100 in 1–11 minutes are "potential targets" for questions in the Term Project II call |
| [VIDEO] Platforms and Applications (Part 2) (VOD 75035) | 42:56 | 🆕 Uploaded 12-13. [summary](lectures/summaries/vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).md): pages 18–36: the n ≥ 3f + 1 exercise ("just apply the formula"), Hyperledger Fabric, dead projects, stablecoins and their laws, other chains, IPFS. **Term Project II: in your 10 minutes he will ask why your idea needs a blockchain; answer with the six questions.** ⚠️ Many spoken slips (Bored Ape bytes, the stablecoin drop, IPFS called a blockchain) corrected in the summary |
| [HOMEWORK] Assignment 4 (assign 74440) | 5% | 🆕 Week-14 section, assigned 12-09, **due Wed 12-16 23:55**. Brief: [homework/hw4](homework/hw4/README.md). Needs **≥ 0.005 Sepolia ETH**. B.2 is handwritten |
| [QUIZ] 4 Week 15 - 3% (quiz 74441) | 1 h, 1 attempt | 🆕 "Last quiz". **Opens Wed 12-16 10:00, closes Wed 12-23 23:59** |
| Quiz 3 URL (url 74439) · Homework 4 URL (url 74864) | — | 🆕 *Course Summary* links to the two items above. The HW3 link, the team poll and the "Chat for Team Discussions" are gone from there |

### Week 12: dApps and DeFi · Term Project II (25%, replaces the final)

**[Term Project II](homework/term-project-2/README.md)** (posted 11-29): a team picks one real problem at INHA or in
Uzbekistan, deploys a small contract of its own on Sepolia, every member sends a transaction to it, and the team
presents live online in 10 minutes. **Files due Sun 12-20 23:55, presentations 21–27 Dec.** Teams come from the
week-11 poll (closes Sun 12-06).

| Item | Length | Notes |
|---|---|---|
| SOC4190 Term Project 2 (assign 74327) | 25% | 🆕 Handout, sheet template, `team.csv` example and four starters (ClassVote / ClassFund / ClassToken / ClassTicket) mirrored to [homework/term-project-2](homework/term-project-2/README.md), brief written. A member with **no own transaction** on the contract, or **absent / camera off** in the call, gets **zero** |
| Term Project II (url 74328) | — | 🆕 *Course Summary* section at the top; just links the assignment, "Deadline: December 20" |
| [VIDEO] dApps and DeFi (PART II) (VOD 74319) | 57:11 | 🆕 Uploaded 11-29. [summary](lectures/summaries/vod/week12%20-%20dApps%20and%20DeFi%20(Part%202).md): Lido, NFTs, DAOs, **ClassVote / ClassFund / ClassTicket with code, test runs and each one's weak spot**, sandwich attacks, and **the six questions worked for all three starters** (model answers for Term Project II). Recorded before the handout: he also announces a **quiz** on this material |
| [SLIDE] dApps and DeFi (ubfile 74307) | pdf | 🆕 Lecture 15. **Downloadable**: [pdf](lectures/slides/week12%20-%20dApps%20and%20DeFi%20(slides).pdf) · [summary](lectures/summaries/week12%20-%20dApps%20and%20DeFi%20(slides).md). dApp = website + contract and the five-step, two-signature flow; DeFi by example: Uniswap pool 1 and **x·y = k worked by hand**, Aave loans and liquidations, oracles and flash loans, DAI, Lido; NFTs, DAOs; ClassVote / ClassFund / ClassTicket code and runs; sandwich attacks, off-switches. ⚠️ p. 10's 16,929.35 uses the unrounded price; p. 9's "k must never change" ignores the 0.3% fee (k grows); p. 17 oversells DAOs as unstoppable; p. 21's ClassFund has no deadline and no automatic refund. No code file was posted; the contracts are copied from the slide images into the summary |
| [VIDEO] dApps and DeFi (VOD 74308) | 1:10:13 | Part 1: [summary](lectures/summaries/vod/week12%20-%20dApps%20and%20DeFi.md): DeFi vs a bank, the dApp as door + machine, Uniswap and x·y = k by hand, Aave, oracles, flash loans, liquidation, DAI. Stops at Lido |

### Week 11: security · Homework 3 (10%) · Term Project II teams

The robbery lecture the Tokens deck promised: **ClassBank** emptied by a **Thief** contract in one transaction
(reentrancy), then repaired by moving one line. **[Homework 3](homework/hw3/README.md)** (posted 11-22, due
**Sun 11-29 23:55**) is built on this deck (Part B) and the week-10 Tokens deck (Part A: deploy your own ERC-20 on Sepolia).

| Item | Length | Notes |
|---|---|---|
| [SLIDE] Security: How Contracts Get Robbed (ubfile 73944) | 24 pp | Lecture 14. **Downloadable**: [pdf](lectures/slides/week11%20-%20Security%20-%20How%20Contracts%20Get%20Robbed%20(slides).pdf) · [summary](lectures/summaries/week11%20-%20Security%20-%20How%20Contracts%20Get%20Robbed%20(slides).md). ClassBank robbed by the Thief call by call (reentrancy), the DAO hack (2016), the check → write → pay fix; overflow, Panic 0x11 and the BeautyChain hack (2018); five defences; the Bybit hack (2025): send vs approve vs sign/permit, six wallet habits; proxies (USDC's admin can change its code). ⚠️ p. 2 still has the Tokens deck's title; p. 15 calls 250 − 1,000 an "overflow" (strictly an underflow) and BEC's bug was a multiplication |
| [CODE] Security (ubfile 73974) | 3 files | [`resources/week11 - Security source/`](resources/week11%20-%20Security%20source/): `L14_1_ClassBank.sol`, `L14_2_ClassBankFixed.sol`, `L14_3_Thief.sol` |
| [VIDEO] Security: How Contracts Get Robbed (VOD 73981) | 1:09:59 | [summary](lectures/summaries/vod/week11%20-%20Security%20-%20How%20Contracts%20Get%20Robbed.md): ClassBank and the Thief call by call, the one-line repair, overflow, Bybit, proxies. Opens with the first **Term Project II** announcement (replaces the final, 36 teams, each member questioned on their part) |
| [HOMEWORK] Assignment 3 (assign 73929) | 10% | 🆕 Brief: [homework/hw3](homework/hw3/README.md). Part A needs **≥ 0.02 Sepolia ETH**, so check the faucet early. B.4 is handwritten |
| [Term Project II] Team Formation Poll (choice 73942) | — | 🆕 **Pick a team by Sun 12-06.** Teams of **6–8**; 36 slots. No team by the deadline = random assignment, and teams under 6 get random members added. Changeable until then. Guidelines "soon". Linked from the top of the page as *Team Poll URL* (73982); *Homework 3 URL* (73930) links the assignment |
| Chat for Team Discussions (ubchat 73975) | — | Top of the page, "For testing" |

The week-10 **[CODE] Tokens** file (ubfile 73973, posted with this week's material) is the lecture's ClassCoin →
ClassToken series: [`resources/week10 - Tokens source/`](resources/week10%20-%20Tokens%20source/) (`L11_1` … `L11_7`).
Two old top-of-page links were removed: the *Term Project I* URL (73311) and the week-7 games file (72944,
still mirrored in `resources/week07 - games`).

### Week 10: validators and tokens

Two decks, each with its own video. The Tokens deck ends by announcing **the security lecture** next: how token
contracts get robbed, and how to defend them.

| Item | Length | Notes |
|---|---|---|
| [SLIDE] Ethereum Validators (ubfile 73658) | 28 pp | Deck dated 11-14; its title page reads "One Transaction, Three Questions". **Downloadable**: [pdf](lectures/slides/week10%20-%20Ethereum%20Validators%20(slides).pdf) · [summary](lectures/summaries/week10%20-%20Ethereum%20Validators%20(slides).md). EVM, opcodes, gas as the alarm clock, memory vs storage; stake, validators, 12 s slots, epochs, votes, slashing, finality, the Merge; EIPs, clients, upgrades (London, Paris, Shanghai, Osaka, Glamsterdam) |
| [VIDEO] Ethereum Validators (VOD 73659) | 1:11:54 | [summary](lectures/summaries/vod/week10%20-%20Ethereum%20Validators.md): the EVM and gas, memory vs storage, staking, slots and epochs, slashing, EIPs and upgrades. ⚠️ **No sound for ~12 min (44:44–56:44)**; that part is filled in from the slides |
| [SLIDE] Tokens: Money Made of Code (ubfile 73706) | 26 pp | Deck dated 11-15. **Downloadable**: [pdf](lectures/slides/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code%20(slides).pdf) · [summary](lectures/summaries/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code%20(slides).md). A token is a mapping in one contract (ClassCoin), `require`, events and log topics, ERC-20's nine names, decimals, OpenZeppelin, `approve`/`transferFrom` and unlimited approvals, stablecoins (USDT, USDC, DAI, UST), what USDT's owner can freeze, real-world assets, ERC-721 and ENS |
| [VIDEO] Tokens: Money Made of Code (VOD 73709) | 1:12:44 | [summary](lectures/summaries/vod/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code.md): ClassCoin → ClassToken step by step (L11_x), `require`/`event`, log topics, ERC-20 and approve/transferFrom, stablecoins, ERC-721 |

### Week 9: Ethereum, gas and the Remix demo · Term Project I (25%)

The start of the smart-contract half. **[Term Project I](homework/term-project-1/README.md)** (posted 11-09, due
**Wed 11-18 23:55**) is built on these three decks: the Gas deck for Part B, the Remix deck for Parts A and C. The Gas and
Remix summaries point out the pages the project cites.

| Item | Length | Notes |
|---|---|---|
| [SLIDE] Ethereum Introduction (ubfile 73239) | 13 pp | Deck dated 11-07; title page "Where It Came From, and What It Is". **Downloadable**: [pdf](lectures/slides/week09%20-%20Ethereum%20Introduction%20(slides).pdf) · [summary](lectures/summaries/week09%20-%20Ethereum%20Introduction%20(slides).md). Why stop at coins, Script's four limits, smart contracts, Vitalik Buterin, block 0 (30 Jul 2015), four things called Ethereum, Bitcoin vs Ethereum |
| [SLIDE] Ethereum: Gas, Wei, Fees (ubfile 73262) | 25 pp | Deck dated 11-08; title page "Ethereum, Part 2" (Term Project I calls it Lecture 10). **Downloadable**: [pdf](lectures/slides/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(slides).pdf) · [summary](lectures/summaries/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(slides).md). State and accounts (120 bytes), state root and trie, EOA vs contract, the account nonce, stuck transactions, gas, wei and gwei, the 21,000 vs 204,600 puzzle (EIP-8037 on Sepolia), gas limit, base fee, tip, burnt, savings, EIP-1559, issuance |
| [SLIDE] Demo: Remix (ubfile 73302) | 14 pp | Deck dated 11-08; title page "Ethereum, Part 2: Remix DEMO" (Term Project I's Lecture 11). **Downloadable**: [pdf](lectures/slides/week09%20-%20Demo%20-%20Remix%20(slides).pdf) · [summary](lectures/summaries/week09%20-%20Demo%20-%20Remix%20(slides).md). `Storage.sol` written, compiled, deployed, `store(42)` (a transaction, 43,718 gas) and `retrieve` (a call, free); Remix VM vs Sepolia |
| [VIDEO] *Ethereum Introduction (PART 1)* (VOD 73240) · *Ethereum: Gas, Wei, Fees (PART 2)* (VOD 73265) · *Remix DEMO* (VOD 73303) | 31:16 · 1:16:18 · 22:03 | Part 1: [summary](lectures/summaries/vod/week09%20-%20Ethereum%20Introduction%20(Part%201).md): why stop at coins, Script's limits, smart contracts, Vitalik, Turing-complete (*"this is what you have to know"*), Bitcoin vs Ethereum. Part 2: [summary](lectures/summaries/vod/week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).md): accounts vs UTXOs, gas/wei/gwei, base fee + tip + burn (EIP-1559) worked in wei; the video cuts off at 76:18, before slide pp. 22–24. Demo: [summary](lectures/summaries/vod/week09%20-%20Remix%20DEMO.md): write, compile, deploy, store, retrieve, and transaction vs call (*"a very, very important idea"*) |

### Week 8: wallets, forks and types of blockchain

The last lecture of the Bitcoin half: smart contracts are weeks 9–11. There's no quiz in this section so far, and
**Term Project I hasn't been posted** (the syllabus says it's announced in week 8; eClass has only its grade item).
*(It was posted on 11-09; see week 9.)*

| Item | Length | Notes |
|---|---|---|
| [SLIDE] Wallets, Forks and Types of Blockchain v2.0 (ubfile 72984) | 28 pp | 🆕 10-31. **Downloadable**: [pdf](lectures/slides/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(slides).pdf) · [summary](lectures/summaries/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(slides).md). Hot/cold, custodial, multisig, soft and hard forks, Bitcoin Cash, the DAO, replay attacks and chain ID, public/private/permissioned, proof of stake, finality. Demo: [sandbox.eth.build](https://sandbox.eth.build) |
| [VIDEO] Wallets, Forks and Types of Blockchain, Parts 1 and 2 (VOD 72985, 72990) | 1:00:05 + 36:21 | Part 1: [summary](lectures/summaries/vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).md) · [transcript](lectures/vod/week08%20-%20Wallets,%20Forks%20and%20Types%20of%20Blockchain%20(Part%201).txt): hot vs cold, custodial vs not (FTX), multisig, soft vs hard forks, Bitcoin Cash, the DAO → ETH/ETC. Part 2: transcribing |

### Week 7: mining, plus four practice games · Homework 2 (5%)

| Item | Length | Notes |
|---|---|---|
| [SLIDE] Mining: Who Writes the Block (ubfile 72902) | 28 pp | **Downloadable**: [pdf](lectures/slides/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(slides).pdf) · [summary](lectures/summaries/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(slides).md). Proof of work, target and bits, nonce, difficulty, hashrate, coinbase, subsidy and halving, difficulty adjustment, pools, orphans, confirmations, 51% attack |
| [VIDEO] Mining: Who Writes the Block, Parts 1 and 2 (VOD 72903, 72908) | 54:53 + 52:19 | Part 1: [summary](lectures/summaries/vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%201).md) (proof of work, target vs hash, nonces, difficulty) · Part 2: [summary](lectures/summaries/vod/week07%20-%20Mining%20-%20Who%20Writes%20the%20Block%20(Part%202).md) (coinbase and halving, difficulty adjustment, pools, orphans, 51% attacks). Transcripts in `lectures/vod/` |
| [SOURCE FILES] Mining (ubfile 72937) | 1 KB | 🆕 10-25. [`resources/week07 - Mining source/`](resources/week07%20-%20Mining%20source/README.md): `pow.py` (find a nonce by brute force) and `blockhash.py` on a real header |
| [HOMEWORK] Assignment 2 (assign 72938) | 5% | 🆕 10-25, **due Mon 11-09 23:55**. Brief: [homework/hw2](homework/hw2/README.md). Sepolia transactions, reading and hand-decoding Bitcoin transactions, mining by hand. **Task 2.6 needs screenshots at three times of one day, and 3.5 needs two looks 30 min apart**, so start those early |

The **HTML practice games** he promised in the week-6 Part 2 video. Each is an eClass page with the game embedded
inline; saved here, they run offline in any browser. There's no score submission, so they're **practice, not
graded**, and good quiz prep. All use the real payment `d9f91d3f…6dd6` from Slide 6.

| Mod | Game | Local file | What you do |
|---|---|---|---|
| 72664 | Lock & Key | [game1](resources/week07%20-%20games/game1-lock-and-key.html) | Step a P2PKH lock on the stack, one opcode at a time (also wrong keys and a 2-of-3 P2SH) |
| 72665 | The Byte Detective | [game2](resources/week07%20-%20games/game2-byte-detective.html) | Read the 225-byte payment field by field (little-endian), then compute its txid |
| 72666 | The Shapeshifter | [game3](resources/week07%20-%20games/game3-shapeshifter.html) | Transaction malleability, Mt. Gox, and how SegWit fixes it |
| 72667 | The Block Packer | [game4](resources/week07%20-%20games/game4-block-packer.html) | Weight units, vbytes, fee rate, mempool, picking a fee for the next block |

### Week 6: Bitcoin transactions · Quiz 2 (2%)

| Item | Length | Notes |
|---|---|---|
| [VIDEO] Bitcoin Transactions, Part 1 | 50:06 | UTXO, change, fee (not written anywhere), the 225-byte layout, little-endian, txid · [summary](lectures/summaries/vod/week06%20-%20Bitcoin%20Transactions%20(Part%201).md) |
| [VIDEO] Bitcoin Transactions, Part 2 (VOD 72467) | 57:22 | Locks: Script, P2PKH, P2SH, malleability/Mt. Gox, SegWit, vbytes and fee rate · [summary](lectures/summaries/vod/week06%20-%20Bitcoin%20Transactions%20(Part%202).md) |
| [SLIDE] Bitcoin Transactions | — | **Downloadable**: [pdf](lectures/slides/week06%20-%20Bitcoin%20Transactions%20(slides).pdf) · [summary](lectures/summaries/week06%20-%20Bitcoin%20Transactions%20(slides).md) |
| [SOURCE FILES] Bitcoin Transactions (ubfile 72468) | 1 KB | [`resources/week06 - Bitcoin Transactions source/`](resources/week06%20-%20Bitcoin%20Transactions%20source/README.md): two raw tx hex files + `txid.py`, which shows that one changed byte gives an unrelated txid |
| [QUIZ] 2 Week 6 | 1 h | [Quiz 72454](https://eclass.inha.ac.kr/mod/quiz/view.php?id=72454), open 10-18 → **10-25 23:59**, 1 attempt, timer starts when you begin. **Have a calculator ready.** It's week 6's attendance |

### Week 5: wallets and addresses

| Item | Length | Notes |
|---|---|---|
| [VIDEO] Wallets, Addresses and the First Transaction, Part 1 | 55:56 | Slides 72103 are **view-only**. The wallet onboarding the syllabus promised for week 3 |
| [VIDEO] Wallets, Addresses and the First Transaction, Part 2 | 27:58 | The section also has a "Demo Session" label |

### Week 4: Bitcoin blocks and cryptography · Homework 1 (5%)

| Lecture | Length | Summary | HW 1 parts |
|---|---|---|---|
| Bitcoin: Where It Came From, and What a Block Is | 1:04:15 | [md](lectures/summaries/vod/week04%20-%20Bitcoin%20-%20Where%20It%20Came%20From,%20and%20What%20a%20Block%20Is.md) | Part 2 |
| Cryptography for Blockchains | 59:32 | [md](lectures/summaries/vod/week04%20-%20Cryptography%20for%20Blockchains.md) | Parts 3, 4, 5 |

[Homework 1](homework/hw1/README.md) (5%) was due 2026-10-18 23:55: five parts, mostly handwritten, plus
screenshots of your own Bitcoin block and a small Python script.

- **He hides messages in his material.** The week-4 *Cryptography* video had an easter-egg question at 17:34
  ("Why do Lubuntu ISO files come with SHA-256 hashes?"), worth 1 bonus point to the first student to message
  him. It has been claimed. His note: *"Keep an eye out for more hidden treasures in upcoming documents."* So
  read the handouts and slides closely and report anything odd quickly, since only the first finder is rewarded.
- He also said that **hard quiz and homework questions rely on small notes in his slides that he mentions only
  once out loud.** The Merkle odd-leaf rule was one of them, and HW 4.4 uses it.

### Week 3: the big picture

The first modules landed in the **week 3** section on 09-24 and 09-25. Their slides are view-only on eClass,
so the videos were mirrored and transcribed instead.

| Lecture | Length | Summary | Transcript |
|---|---|---|---|
| Intro to Blockchain Technology, Part 1: ledgers, trust, intermediaries, Lehman 2008, double spending | 44:14 | [md](lectures/summaries/vod/week03%20-%20Introduction%20to%20Blockchain%20Technology%20(Part%201).md) | [txt](lectures/vod/week03%20-%20Introduction%20to%20Blockchain%20Technology%20(Part%201).txt) |
| Intro to Blockchain Technology, Part 2: shared ledger, consensus, blocks, seals and chains, (de)centralized vs distributed, P2P, gossip, DLT, Bitcoin vs Ethereum, block explorers | 51:05 | [md](lectures/summaries/vod/week03%20-%20Introduction%20to%20Blockchain%20Technology%20(Part%202).md) | [txt](lectures/vod/week03%20-%20Introduction%20to%20Blockchain%20Technology%20(Part%202).txt) |

- He said he **may make watching compulsory** if view counts stay low.
- Per Part 1, quizzes **open on Sunday and close the following Sunday**.
- The content covers the syllabus's week 1–2 topics, so the course runs about two weeks behind. He promised
  make-up classes.
- **Contact him through eClass messages or the Q&A board, not email.** "I really don't like emails." Office
  hours are **Saturday 10:00–11:00 online**. The link gets shared, via Zoom or maybe a Telegram stream.

## How this course works, and what can fail you

> *No midterm here. He just mines your free time with proof of work instead.*

- **A new module each Friday evening** on eClass. The first one should
  arrive around **Fri 2026-09-25**.
- **Attendance = submitting that week's quiz.** Missing more than **25% of weeks**
  (about 4) is an **automatic F**. It's the same trap as Distinguished Lecture's VODs.
  Weeks 1–3 had no quizzes, so they shouldn't count against you, but it's
  worth confirming once a TA is named.
- **No exams.** 10% attendance · 15% quizzes · 25% home assignments ·
  25% Term Project I (individual, announced in week 8) · 25% Term Project II (team, due week 16).
- **Hard LMS deadlines**, with unlimited resubmission before the close. You get
  **two 48-hour late passes**, which you request by emailing the TA **at least
  24 hours before** the deadline.
- **Evidence must come from your registered course address** (set up in the
  week-3 onboarding module), **plus handwritten pages**. If either is missing,
  the work is graded as not done. **Keep one wallet for the whole course and
  never lose its seed phrase.**

## Links

- [eClass course page](https://eclass.inha.ac.kr/course/view.php?id=2635)
- [Syllabus viewer](https://eclass.inha.ac.kr/mod/ubfile/view.php?id=71301) (view-only; transcribed in [syllabus/syllabus.md](syllabus/syllabus.md))
- [Class Q&A board](https://eclass.inha.ac.kr/mod/ubboard/view.php?id=70115)
- The announcements board (`70114`) has **disappeared** from the course page.
  News arrives as labels on the week sections instead.

## Folders

```
syllabus/    syllabus.md (transcribed v1)
lectures/    slides/ = downloadable decks · vod/ = recordings (.mp4 local only) + transcripts · summaries/ = .md notes
homework/    home assignments; keep tx hashes and screenshots here
resources/   textbooks and tools
my-notes/    your own notes; keep a record of your course wallet address here (never the seed)
```
