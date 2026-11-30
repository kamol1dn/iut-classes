# Ethereum Validators

**Blockchain · Week 10 · 1:11:54 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week10%20-%20Ethereum%20Validators.txt) · Subtitles: [srt](../../vod/week10%20-%20Ethereum%20Validators.srt)
Slides: [pdf](../../slides/week10%20-%20Ethereum%20Validators%20(slides).pdf) · Slide summary: [md](../week10%20-%20Ethereum%20Validators%20(slides).md) · Same week: [Tokens: Money Made of Code](week10%20-%20Tokens%20-%20Money%20Made%20of%20Code.md)

**One transaction, three questions**: follow `store(42)` from your wallet until it can never be undone. **Who runs my code?**
Every node, in the EVM, with gas as the meter and the alarm clock. **Who writes the block?** A validator with 32 ETH, one per
12-second slot, while the others vote. **Who changes the rules?** EIPs, bundled into named upgrades.

---

## 🥚 Hidden messages and small print

- **No easter egg.** He opens tired after "five pairs of lectures" and comments on the day's crypto price drop [00:27]: *"the only
  thing you have to learn from this course is that these things are volatile."*
- **🔇 About 12 minutes have no sound [44:44–56:44].** The video still shows him talking and underlining slides, but the audio is
  silent. That covers **slides pp. 16–19**: the slashing war story, **finality**, and **The Merge** (including "seen in the clock").
  Read those in the [slide summary](../week10%20-%20Ethereum%20Validators%20(slides).md#question-2-who-writes-the-block-pp-920).
  The key facts are listed in section 12 below.
- **"Of course we don't have an exam, but…"** [28:56]: when you **present your final project**, he may ask you the
  **difference between proof of work and proof of stake**. Know it (section 9 and the table in section 13).
- **Final project announced** [33:12]: at the end of the course you **apply the idea of a blockchain** (not Ethereum or Bitcoin
  themselves) **to a field in Uzbekistan**: medicine, delivery, university diplomas. He calls them "real projects" and possible startup ideas.
- **Contact him on eClass, not by email** [03:13]: use the forum's Q&A section or an eClass message. Email is slow for him to answer.
  He also notes that 15 students had already submitted the current project when he recorded this [02:40].
- **"Do the math"** [41:10]: with 32 ETH your proposer turn comes about every **192 days**. What if you stake 32 more? Worked answer in section 10.
- **"Pause the video and guess"** [36:19]: why is the staked total (~44 million ETH) not 813,000 × 32? Because many validators lock **more than 32**.
  He promises to explain the difference later [36:44].
- **Promised for later**: more on the EIP process "in the next video" [59:26], and Shanghai withdrawals "in the next lectures" [69:10].
- **Why his slides carry dates** [63:00]: his Operating Systems and Algorithm Programming slides (he also taught at a university in Turin) haven't
  changed in 16 years, but blockchain and AI material goes stale within months, so he **rebuilds the blockchain slides from scratch every year**
  and updates them weekly from the news.
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **"If you stake 32 more… it's not twice less"** [41:10]: the chance per slot is **your stake ÷ all stake**, so 64 ETH gives about
    **twice the chance**: 44,300,000 ÷ 64 × 12 s ≈ **96 days**. Adding 32 ETH barely changes the 44.3 M total, so it *is* about half.
  - ⚠️ **The Remix demo "went to the main net… it was a testnet, but real nodes verified it"** [07:35]: in the **Remix VM** nothing leaves your
    browser, which is exactly what his own opener says [01:44]. Only a transaction sent through MetaMask to Sepolia reaches real nodes.
  - ⚠️ **"Lock as a deposit as a miner"** [05:25] and "joining Ethereum to do the mining" [27:52]: since 2022 these are **validators**.
    Proof of stake has no miners.
  - ⚠️ **"If you don't follow the rules, you are paid"** [29:12]: a slip. Follow the rules → paid; break them → **part of the deposit is destroyed**.
  - ⚠️ **"If you have 80,000 guys"** [39:13]: it's ~**813,000** validators (he says "out of 800,000" a few seconds later).
  - ⚠️ **"Even 10% or 1% of them says… your block might have a problem"** [43:39]: finality needs **two-thirds of all stake**. A small
    minority that doesn't vote can't stop a block.
  - ⚠️ **"After 15 minutes you're sure that your data can be undone"** [57:11]: he means it **can't** be undone.
  - ⚠️ **"The NFT is gone, NFTs we don't have today"** [64:45]: the hype faded, but NFTs (ERC-721) are very much alive. The very next
    lecture uses **ENS names** as an NFT example.
  - **Numbers that drift:** 32 ETH "≈ $58,000, almost $60,000" [30:59] vs the slide's $78.359 billion for 44.3 M ETH (≈ $1,769/ETH → 32 ETH ≈ **$56,600**);
    staked total "43 million" [36:19] vs the slide's **44.3 million**; mining average "14 seconds" [56:44] vs the slide's **14.86 s**.
    His "11 cents" [18:07] for the failed call does match: 0.0000624 ETH × ~$1,769 ≈ **$0.11**.
  - He suggests the failed block-26,361,276 call had "an infinite loop inside, maybe" [18:12]. The slide only says it failed and was undone.

## 1. One transaction, three questions [01:19]

- In the **Remix demo**, pressing **Transact** stored 42 at once: our own browser ran the code and wrote the block, and nobody was asked.
- On the real Ethereum the transaction goes to **thousands of computers owned by strangers**. Somebody must run the code, somebody must
  write it into a block, and somebody long ago wrote the rules they all follow.
- We follow `store(42)` "from the moment it leaves your wallet until it can never be undone."

## 2. Four words you've already met [04:29]

He used them earlier without defining them, preferring "learning by doing" first:

| Word | Where you met it | Short meaning |
|---|---|---|
| **validator** | the tip goes to the validator (gas lecture) | the one who writes a block |
| **stake** | new ETH is paid on the stake | money locked as a deposit |
| **EIP** | EIP-1559, the fee rule | a numbered proposal to change the rules |
| **upgrade** | a new account costs 204,600 gas on Sepolia | many EIPs switched on together |

## 3. Question 1: who runs my code? Everybody [05:50]

- **Every full node** receives your transaction and **runs it itself**. "Nobody trusts anybody else's answer": you validate it yourself.
- `store(42)` runs in Tashkent, Berlin, São Paulo, Seoul and Toronto; each gets `number = 42`, they compare, they agree, and the new
  state is stored. This happens automatically in background software, not by hand.

## 4. The EVM: one imaginary computer [08:05]

- Nodes run Mac, Windows, Linux… how do they all get the same result? A **virtual machine**, the **EVM**: an imaginary computer described
  exactly on paper (in Ethereum's specification), which every node builds in software. It runs on top of the operating system.
- Same idea as the **Java Virtual Machine**: install the VM and the same code runs everywhere.
- **Chess analogy** [09:57]: boards made in Italy or China, same rules. Same position + same move = same new position.
- Laptop, server, cloud, small box at home: the hardware differs, the EVM inside is **identical byte for byte**.

## 5. Opcodes and a 7-byte program [11:14]

- An **opcode** is one tiny EVM instruction, **one byte**: ADD, MUL, STOP… **more than 100** of them. Whatever you write in Solidity is
  compiled into **bytecode**, a long list of opcodes (as in his System Programming course).
- The real program "add 2 and 3" [12:34]:

```
60 02   PUSH 2    put 2 on the pile               3 gas
60 03   PUSH 3    put 3 on the pile               3 gas
01      ADD       take two, put back the sum (5)  3 gas
50      POP       throw the top away (cheap)      2 gas
00      STOP      the end (no work)               0 gas
                                          total  11 gas
```

- *"A contract is a list of tiny steps, and every step has a price in gas."* That's where gas numbers come from.

## 6. Gas, the alarm clock [14:25]

- Solidity is **Turing complete**, so it allows loops, and someone can write an **infinite loop**, on purpose or by accident.
  Every round burns gas again (3, 6, 9, 12…), on thousands of computers. Without a limit the whole network would freeze.
- The fix: the gas meter checks every step; **when the gas limit runs out, the EVM stops and reverts everything**, as if the transaction never ran.
- **Only the fee stays paid**: the nodes did the work, so they're paid. This also punishes anyone trying to break the system.
- Real failed call [17:30]: block **26,361,276**, **49,570 gas** used, undone, still paid **0.0000624 ETH** (≈ 11 cents that day).
- *"Gas stops every program. Failure is undone, but the work is paid."*

## 7. Where does the 42 live? Memory vs storage [18:29]

| | Memory: scrap paper | Storage: the book |
|---|---|---|
| Lifetime | used while the code runs, wiped when the transaction ends | the contract's own page in the state, **kept forever by every node** |
| Price | **1 KB ≈ 107 gas** | **one new number = 22,106 gas** |

Storing one number costs **~2,000×** more than the 11-gas addition (22,106 ÷ 11 ≈ 2,010). *"Thinking is cheap; remembering forever is
expensive, because every node must remember."*

## 8. Question 2: who writes the block? [21:35]

- Thousands of nodes hold the same result, but a block needs **one author** to pick which waiting transactions go in, in which order.
  If everybody wrote their own block there would be thousands of chains. In Remix, *your browser* wrote block 2.
- **2015–2022: a race, like Bitcoin** [22:54]. Ethereum was mined with **proof of work**: miners raced for the lucky hash, the winner wrote
  the block. Blocks came about every 15 s, but anywhere from **1 s to 175 s**, and nobody knew who was next: *a lottery clock*.

## 9. Why Ethereum stopped racing [24:44]

- In proof of work, cheating is expensive because writing is expensive, and **honest miners pay that cost every day too**. He stresses
  this sentence. Why should honest workers suffer because of one cheater? *"That is the whole philosophy of Ethereum."*
- Vitalik Buterin openly disliked Bitcoin's energy waste. Three complaints:
  - **Electricity**: millions of machines guess hashes and all but one guess is thrown away.
  - **Arms race**: faster machines win, so mining gathers in big farms.
  - **Lottery clock**: a block after 1 second or after 3 minutes, bad for real transactions.
- After Ethereum stopped mining, its **electricity use fell by 99.9%**: "the biggest upgrade" of Ethereum.
- **Mining makes honesty expensive for everyone. What if only cheaters paid?**

## 10. Stake, validators, slots and the 192-day turn [27:52]

- **Stake**: ETH locked as a deposit for good behaviour. Lock it, earn the right to write and check blocks. Follow the rules → paid;
  break them → **part of the deposit is destroyed**. In Bitcoin a cheater loses the energy he spent; here he loses the money. That's **proof of stake** (briefly in Lecture 8).
- *Renting a flat* [29:40]: in France he had to pay two months in advance as a deposit, returned if you leave it clean, lost if you break the furniture.
- The amount: **32 ETH** (≈ $56–60k that day), locked and unusable. Honest work now costs almost nothing: just basic checking, no hash race.
- **Validator** [34:33]: someone who locked at least **32 ETH** (fixed, unlike Bitcoin's halving) and runs software with its own key. **Two jobs**:
  1. **propose** a block when chosen (only one per slot);
  2. **vote** on blocks written by others, all the time.
  The **tip** from your fee is the proposer's reward. "We don't call them miners, we call them validators."
- **Ethereum on 7 Nov 2026** [35:28]: **813,444** active validators, **44.3 million ETH** staked ≈ **$78 billion** locked [38:00]
  ("not high compared to US debt or the stock market, but quite a lot of money"). Not 813,444 × 32 (~26 M) because many stake **64, 128…** ETH.
- **Slot** [39:13] = one **12-second** turn; one validator out of ~800,000 is picked to propose. **Epoch** = **32 slots = 6.4 min**.
- **A lottery with a timetable** [40:15]: the pick is random but the clock is fixed, and everyone knows the schedule a few minutes ahead.
  Picked fairly: **more stake, more chances**.
- **Worked example** (the "do the math" exercise):
  - chance per slot = your stake ÷ all stake = 32 ÷ 44,300,000
  - expected wait = 44,300,000 ÷ 32 = 1,384,375 slots × 12 s ≈ 16.6 M s ≈ **192 days** ✓
  - with **64 ETH**: 44,300,032 ÷ 64 ≈ 692,188 slots × 12 s ≈ **96 days** (half; see ⚠️ above)
  - don't divide by the number of validators (813,444 × 12 s ≈ 113 days): selection is by stake.

## 11. Votes (attestations) and slashing [41:41]

- Why trust the one proposer? **Every validator votes**: an **attestation** is a signed message, "I checked this block; it follows the rules."
  **Each validator sends one vote per epoch.**
- Epoch **487,523**: **811,029 of 813,444** voted = **99.7%**. *"One writes, almost everyone checks."* Nobody trusts anybody; they trust the algorithm.
- **Slashing** [44:05]: the punishment for **signing two different things for the same moment**. Part of the stake is destroyed and the
  validator is removed. (Here the sound cuts out.)

## 12. The silent part: slashing story, finality, The Merge [44:44–56:44, no audio]

From the slides he's showing (pp. 16–19):

- **War story**: on **4 Feb 2021**, **75 validators** run by the company **Staked** were slashed. After a restart their software signed a second
  vote that clashed with the first. **Lesson: a validator key must never run in two places.**
- **Finality**: after **two epochs of votes, about 15 minutes**, two-thirds of all stake has voted for your block, twice. Undoing it would
  destroy at least one third of all stake, **about 14.8 million ETH** (44.3 M ÷ 3). Bitcoin has no such moment; each new block only makes undoing harder.
  (2 × 6.4 = 12.8 min; the ~15 includes waiting for the current epoch to end.)
- **The Merge**, **15 Sep 2022**: last mined block **15,537,393** (06:42:42 UTC), first staked block **15,537,394** (06:42:59 UTC), **17 s** apart.
  The staking chain had run beside it for **653 days** with no transactions, only votes. *A plane changing engines in flight.*
- **The Merge in the clock** (2,000 block gaps on each side): mined = **14.86 s** on average, 1 s to 175 s; staked = **1,971 of 2,000** gaps
  exactly **12 s**, the rest 24 s (a missed slot).

## 13. Mining vs staking, side by side [56:44]

| | Mining (2015–2022) | Staking (since 15 Sep 2022) |
|---|---|---|
| Who writes the block | the miner who finds a lucky hash first | a validator picked at random, by stake |
| Cost to take part | machines and electricity | 32 ETH locked as a deposit |
| What stops a cheater | the electricity he wasted | slashing: part of his deposit destroyed |
| The clock | a lottery, 14.86 s on average | a timetable, one slot every 12 s |
| When is a block final | never completely, you keep building on it | after about 15 minutes |
| Electricity | very high | 99.9% less |

*"Validators with a deposit write Ethereum today."*

## 14. Question 3: who changes the rules? EIPs [57:36]

- No company, no CEO, "no Vitalik Buterin", no vote of ETH holders, yet the fee rule changed in 2021 and the block writers in 2022, with
  **every node switching at the same block**. Somebody wrote the change down and everybody agreed to run it.
- **EIP (Ethereum Improvement Proposal)** [58:33]: a public document describing **one** change (100 changes → 100 EIPs), exact enough to
  program it. Each gets a number. **Anyone may write one**, even you; if the developers like it, it goes into an upgrade.
- **Three EIPs we've met** [59:26]:
  - **EIP-1559**: the base fee is burnt (mainnet since 5 Aug 2021, gas lecture);
  - **EIP-3675**: proof of stake replaces mining (15 Sep 2022);
  - **EIP-8037**: a new account costs 204,600 gas, **Sepolia only** since 6 Oct 2026. Changes go to a **testnet first**.

## 15. From document to rule: clients and the road of an EIP [60:44]

- **Client**: a program that runs an Ethereum node, e.g. **Geth**, **Nethermind**. Several teams write different clients for the same rules;
  if one has a bug, the others keep going.
- **Nobody can force an update** [61:13]: every node operator decides whether to install the new client. If almost all do, the change becomes
  the rule, a **hard fork that everyone follows** (soft/hard fork slides).
- **The road**: written (drafted in public) → discussed (**weekly public calls** of client developers) → packed (bundled) → **testnets**
  (**Sepolia** and **Hoodi**, for days, weeks, sometimes years) → **mainnet** (every node switches at one moment).
- **Glamsterdam** is live on Sepolia; he's unsure what happened to the Hoodi rehearsal [62:31] (the slide: postponed on 22 Oct).

## 16. Upgrades and their strange names [65:17]

- **Upgrade**: a bundle of EIPs switched on at the same block, a hard fork everyone follows. Each gets a name.
- **EVM side**: cities of Ethereum conferences (Berlin, London, Shanghai, Prague, Osaka, Amsterdam…). **Validator side**: **star names**.
  The two are glued: **Fulu + Osaka = Fusaka**, switched on **3 Dec 2025**. Osaka was the rule set of our Remix demo.
- **17 upgrades** since the first day [67:26]; he won't cover them all: "we are not going hard on Ethereum… we just want to see the surface."
- **Seven that matter to us** [68:18]:

| Year | Upgrade | What changed |
|---|---|---|
| 2015 | Frontier | Ethereum starts |
| 2016 | DAO fork | the hacked money moved to a refund program |
| 2021 | London | EIP-1559: the base fee is burnt |
| 2022 | Paris | the Merge: validators replace miners |
| 2023 | Shanghai | validators can take their stake out |
| 2025 | Osaka | one transaction may use at most **16,777,216** gas (2²⁴) |
| next | Glamsterdam | on Sepolia: a new account costs ~200,000 gas, to limit new accounts |

## 17. Upgrades leave fingerprints in every block [69:37]

Each upgrade that needed new information added a block field, so a block's fields tell you which rules it was written under:
**London** → `baseFeePerGas` · **Shanghai** → `withdrawals` · **Prague** → `requestsHash` · **Glamsterdam** (Sepolia) → `slotNumber`.
**A block written before London has no base-fee field at all.**

## 18. The whole story [70:53]

Press Transact → **every node runs it in the EVM**, gas stops every program → a **validator** with 32 ETH, picked for a 12-second slot,
writes the block, the others vote → **final after ~15 minutes** → the rules change only through **EIPs bundled into upgrades**, tested first,
then run by everyone. *"When it is final, not even the validators can take your 42 back."* "Ethereum is a shared machine, written by
validators, ruled by public proposals."

---

**Next: [Tokens: Money Made of Code](week10%20-%20Tokens%20-%20Money%20Made%20of%20Code.md).** Coins that aren't ETH, written as contracts.
