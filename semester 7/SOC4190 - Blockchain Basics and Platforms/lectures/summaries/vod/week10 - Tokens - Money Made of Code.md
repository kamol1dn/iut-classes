# Tokens: Money Made of Code

**Blockchain · Week 10 · 1:12:44 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code.txt) · Subtitles: [srt](../../vod/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code.srt)
Slides: [pdf](../../slides/week10%20-%20Tokens%20-%20Money%20Made%20of%20Code%20(slides).pdf) · Slide summary: [md](../week10%20-%20Tokens%20-%20Money%20Made%20of%20Code%20(slides).md) · Same week: [Ethereum Validators](week10%20-%20Ethereum%20Validators.md)
Lecture code: [`resources/week10 - Tokens source/`](../../../resources/week10%20-%20Tokens%20source/) (L11_1 … L11_7) · Built on it: [Homework 3](../../../homework/hw3/README.md), Part A

**A token is a table of balances inside one contract.** ClassCoin in 10 lines, then `require`, events and log topics, the
**ERC-20** names, `decimals`, OpenZeppelin's **ClassToken**, `approve`/`transferFrom` and the unlimited-approval trap, stablecoins and
what USDT's owner can do, real-world assets, and **ERC-721** (NFTs, ENS).

---

## 🥚 Hidden messages and small print

- **No easter egg.** He calls tokens **"my favourite topic… what got me to this course"** [00:01].
- **Homework hints** [21:05, 49:16]: after the 49,886-gas breakdown, *"maybe this gives you an idea how your next homeworks will look like"*;
  after ClassToken, *"in some lab sessions, maybe homework sessions, we'll be working on this."* That became **[Homework 3](../../../homework/hw3/README.md)
  Part A** (due Sun 29 Nov 2026, 23:55 by the eClass clock): deploy **MyToken** (= ClassToken with your own name, symbol, supply) on Sepolia, read
  `name/symbol/decimals/totalSupply`, `transfer` P tokens with **18 extra zeros**, then copy **Topic 0/1/2 and Data** from Etherscan's Logs tab and
  compare deploy gas vs transfer gas. Sections 6, 8 and 11 below are exactly what Part A asks.
- **Numbering:** the handout calls this lecture **"Lecture 13"** (and Security "Lecture 14"), while the code files are named **L11_x**. Same lecture.
- **Promised code** [10:34, 18:10]: "I will share this file in the eClass." It is the [lecture code folder](../../../resources/week10%20-%20Tokens%20source/).
  It holds two files he doesn't open in the video: **L11_1/L11_2** (Storage that records `msg.sender`, then a `mapping` per sender: the bridge from
  Storage to ClassCoin) and **L11_6** (ClassCoin with a `payable buy()` that credits `msg.value` coins).
- **Final project use cases** [70:02]: the ERC-721 shape fits a **diploma, land record, game item**: *"that's why this set of lectures is very important"* for the project.
- **"Pause the video and guess"** [12:15, 22:17]: he asks you to guess what ClassCoin and the `require`/`emit` lines do before he explains.
- Course asides: "some of you just want to get some credits… you have to study a lot of stuff here… and of course homeworks" [16:27]; building
  bigger projects "by the end of the course, if we have time, if I have energy for that" [15:57]. Questions go to the eClass forum [72:22].
- Jokes: BlackRock are "the guys who control the world… and the conspiracy theorists" [46:37]; the owner of ClassToken *could* add a function
  to **freeze a student who cheated in the exam or the homework** [61:01], because the contract obeys whoever wrote it.
- **Kyrgyzstan's stablecoin** [56:57]: an aside, not on the slides. He recalls a Kyrgyz token, pegged 1:1 to the dollar and **backed by gold**,
  in the news "in March". I couldn't verify the details; treat as hearsay.
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **Topic 0 "is always the hash of your address"** [30:57, 37:07]: no. **Topic 0 = keccak256("Transfer(address,address,uint256)")**, the
    event's fingerprint (`0xddf252ad…`). **Topic 1 = from, topic 2 = to**, and the amount is in **data**. The slide has it right. (This is HW3 A.4.)
  - ⚠️ **Without `require` "he would go to a negative amount and actually send"** [23:51]: a `uint256` can't be negative, and since Solidity
    **0.8** (these files use `>=0.8.2`) `balanceOf[msg.sender] -= amount` **reverts on underflow** by itself, with an unhelpful panic instead of a
    message. What `require` adds is the readable reason and an early stop. Before 0.8, the row would wrap around to a huge number, the classic bug.
  - ⚠️ **"If you don't follow the whitepaper rules, Ethereum will not consider your code as a token"** [23:26]: the chain checks nothing.
    ERC-20 is a convention, *"a promise about names, not a program"*, as he says himself 20 minutes later. Wallets and exchanges are what care.
  - ⚠️ **"We use sometimes the emit function to do the actual transfer"** [24:43]: `emit` moves nothing. It only writes an announcement to the
    log. The two `balanceOf` lines do the transfer.
  - ⚠️ **"The wallet turns that action into raw computer code"** [18:59]: the 68 bytes are the transaction's **data** (function ID + two inputs), not code.
  - ⚠️ **USDT's total supply "84 trillion or something"** [45:11]: the raw number 84,296,691,994,493,958 is ~84 *quadrillion* smallest units;
    with 6 decimals that is **84.3 billion USDT**. And 6 decimals go far below cents: the smallest unit is **$0.000001**.
  - ⚠️ **"Decimals is 18 because I gave this short name"** [49:16]: 18 is OpenZeppelin's **default** `decimals()`; the symbol has nothing to do with it.
  - ⚠️ **"USDT and USDC are offered by the government… USDT is by the US government debt"** [58:45]: both are issued by **companies** (Tether,
    Circle). Their reserves are largely **US government debt** (Treasury bills), which is what he means by "the government is under a lot of debt".
  - ⚠️ **The Amazon gift-balance analogy** [51:32] is loose: a gift balance moves your money to Amazon up front. With `approve`, the tokens
    **stay in your row** until the spender calls `transferFrom`. The slide's "direct debit with a limit" is the better picture.
  - **Small slips**: after the good transfer "your balance will go to zero" [28:21] (balances are **750 · 250 · 0**); in the shop example "spent 40…
    used only 60" [51:04] (it spends **60**, **40** is left); "perfect bookkeeping for the perfect promise" [66:25] (his slide: an **imperfect** promise);
    "107 of 700 approvals" [55:09] (slide: **107 of 739** in 25 blocks); USDT's 46,109 gas is "very, very close" to ClassCoin's 52,053 [38:52].
  - **HW3 vs the lecture:** the handout estimates the MyToken deploy at **"about 6.2 million gas"**, but the lecture measured ClassToken's deploy at
    **939,798 gas** (Remix VM). The handout's figure holds up on Sepolia: a real MyToken deploy there (OpenZeppelin 5.6.1, Remix's default
    compiler) used about **6.17 M gas** (gas *used*, not a limit). Term Project II's handout gives the same ~6.22 M for ClassToken. Why the lecture's
    VM number is so much lower isn't explained. Budget for the Sepolia figure, and use your real Etherscan numbers for A.5(b).

## 1. A block full of things that aren't ETH [00:56]

- Ethereum was born with one coin, ETH: you hold it, send it, pay gas with it.
- One random mainnet block from that day: **222 plain ETH payments** and **404 transfers of something else**: dollars, gold, shares of a fund,
  even names. None of it is ETH, and Ethereum's rules created none of it. Each is a small program somebody deployed, **exactly as you deployed Storage**.
- **Five questions** [02:14]: What is a coin, really? Why do thousands of them speak the same language? How can a program spend your coins for you, and
  why is that dangerous? Can code be a real dollar? What is a thing that is one of a kind? *"If you joined this course to understand USDT, today is the time."*

## 2. Where tokens come from [03:06]

- Before 2015 people tried to put extra coins on top of **Bitcoin**, which was hard: Script isn't Turing complete and **can't keep a table of owners**.
  In Solidity such a table is a few lines.
- Timeline: **Nov 2013** whitepaper (first listed application: *token systems*) · **30 Jul 2015** first block, anyone can deploy · **2015** ERC-20,
  a common set of names · **2018** ERC-721, things that are one of a kind · today **~$84 billion** of one dollar coin lives on Ethereum.
- **The whitepaper's token system** [04:54]: *"a database with one operation"*: **take X from A and give X to B**, on two conditions:
  **A must have at least X**, and **A must agree**. Keep both in mind; the code writes them down.

## 3. A token is a table inside a contract [05:21]

| | ETH | A token |
|---|---|---|
| Built into | the chain | **one contract**, whose deployer decides the rules |
| Where the balance lives | a balance field in **every account** | **one table** in the contract's storage: address → amount |

*"This is a very, very important distinction. You have to know this difference."*

## 4. `mapping`: the table [07:35]

- `mapping(address => uint256)`: a **lookup table in storage**. Give it an address, get back the number kept for it. Like a **dictionary** in
  Python or a **Map** in Java.
- `balanceOf[x]` = "find the row of x". **A row never written answers 0, not an error.**
- You've used one: the **Guestbook** he deployed for **Term Project I** keeps your number in a mapping row under your address [08:03].
- *Lockers at school or the pool*: your ID opens your own locker, no one else's [09:44].
- Files: [L11_1_Storage_who.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_1_Storage_who.sol) (Storage that also records
  `lastWriter = msg.sender`) and [L11_2_Storage_everyone.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_2_Storage_everyone.sol)
  (`mapping(address => uint256) public numberOf`, one number per sender) are this step in code; he doesn't open them in the video.

## 5. ClassCoin: a whole coin in 10 lines [10:12]

He won't teach Solidity variable by variable: "if you already know one programming language, learning the other is quite easy."
[L11_3_ClassCoin.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_3_ClassCoin.sol):

```solidity
contract ClassCoin {
    mapping(address => uint256) public balanceOf;

    constructor() {
        balanceOf[msg.sender] = 1000;     // runs once, at deploy: the deployer gets all 1,000
    }

    function transfer(address to, uint256 amount) public {
        balanceOf[msg.sender] -= amount;  // my row goes down
        balanceOf[to] += amount;          // the receiver's row goes up
    }
}
```

- **constructor** [13:22]: a function that runs **only once**, when you deploy.
- **`msg.sender`** [13:47]: the address that sent this transaction. Solidity fills it in and **nobody can fake it, because the transaction is signed**.
  Like `message.from_user` in a Telegram bot (aiogram). It is the whitepaper's **"A agrees"**: only A's own signature can move A's row.
- **`transfer(to, amount)`** [15:11]: have 1,000, send 10 → 990, and the receiver's row grows. *"That's the beauty of contracts. Everything is coding."*
- **No ETH moves** [17:17]: two numbers inside one contract change, nothing else. "You can contractify everything."

## 6. Run it: Account 1 sends 250 [17:42]

- After deploy: Account 1 = **1,000**, Account 2 = 0. `transfer(Account 2, 250)` → **750 and 250**.
- The transaction's data is **68 bytes** [18:59]: **4** bytes `a9059cbb` (which function: `transfer(address,uint256)`) + **32** bytes `to`
  (padded) + **32** bytes `amount` (250 = `0xfa`, padded). He also shows the contract's **bytecode** in Remix [19:51].
- **Gas** [20:18]: **21,000** (any transaction) + **572** (the 68 bytes) + **28,314** (running `transfer`) = **49,886 gas**.
  - The 572 is the calldata price, 16 per non-zero byte and 4 per zero byte: (4 + 20 + 1) × 16 + (12 + 31) × 4 = 400 + 172 = **572** ✓.
- Not one wei of ETH moved, yet a coin did. "Without moving cents in Ethereum, you have $80 billion inside Ethereum: USDT."

## 7. A rule and an announcement: `require`, `event`, `emit` [21:37]

Anyone can call `transfer`, so we add a check and a notice.
[L11_4_ClassCoin_rule.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_4_ClassCoin_rule.sol) adds the `require`;
[L11_5_ClassCoin_event.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_5_ClassCoin_event.sol) adds the event:

```solidity
event Transfer(address indexed from, address indexed to, uint256 amount);

function transfer(address to, uint256 amount) public {
    require(balanceOf[msg.sender] >= amount,
            "ClassCoin: not enough coins");   // the whitepaper's "A must have X"
    balanceOf[msg.sender] -= amount;
    balanceOf[to] += amount;
    emit Transfer(msg.sender, to, amount);   // one announcement in the log
}
```

- **`require(check, "message")`** [22:57]: if false, **stop, revert everything, return the message**. "We use it in almost every contract."
  *Like a cashier who checks your balance first and tells you why the payment failed.*
- **`event`** = the shape of an announcement; **`emit`** sends one into the transaction's **log**, where wallets look, **not into storage**.
  *Like the bank's SMS: your balance is in the book; the SMS is a separate, cheap message.*
- **`indexed`** [25:36]: puts the field on the log's label so a wallet can search "every transfer **to** me". Like a database index.
  The amount isn't indexed: nobody searches by amount.

## 8. Break the rule [26:59]

Account 2 owns 250 and tries to send 1,000: `require` is false, the transaction stops before any row is touched, and the sender reads
*"ClassCoin: not enough coins"*, because the programmer wrote that sentence.

| | Good transfer (Account 1 sends 250) | Bad transfer (Account 2 sends 1,000) |
|---|---|---|
| status | **1**: done | **0**: failed, reverted |
| what comes back | nothing | `"ClassCoin: not enough coins"` |
| gas used | **52,053** | **24,695** |
| balances after | 750 · 250 · 0 | 750 · 250 · 0, unchanged |
| the world sees | one announcement in the log | no announcement |

**A failure is not free** [27:25]: "the really bad news": on Sepolia or mainnet the gas is really paid, because somebody else's computer ran
your code. A good wallet like MetaMask checks beforehand and warns you.

## 9. Inside the announcement: topics [29:38]

- A log has an **address** (the contract), **topics** (searchable labels) and **data**.
- **Topic 0** = the hash of the event's **name and types**, its fingerprint: keccak256(`"Transfer(address,address,uint256)"`) = `0xddf252ad…`.
  **Topic 1** = from (Account 1), **topic 2** = to (Account 2), **data** = `0x…fa` = 250 (not indexed).
- The announcement cost **1,955 gas** (52,053 with it vs 50,098 without), cheap because nothing goes into storage.
- **Publish/subscribe** [31:24]: from computer networks and his IoT class. He opens **Node-RED** [32:18]: a Raspberry Pi subscribes to topic
  `RoomLamp`; the broker publishes "on" and the light turns on. A topic is just a label on each message.
- **How a wallet finds your coins** [34:47]: it watches **topic 2** for your address. When it matches, the wallet lights up: "you just received
  250 coins." Much easier than reading the whole log.

## 10. The same fingerprint on mainnet [35:15]

He opens mainnet block **26,420,616** on Etherscan: **443 transactions**, **404 logs** with topic 0 = `0xddf252ad…`.
The fingerprint and the 4-byte function ID **hash the name and types only**, so the same words give the same bytes [37:34].

| | ClassCoin (Remix VM) | Tether USD (USDT), mainnet |
|---|---|---|
| size | 1,000 coins, three accounts | ~84 billion tokens |
| function | `transfer`: `a9059cbb` | `a9059cbb`, the same 4 bytes |
| topic 0 | `0xddf252ad…` | `0xddf252ad…`, the same event |
| amount in data | 250 | 90,000,000 = **90 USDT** (6 decimals) |
| gas | 52,053 | 46,109 |

*"Our toy example speaks the same language as the real token."* (HW3 A.4(d) asks why topic 0 is the same for every ERC-20 transfer: this is why.)

## 11. Who decides the names? ERC-20 [39:17]

- Nothing forces the names. ClassCoin could say `send` or `pay` ("put your notice, click pay me"), but then MetaMask, Etherscan and every exchange
  would need special code just for it. Same names → one wallet supports every coin. *Like the plug and the socket: nobody owns the shape, everything fits.*
- **ERC** = Ethereum Request for Comments [41:02]: an EIP about **how contracts should look**, not about the chain's rules. **ERC-20**, proposed in
  **2015**, fixes the names a token must have. *"A promise about names, not a program."*
- The nine names: `name`, `symbol`, `decimals`, `totalSupply`, `balanceOf`, `transfer`, `approve`, `allowance`, `transferFrom`, plus events
  `Transfer` and `Approval`. **ClassCoin already has three** with exactly the same bytes [41:54]: `balanceOf`, `transfer`, event `Transfer`.
  It lacks name, symbol, decimals and **totalSupply** (how many exist), so **it isn't a real token yet**.
- **Whitepaper vs mainnet** [44:11]: ERC-20 says `transfer` must return **true**. USDC does; **USDT returns nothing**, so every wallet had to learn
  to accept both. "Not everyone follows it… it's just a promise."

## 12. `decimals` [43:41]

A token has **no decimal point**: the contract counts whole units of its smallest piece, and `decimals` says where to put the point when showing it.
ETH does the same with wei (18). **Shown value = raw number ÷ 10^decimals.**

| Token | decimals | totalSupply as the contract answers | with the point | the issuer says |
|---|---|---|---|---|
| USDT (Tether) | 6 | 84,296,691,994,493,958 | 84,296,691,994.49 | 1 token = 1 US dollar |
| USDC (Circle) | 6 | 44,428,039,898,455,098 | 44,428,039,898.45 | 1 token = 1 US dollar |
| XAUt (Tether Gold) | 6 | 827,417,630,000 | 827,417.63 | 1 token = 1 troy ounce of gold |
| BUIDL (BlackRock fund) | 6 | 170,275,395,777,549 | 170,275,395.77 | 1 token = a $1 share of a fund |

Six decimals let USDT represent tiny payments [45:40]. (The slide's last column truncates: BUIDL is really …395.777549.)

## 13. Nobody writes a token by hand: OpenZeppelin's ClassToken [47:28]

**OpenZeppelin**: a free public library of contract code, read and tested by thousands. Import it and you get the whole standard.
[L11_7_ClassToken.sol](../../../resources/week10%20-%20Tokens%20source/contracts/L11_7_ClassToken.sol), the base of **HW3's `MyToken.sol`**:

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol";

contract ClassToken is ERC20 {
    constructor() ERC20("ClassToken", "CLS") {
        _mint(msg.sender, 1000 * 10 ** 18);   // 1,000 tokens × 10^18 smallest pieces
    }
}
```

- "Pay attention: it's a **token** now, not a coin" [48:21]. `is ERC20` brings all nine names, the rule and the announcements already written.
- `_mint(msg.sender, 1000 * 10 ** 18)`: creates 1,000 tokens for the deployer. With **18 decimals** that is 1,000 × 10¹⁸ smallest pieces.
  (HW3: your supply and payment are typed with **18 extra zeros**.)
- What we got [49:16]: **~3.5 KB of program (3,554 bytes) from 8 lines**; name ClassToken, symbol CLS, decimals 18.
  Deploy **939,798 gas**; a transfer of 250: **52,189 gas** vs ClassCoin's 52,053.
- *"Real tokens are assembled from tested parts."*

## 14. Permission to spend: `approve`, `allowance`, `transferFrom` [50:10]

- `transfer` moves only the **caller's own** tokens. A shop or exchange contract can't press your button, so you give permission once and it collects later.
  - **`approve(spender, amount)`**: I let this address spend up to `amount` of my tokens.
  - **`allowance`**: how much is still allowed.
  - **`transferFrom(from, to, amount)`**: the spender moves them.
- The contract now keeps **two tables**: balances and allowances. Shop example [51:04]: you own 1,000, `approve(shop, 100)`; the shop spends 60 → 40 left,
  and you sign nothing more.
- **Run it with three accounts** [53:21]. Account 1 owns, Account 2 spends, Account 3 only receives:

| # | Who signs | Call | Result | Gas |
|---|---|---|---|---|
| 1 | Account 1 | `approve(Account 2, 100)` | allowance = 100; one `Approval` announcement | 46,940 |
| 2 | Account 2 | `transferFrom(Account 1, Account 3, 60)` | Account 1: 690 · Account 3: 60 · allowance left **40** | 58,426 |
| 3 | Account 2 | `transferFrom(Account 1, Account 3, 50)` | **fails**: 50 > 40, gas still burned | 25,799 |
| 4 | Account 3 | `transferFrom(Account 1, Account 3, 1)` | **fails**: no allowance at all | 25,787 |

In steps 2 and 3 **the owner signed nothing**: the permission was enough. (Account 1 starts at 750 from section 6, so 750 − 60 = 690.)

## 15. The danger: a permission with no limit [54:42]

- Many apps ask you to approve the **largest possible number**, 2²⁵⁶ − 1, so they never have to ask again. In about five minutes of mainnet
  he counted **107 unlimited** approvals (slide: 107 of 739 in 25 blocks).
- **The scam**: a fake site asks for one signature; you give unlimited access; your balance doesn't change, everything looks fine; later the spender
  calls `transferFrom` and takes everything. The thief never needed your key.
- Defence: **read what you sign**; **approve only what you need**; **`approve(spender, 0)` cancels** the permission.
- *"An approval is a signed blank cheque if it has no limit."*

## 16. Stablecoins: can code be a real dollar? [56:31]

**Stablecoin**: a token built to keep one price, usually **1 US dollar**. The simplest kind [57:51]: a company takes a real dollar and creates
one token; give the token back and it destroys it and returns the dollar.

| Kind | What stands behind 1 token | Example | What can go wrong |
|---|---|---|---|
| backed by dollars | dollars and US government debt, held by a company off the chain | USDT (Tether), USDC (Circle) | you must trust the company's reserves and its bank (auditors and contracts help) |
| backed by crypto | more than $1 of ETH or other tokens, locked in a contract | DAI | the locked crypto can fall in price |
| algorithm only | nothing: code creates and destroys tokens to push the price | TerraUSD (UST) | it fell far below $1 (May 2022) and never came back; holders lost their savings |

*"A stablecoin is a promise. What matters is who keeps the promise."*

## 17. A decentralised chain, a centralised token [60:32]

- Nobody can freeze your ETH or bitcoin, but **a token obeys its contract, and the contract obeys its owner**. Read the code, don't trust blindly.
- In **USDT's bytecode** [61:55]: `issue(uint256)` (create new tokens "when new dollars arrive") · `pause()` (stop **every** transfer) ·
  `addBlackList(address)` (**freeze one address**) · `isBlackListed(address)` (anyone may ask) · `owner()` (the one address allowed to call the first three).
  Allowed: ERC-20 only fixes the minimum names; an issuer may add its own functions.
- *"We started decentralised, but things are getting centralised."* A token is only as free as its contract allows.

## 18. Real-world assets (RWA) [63:14]

- A token that stands for something **outside** the chain: gold, a share of a fund, even a house. The thing stays where it is; only the **list of owners** moves on-chain.
- **XAUt**: 827,417.63 tokens, each one **troy ounce** (~31 g) of gold. **BUIDL**: BlackRock's fund holding cash and US government debt.

| The chain proves | The chain cannot prove |
|---|---|
| how many tokens exist | that the gold is really in the vault |
| who holds each one right now | that nobody else has a claim on it |
| every transfer since the first | that you can get it out tomorrow |
| what the owner is able to do (read the code) | → for these: an **auditor**, a **contract**, the **law** |

*"The token is perfect bookkeeping for an imperfect promise."* ("That's my beautiful sentence.")

## 19. One of a kind: ERC-721 and NFTs [66:52]

- **Fungible**: every unit equals every other. One 10,000-so'm note pays like any other; dollars, gold, ERC-20 tokens are fungible.
  A **concert ticket, a diploma, a house** are **not**.
- **ERC-721 / NFT** (2018): each token has a number, its **tokenId**, and `ownerOf(tokenId)` answers with one address. The table turns around:

| | ERC-20 | ERC-721 |
|---|---|---|
| The table asks | how many do you own? | who owns number N? |
| Shape | address → amount | tokenId → owner |

- Not just ape pictures, which once sold for a lot of money [67:19]. **ENS** (Ethereum Name Service) [69:08]: readable names ending in `.eth`, so you
  send to a name instead of 42 hex characters. Each name is one ERC-721 token that can be held, sent and sold: `vitalik.eth` → tokenId =
  keccak256("vitalik") → `ownerOf` → Vitalik's address.
- An ERC-721 contract also emits `Transfer`, but with the **tokenId as a fourth topic**: **8 of the 404** Transfer logs in that block had four topics.
- "An NFT is a row in the table that says this thing belongs to this address. That's it."

## 20. Three kinds of value, side by side [70:30]

| | ETH | an ERC-20 token | an ERC-721 token |
|---|---|---|---|
| Where the balance lives | in every account | one contract: address → amount | one contract: tokenId → owner |
| Who wrote the rules | Ethereum, changed by upgrades | whoever deployed the contract | whoever deployed the contract |
| The question you ask | the account's balance | `balanceOf(address)` | `ownerOf(tokenId)` |
| Can somebody freeze it? | **no** | only if the contract has such a function (USDT has) | the same |
| In block 26,420,616 | 222 plain payments | 396 transfers | 8 transfers |

396 + 8 = 404 ✓. *"Ethereum is the chain's own memory. Everything else is somebody else's problem."* On Etherscan, any token's **Read Contract**
tab answers name, symbol, decimals, totalSupply and balances, with no permission or account needed.

---

**Next: security.** How contracts like these get robbed, and how to defend them (HW3 Part B).
