# dApps and DeFi (Part 1)

**Blockchain · Week 12 · 1:10:13 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week12%20-%20dApps%20and%20DeFi.txt) · Subtitles: [srt](../../vod/week12%20-%20dApps%20and%20DeFi.srt)
Slides: [pdf](../../slides/week12%20-%20dApps%20and%20DeFi%20(slides).pdf) · Slide summary: [md](../week12%20-%20dApps%20and%20DeFi%20(slides).md) · Part 2: [md](week12%20-%20dApps%20and%20DeFi%20(Part%202).md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 15, Part 1: a market with no shopkeeper.** It covers custodial failures (Mt. Gox, FTX), **DeFi** vs a bank's counters, the **dApp**
as "a door and a machine", the five steps of using one, the DefiLlama map, **Uniswap** and **x · y = k**, **Aave** and
collateral, **oracles** and flash loans, **liquidation**, and **DAI** (a CDP). It stops just before Lido (slides pp. 1–14).

---

## 🥚 Hidden messages and small print

- **No easter egg.** It opens with a 10-minute personal preamble [05:05–10:10]. The field changes daily, so he regenerates the slides
  (updated again "today"). He used to be head of the academic department at "Turin" (presumably Turin Polytechnic in Tashkent), then a vice-rector, and he left
  administration because teaching is his passion. It's 10 p.m. and he's enjoying himself. **"Find your passion"**, and add coffee.
  He enjoys reading your submissions "even if some of you did it using AI".
- **Two videos** [10:26]: he expects to run long and split it. At [1:09:53] he stops: "I'm quite far behind… I will share it in the
  next video." **Part 2 starts at Example 4, Lido.**
- **Term Project I** [19:41]: Remix + MetaMask in Project 1 was already a dApp. He says "I have to still check them", so it's **not graded yet**.
- **Hinted homework/quiz material**: while working x · y = k he says "now you can **imagine what your homeworks will look like**"
  [39:45]. **Expect AMM swap arithmetic** in a later task. He also says "about 20 lines each, we will try to run… you will try to
  run in your machine" [03:07]: the small contracts in Part 2.
- **His slides fill themselves**: bash + Python scripts pull DefiLlama's numbers when he presses "generate" [25:39]. "I cannot
  tell you the lie about the previous year."
- **Asides**: markets are volatile, the Dow Jones near 48k and Bitcoin swinging, the US market closing early for Thanksgiving
  [02:02–04:02]. NFTs "almost cost nothing now" [06:32]. He dislikes prediction markets ("quite shady") and loans, but they're in
  the course. dApp developers are "very well paid". He gives **no financial advice** [1:07:58].
- ⚠️ **Misstatements and inconsistent numbers:**
  - **x · y = k** [39:15–42:24]. He starts right (10 ETH and 1,000 CLS), then mixes up **y** and **k**: "now you had only 10,000
    tokens… divide your 10,000 by 11… instead of getting 1000, you get 909,000". The correct version: k = 10 × 1,000 = **10,000**. After you pay 1 ETH, y = 10,000 ÷ 11 =
    **909.09 CLS left in the pool**, and you receive **90.91 CLS** (not 100). See §8.
  - "If someone puts five, now your Ethereum costs **only 500**" [42:24]. Wrong row: paying **5 ETH** gets you **333.33 CLS** (66.67 per ETH,
    list price 44.44 afterwards). **500** is what you get for **10 ETH**. His "2 ETH → 83 per ETH" and "10 → 500" are right.
  - "k is a magic number that **must never change**" [42:42]. The slide's other line is the right one: the product **must not get
    smaller**. Real Uniswap v2 keeps a 0.3% fee in the pool, so k creeps up.
  - **Pool number 1** [35:26–35:44]: "8 **billion** USDC… 4 **million** WETH… one WETH around **1,000** USDC". The slide has
    **8,355,669.11 USDC** (≈ 8.36 **million**) and **4,947.26 WETH**, so **1,688.95 USDC per WETH**.
  - **WETH** [33:49–37:30]: he calls the WETH contract a "pool" where you "stake your Ethereum". WETH is a **1:1 wrapping
    contract** (deposit ETH, get the same amount of ERC-20 WETH). It isn't a Uniswap pool and it isn't staking. Pools then trade WETH against other tokens.
  - **Stablecoins from locked crypto** [29:33]: "the locked crypto **like USDC and USDT**". No: USDC and USDT are **backed by dollars**
    held by a company. Crypto-backed means **DAI/Sky**, as he says correctly at [1:05:09].
  - **Liquidation amounts** [1:00:59–1:01:56]: "$2 **billion**… pay $2.9 billion… worth $3,000,000,078" and "$7,000 debt…
    worth 7,983,000". The slide has **2,947,875.85 USDT repaid → 1,893.954 WETH worth 3,078,090.92 USD** (≈ $2.95 **million** → $3.08 million),
    and **7,638.71 USDC → worth 7,983.65 USD**.
  - **Flash-loan direction** [52:19–53:35]. Pouring a huge amount of ETH *into* a pool makes ETH **cheaper** there and the other token dearer.
    He says it makes ETH "very expensive". The slide's version is consistent: swap A for B, so B looks expensive. Deposit B into a lender
    that reads that pool, borrow far too much A, repay the flash loan, keep the extra.
  - "A flash loan is a loan you take **for one second**" [51:48]. More exactly, it's borrowed and repaid **inside one transaction**. If it isn't
    repaid, the whole transaction reverts.
  - **Aave's oracle** [55:01–55:39]: "Chainlink… but Aave doesn't use it, Aave has its own oracle contract". ⚠️ Hedged: to my
    knowledge Aave's oracle contract reads **Chainlink price feeds** as its sources. That fits the slide's two prices differing by only
    0.0092 USD. The point he's making stands: **not the pool**.
  - **DAI's fee** [1:07:12]: he calls the fee for unlocking "gas fees". On top of gas, a CDP charges an interest-like **stability fee** on
    the borrowed DAI. ⚠️ Treat his "cheaper than spending ETH because gas is expensive" reasoning with care: you pay gas either way.
  - "Starting from 2014… there is a DAI going live" [12:05]: 2014 is **Mt. Gox**. DAI went live in **Dec 2017** (the slide's timeline, and he says 2017 himself at [1:09:03]).
  - "Behind each dollar there is a locked crypto" [1:04:51]. That was the 2017 design. Today a large part of DAI's backing is USDC
    and tokenised government debt (see the slide summary's note).

### For Term Project II: what this part gives you

- **He hadn't fixed the project yet**: "I'm still thinking about… the final project too… I have to yet conclude this" [00:28],
  and "again I haven't yet concluded what I'm planning for the project, but eventually we'll be building something" [13:48].
  The handout came later (posted 11-29). **Part 1 does not cover the six questions or the ClassVote/ClassFund/ClassTicket starters.**
  They're on slides pp. 19–27, which come after Lido, so they're in **Part 2**.
- **The brief, in his words** [04:36]: **"One contract, one real need: what you can build for Uzbekistan."** The aim of the course is
  for you to "implement some very interesting use cases for Uzbekistan… you can write the codes now". The handout's title, "a small
  dApp for INHA or Uzbekistan", comes straight from this.
- **"Keep one question in mind the whole lecture: what would you build?"** [10:42]. He expects "a fairly brilliant idea" from at
  least one team, built "by teams of eight members" [13:42]. Uniswap began as one ex-Siemens engineer's side project.
- **Because there's no exam, you write code**: "You will write [some of this code] at some point, because I don't have exam to pass… about 20 lines of each
  we will try to run" [03:07]. Those small contracts (ClassVote, ClassFund, ClassTicket, shown in Part 2) became three of the four starters.
- ⚠️ **Team count**: here he says "**20 teams**" [11:10], but the week-11 poll and the handout have **36 teams of 6–8**. Go by the poll.
- **Part 1 material that answers the six questions** *(my mapping; he doesn't frame it this way)*:
  - **Q2 "what stays off the chain?"**: "only the last box is on the chain; everything before it can be replaced… can fail… can lie"
    [20:17]. The website, wallet and node are off-chain.
  - **Q4 "who pays the gas?"**: in the five steps, **you** sign and pay at **approve** and **confirm** (steps 3–4) [22:18].
  - **Q5 "who can stop or change it?"**: pool number 1 is "11,000 bytes, **no pause, no owner, no blacklist, no upgrade**: nobody can
    stop it", unlike USDC, whose contract has a pause/owner [35:44–36:29]. Point to the line in your code, or say that there isn't one.
  - **Q6 "what can the chain not prove?"**: "**the contract knows only what somebody writes into the chain**" [56:37]. It can't see
    a price, a person or an event by itself. He adds that oracles are "something you can use for some of the examples you're going to build" [57:02].
  - **Grading question 4 ("how could somebody cheat or rob it?")**: the flash-loan story (trusting a manipulable input) and the
    week-11 rule for anything that pays ETH out (check → write → pay).

## 1. Five questions and the opener [00:01]

A market with no shopkeepers, a loan with no bank, a dollar no company issues, a vote nobody can quietly recount, a ticket that
can't be forged. **Most of it is a few hundred lines of code.** The five questions are: what is a dApp (**the door and the machine**), what
DeFi does (trade, lend, stable money, stake), what else a dApp can do (own, decide, fund, sell), what can go wrong (prices, order,
off switches), and **what can you build** [04:09].

## 2. Where it came from: an exchange with no company inside [11:10]

- **Custodial**: the company holds the coins and the customers hold only a promise. **Mt. Gox** and **FTX** were custodial, and both promises failed.
  So people asked whether **a contract could keep the promise instead**.
- Timeline: Mt. Gox (2014) → **DAI** (a dollar no company issues) → **Uniswap** (an exchange that is only contracts) → a lending app paying
  users in tokens (2020) → **FTX** fails (2022) → today **~9,000 projects in 104 categories** on one website.
- **Uniswap** was written by a former **mechanical engineer at Siemens**, inspired by Vitalik's posts [13:20]. Billions now run on side projects like it.

## 3. New word: DeFi [14:12]

**Decentralised finance**: money services (exchanging, lending, borrowing) run by **contracts on a public blockchain** instead of a company's staff.
It's built from bricks we already have: a token, `approve` / `transferFrom`, a contract that holds ETH, and `require`.

| At a bank | Who does it | In DeFi | Example |
|---|---|---|---|
| change one money into another | a clerk, the list of buyers/sellers | a contract with **two piles of tokens** | Uniswap |
| lend against a deposit | loan officer, paper contract, court | a contract holding deposits and **counting debts** | Aave |
| issue a dollar | a company with a bank account | a contract that **creates dollars** against locked crypto | DAI |
| pay interest on savings | the bank, from its loans | a contract that **stakes your ETH** for you | Lido |
| know today's price | the company's screen | a contract **somebody writes the price into** | Chainlink ("not the oracle from the Matrix") |

**"The counter stays; the clerk is replaced by a contract."**

## 4. dApp: a website in front of a contract [18:48]

- **The website is only the door; the contracts are the application.** It's like a Telegram bot: you click, and a backend does the work.
- **You've used one already**: in Term Project I, Remix was the website, MetaMask the wallet, a node carried your transaction to **Sepolia**, and
  Storage was the contract.
- Path: you press "Exchange" → the website prepares the transaction → your **wallet** shows it and you sign → a **node** passes it on → the
  **contract** runs it inside a block. **Only the last box is on the chain.** Everything before it can be replaced, can fail, can lie, or can be
  attacked. "Not this guy… as far as we know for now (quantum computers, AI)."

## 5. Using a dApp: five steps, two signatures [21:59]

| Step | What happens | Signature? |
|---|---|---|
| 1 · **Open** | type or bookmark the site (the security lecture's habit) | no |
| 2 · **Connect** | the wallet tells the site **your address only**, so it can show balances. No key, nothing moves | **no** |
| 3 · **Approve** | tokens only: a spending limit, **not unlimited**; set it back to 0 when done | yes |
| 4 · **Confirm** | the action itself, with gas. **Read the amount before you press** | yes |
| 5 · **Check** | on Etherscan: status, amounts | no |

**A site that asks you to sign at step 2 wants more than your address.** Mnemonic: **open, connect, approve, confirm, check**.

## 6. The map: DefiLlama [24:57]

He shows the live site: **9,000+ projects in 104 categories** (slide: 9,127). Not everything listed is DeFi. The **biggest category is
companies' exchanges** (78 of them, ~$200 B; the slide says 215.7 B), where a company holds the keys. **One category is honestly called
"Ponzi": 11 projects.**

| Category | Projects | Money inside | Largest |
|---|---|---|---|
| Lending | ~500 (486) | **$45 B** | Aave |
| Liquid staking | 250 | ~$40 B | Lido |
| Exchanges (no company) | ~1,700 | ~$10 B | Uniswap |
| Stablecoins from locked crypto | ~180 | ~$4.5 B | Sky (⚠️ not USDC/USDT; see small print) |
| Real-world assets | 92 | ~$3 B | tokenised houses: buy part of a house and its token rises with the price |
| Prediction markets | 76 | | Polymarket: bets on real-world events |
| Insurance | 25 | | Nexus Mutual |
| Payments (salaries over time) | 23 | | Lightning Network |
| NFT marketplaces | 29 | small now | |

**"Lending, staking and exchanging hold most of the money."** *(On the live site he also points at one protocol with **$16 B** inside. The
audio doesn't make clear which one. The slides give Lido as the largest single project at $16.7 B.)*

## 7. Example 1: Uniswap, pool number 1 [32:37]

- **DEX** (decentralised exchange) = a contract holding **two piles of tokens**. Each pile is a **reserve**. Anyone may add to one pile and take from
  the other, which is a **swap**. A **factory** contract makes a pool for any two tokens.
- **WETH**: ETH itself is **not an ERC-20**, and pools speak ERC-20. So a contract takes your ETH and hands out **exactly as many WETH**, 1 for 1.
- Asked of the chain: the factory has made **~500,000 pools** (528,739). The first was created in **May** 2020. Pool #1 holds **8,355,669 USDC and 4,947 WETH**,
  so **≈ 1,689 USDC per WETH** (⚠️ he reads these as billions/millions and ~1,000; see small print).
- **Who can stop it? Nobody.** It's ~11,000 bytes of code with **no pause, no owner, no blacklist, no upgrade**, unlike USDC. Newer versions exist, but
  **version 2 still runs, because nobody can switch it off**.
- **"No seller, no clerk: two piles and a contract."** It's like swapping dollars for so'm without needing anyone to be online on the other side.

## 8. How a pool sets its price: x · y = k [38:08]

- Call the reserves **x** and **y**. A swap may change both, but the **product must not get smaller**. **That one rule is the whole price list.**
  Nobody types in a price: **the price is the ratio of the piles**. It's like a **seesaw**: one side goes up, the other must go down.
- A contract that prices this way is an **AMM** (automated market maker). You'll see the term on those websites.

**Worked by hand** (the class pool: **10 ETH and 1,000 CLS**, so **k = 10 × 1,000 = 10,000**, list price **100 CLS/ETH**). You pay in **1 ETH**:

1. x: 10 → **11**
2. y must become 10,000 ÷ 11 = **909.091**
3. you receive 1,000 − 909.091 = **90.909 CLS**, not 100
4. the new list price is 909.091 ÷ 11 = **82.645 CLS/ETH**. Your swap made ETH cheaper for the next person.

| Pay in | x after | y after = 10,000 ÷ x | You receive | CLS per ETH paid | List price after |
|---|---|---|---|---|---|
| 1 ETH | 11 | 909.091 | **90.909** | 90.909 | 82.645 |
| 2 ETH | 12 | 833.333 | **166.667** | 83.333 | 69.444 |
| 5 ETH | 15 | 666.667 | **333.333** | 66.667 | 44.444 |
| 10 ETH | 20 | 500.000 | **500.000** | 50.000 | 25.000 |

**"The bigger the bite, the worse the price"** [40:56]: doubling the ETH pile only buys half the CLS. This is the example he says homework will look like.

## 9. Example 2: Aave, a loan with no bank [44:00]

- **Collateral** [44:12]: what you lock in the contract as a guarantee, like a house or car at a bank. A contract **can't take you to court**, so it
  lends **less than the collateral is worth**: the loan is **over-collateralised**. Why borrow less than you own? To get dollars today **without selling
  your ETH**.
- **Aave's rule for WETH** (read from the contract), with **10 WETH ≈ 16,929 USD** locked:

| Rule | With 10 WETH |
|---|---|
| borrow up to **81%** | 0.81 × 16,929.35 = **13,712.78 USD** (he says "only $13,000") |
| in danger above **84%** | 0.84 × 16,929.35 = **14,220.66 USD** |
| bonus to whoever ends it | **5%**, out of your collateral |
| a debt of 13,000 USD | = **76.8%** of the collateral |

- **The debt doesn't move; the collateral's value shrinks when ETH falls.** His advice: **never borrow near 81%. 40–50% makes more sense** [49:14].
  **"Lock more than you borrow, and nobody needs to know your name."**

## 10. Oracles, and why not just ask the pool [49:08]

- A contract **can't open a website**. An **oracle** is a contract that somebody outside writes a fact into, by transaction, so that other contracts can read it.
  A **price feed** is an oracle for one price.
- **Why not ask a pool?** One big bite moves a pool's price (the table above). **Flash loan** = borrowed and repaid within one transaction.
  **Flash-loan attack**: borrow a huge amount → swap it through a DEX to bend the price → deposit the now "expensive" token into a lender that reads
  **that pool** → borrow far more than it's worth → repay the flash loan → keep the extra. **The depositors in the lender lose** (⚠️ he describes
  the price direction backwards; see small print).
- **One question, three answers** for 1 ETH in USD (slides, same block): the **price feed** says 1,692.94, **Aave's oracle** 1,692.94, and **pool #1**
  1,688.95 (0.24% lower). **Nobody asks the pool.** The feed is signed by a **group of independent computers**, so **one liar is outvoted**.
- **"The contract knows only what somebody writes into the chain."** Prices should come from multiple sources.

## 11. Liquidation, when the price falls [57:16]

- **Liquidation**: when the debt rises above the allowed share of the collateral's value, **anyone** may repay part of it and take that much collateral
  **plus the bonus**. **No letter, no judge, no second chance: one transaction.**
- His local analogy [57:58]: the **yards of used cars (Gentras, Cobalts) beside banks** such as Orient Finans or Asaka Bank. People borrowed 100–200 million so'm with the car as collateral, couldn't pay,
  and the bank took the car. "Nothing is new here."
- **Worked by hand**: a debt of 13,000 USD is in danger when 13,000 > 0.84 × 10 × price, so when **1 WETH < 13,000 ÷ 8.4 = 1,547.62 USD**. That's about
  **8.6% below** today's price, "and we are there now".
- **Real liquidations, 25 Nov 2026** [1:00:43], done by **automated bots** hunting for them:

| Debt repaid by a stranger | WETH taken | Worth | Gain |
|---|---|---|---|
| 2,947,875.85 USDT | 1,893.954 | 3,078,090.92 USD | 4.4% |
| 7,638.71 USDC | 4.912 | 7,983.65 USD | 4.5% |

- **"The limit is a cliff, not a target: borrow far below it."** It's automatic, and nobody will say "sorry, I didn't know".

## 12. Example 3: DAI, a dollar no company issues [1:03:33]

- **CDP** (collateralised debt position): lock crypto in a contract, and it **creates new dollar tokens** for you, up to a limit. Give them back to unlock your crypto.
- Of the three kinds of stablecoins from the Tokens lecture (backed by **dollars**, like USDT/USDC; by **crypto**; by an **algorithm**), **DAI is the second kind**.
- **The story**: you have **$1,500 of ETH** and don't want to sell it, since you think it will rise. You need cash for a car. You lock it in the DAI contract and get
  **1,000 brand-new DAI** ($1 each). You spend them. To get your ETH back, you return **1,000 DAI + a fee**. **You never sold your ETH**, so even if ETH goes to $100,000,
  it's still yours. *(That's 150% collateral, compared with Aave's 81% limit.)*
- **Asked of the chain**: `name` "Dai Stablecoin", `symbol` "DAI", the same ERC-20 functions you used in your homework. About **4 billion DAI** exist. Its successor
  **USDS** ("the upgraded version of DAI") has about **3 billion**. DAI has run on Ethereum mainnet since **2017**.
- **The risk**: if the locked crypto falls fast, it's sold. That's **liquidation at the scale of a whole currency**. **"A dollar can be a contract's promise instead of a bank's"**,
  and you decide which you trust more.

---

**Continued in [Part 2](week12%20-%20dApps%20and%20DeFi%20(Part%202).md)**: Example 4 **Lido** (staking for everyone), then NFTs, DAOs, the class
contracts **ClassVote, ClassFund and ClassTicket**, front-running, "who can switch it off?", and the **six questions** that Term Project II uses.
