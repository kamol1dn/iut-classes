# dApps and DeFi (Part 2)

**Blockchain · Week 12 · 57:11 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week12%20-%20dApps%20and%20DeFi%20(Part%202).txt) · Subtitles: [srt](../../vod/week12%20-%20dApps%20and%20DeFi%20(Part%202).srt)
Slides: [pdf](../../slides/week12%20-%20dApps%20and%20DeFi%20(slides).pdf) · Slide summary: [md](../week12%20-%20dApps%20and%20DeFi%20(slides).md) · Part 1: [md](week12%20-%20dApps%20and%20DeFi.md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 15, Part 2: beyond money, three small contracts, and what can go wrong.** It covers **Lido**, NFTs and Seaport,
a **DAO** (Uniswap's governor), the **ClassVote / ClassFund / ClassTicket** contracts and their test runs, more dApp kinds,
the **sandwich** attack and slippage, "who can switch it off?", and **the six questions** that became Term Project II (slides pp. 15–27).

---

## 🥚 Hidden messages and small print

- **Recorded before the project was published.** "I haven't yet published the project details" [53:51], and he ends with
  "I will stop here and **wait for the project details**" [57:08]. The handout went up the same day, so **the handout is the
  authority** wherever this video is vaguer.
- **Quiz announced** [16:56]: "I have to share with you the quiz… in the quiz you will have some of this" (said while
  showing the ClassVote code), and "in the quiz you can practise on this stuff" [17:31]. On ClassTicket [36:36]: "In the quiz I
  cannot ask you to do this, but **maybe I can ask a question**." **Expect weekly-quiz questions on the three contracts**:
  what each `require` does, why a refused call still costs gas, and what's missing from ClassTicket.
- ⚠️ **"We can do the exam on this day maybe, we'll see"** [17:13]. This **contradicts the handout and the syllabus**:
  Term Project II **replaces the final**, and there is **no final exam**. He was thinking aloud with the calendar open, before
  the handout was published. Go by the handout.
- **"You'll have three, four weeks"** [17:10]. The handout matches: files due **Sun 12-20** (3 weeks) and presentations **21–27 Dec** (about 4 weeks).
- **His Kickstarter story** [30:42–36:20]: in 2017 he paid **€150** for the **iBand**, a sleep headband for lucid dreaming.
  It was never delivered. He uses it to show the hole in ClassFund: once the goal is reached, **nothing stops the organiser
  taking the money and walking away**. Lucid-dreaming tangent: the reality checks are pushing a finger through your palm, or
  flicking a light switch (in dreams the light doesn't go off). The band flashes a red light, or plays a sound, when it detects REM
  sleep. He thinks he has a YouTube video on it.
- **"Try this at home"** [18:52]: run ClassVote in Remix, with Accounts 1 and 3 voting yes, Account 2 voting no, then Account 1 voting again.
- **"Don't skip the functions. Don't assume they're there. Read the library"** [41:14], about ClassTicket's missing `collect`.
- **Asides**: "yesterday another bank crashed, Fidelity Bank in the United States" [03:35] (not checked here; take it as an
  aside). The Bored Ape NFTs were "overhyped in the past, but still some people are using" them. Zuckerberg's metaverse "didn't
  live up to the promises". Tashkent ticket sellers are middlemen (the names are unclear in the audio) [43:05]. He searches live for
  whether **GTA 6** uses blockchain and finds only an NFT event page ("I think it's just the event") [46:35].
- ⚠️ **Misstatements and loose numbers** (checked against the slide summary):
  - **Sandwich**: he says "you should receive **90,000**" and "you will get **64,000** class tokens" [49:16, 50:05]. The
    slide (and the arithmetic) gives **90.909 CLS** and **64.103 CLS**. The bot's **166.667 CLS** and **2.315 ETH** are right.
  - **ClassTicket deploy "approximately 1 million gas"** [42:02]. The slide's Remix run says **1,944,418**, about 2 million.
    His "95,000 per ticket" fits only the **first** ticket (94,899). The next ones cost **77,799**.
  - **Uniswap governor "100 proposals"** [13:45]. The slide says **102**. Lido "16 billion dollars" is **16.7 B** on the slide.
  - **DAO: "No human can stop it… no way to embezzle"** [13:36]. That's too strong, and he contradicts it himself at [53:17]: token
    holders can vote to change the rules (Uniswap did in Dec 2025), and a contract with a pause, owner or proxy can be stopped.
  - **ClassFund, "if the goal is missed…"** [30:28]. The audio sounds like "it may not be refunded", and the slide says "money
    returned". Neither is exact. ClassFund has **no deadline** and refunds nobody automatically: each giver has to press `refund` themselves.
  - **Sablier** [44:10]: he describes it as both "second by second" and "every month… a certain amount". Sablier **streams
    continuously**; the monthly part is his salary analogy.
  - **Nexus Mutual** [44:56]: his examples are an earthquake and a car crash. From general knowledge, Nexus Mutual mainly
    covers **crypto risks** (smart-contract hacks, exchange failures), not cars. The mechanism (a common pot, members vote on
    claims) is right.

## Term Project II: what he adds to the handout

This video was recorded **before** the handout existed, so it says nothing about **team size, the poll, the ZIP, team.csv,
the zero rules, the 10-minute slot, the four questions or the grading table**. For all of those, see the
[TP2 brief](../../../homework/term-project-2/README.md). What the video does add:

- **Status and dates** [16:56–17:28]: "today I will share the details of the project, you can already start working on it", and "three,
  four weeks". ⚠️ **"We can do the exam on this day maybe"** contradicts the handout (no exam, the project *is* the final).
- **The six questions come straight from this lecture** [53:51]. "A good project answers all these six **in one sentence each**.
  **The last row is the most important one**." That last row is Q6, *what can the chain not prove?*, which the pitch must say
  out loud (4 pts). At [56:50] he says "what I will check… these questions you can answer". The handout grades them as 12 pts on the sheet + 4 in the pitch.
  He works all six for the three starters. These are **model answers** for the sheet:

  | Question | ClassVote | ClassFund | ClassTicket |
  |---|---|---|---|
  | What lives in the contract? | the question, the two counts, who voted | the goal, who gave how much | who owns which seat |
  | What stays off the chain? | the discussion, the website | the plan for the money | the concert itself |
  | Who holds the money? | nobody: there is none | the contract, until the goal is reached | the contract, **for ever: the bug** ("you have to avoid these kinds of bugs in your code") |
  | Who pays the gas? | each voter | each giver (slide: and the organiser) | each buyer |
  | Who can stop or change it? | nobody | nobody | nobody, "not even the person who takes the money" |
  | What can the chain not prove? | that one address is one student | that the money is spent well ("the organiser can take it and leave") | that the concert happens; if it's cancelled, **nobody can get the money back** |

- **The weak spot of each starter, in his words.** These match the handout's "gaps left on purpose", and closing one counts as your own rule:
  - **ClassVote**: "one student with three addresses votes three times… **maybe you have some solution**" [19:47–20:27]. That's
    an open invitation, and the handout's answer is a member whitelist. For token voting he suggests "make the tokens **not free**, then
    people think before buying more" [12:22].
  - **ClassFund**: the organiser can collect and vanish (his iBand story). "You can introduce an **oracle**… to check something
    outside the contract… but always there is some kind of disadvantage" [36:13]. Other changes he floats: Kickstarter lets you **over-fund**,
    ClassFund refuses it, and "you can slightly change the code" [29:22]. (Not in the video, but flagged in the slide summary and the TP2 brief: **no deadline**; adding one is a good own rule.)
  - **ClassTicket**: no `collect`, so "Ethereum will be **trapped in the contract forever**" [41:14]. Add a withdraw function with
    check → write → pay [24:36]. ⚠️ His price is **0.01 ETH**. The handout's floor rule 4 requires **≤ 0.001 ETH**, so change it.
    He likes that `transferFrom` allows **resale** [39:43] ("you can legally resell or give your ticket to a friend"). The handout's hard question
    asks the reverse: stop resale, or allow it at a fair price.
- **Gas, for the question "show me one transaction… how much gas, and why that much?"** He stresses that **a refused
  transaction still costs gas, because every node runs it** [19:20], and that every write to the chain is paid [41:56]. ⚠️ His numbers are
  Remix-VM figures (ClassVote deploy **471,527**, vote **66,448**, refused vote **24,123**; ClassTicket ≈ 1.94 M, first ticket ≈ 95 k).
  The handout's "estimates read from a Sepolia node" for the **same starter code** are far higher (ClassVote **~2.96 M**,
  vote **~240 k**, ClassTicket **~13.61 M**, ticket **~363 k**). This summary can't explain the gap. **Budget test ETH by the handout's
  bigger numbers**, and in the call quote the **Gas Used on your own Etherscan receipt**, not either table.
- **"Who can switch it off?"** [51:30] is the list behind the handout's question 2 ("who can stop or change it?"). If the website goes
  down, the contract still answers **"using Etherscan or Remix"** [52:04]. That fits the handout's "you do not need a website".
- **Ideas he names** [56:05]: "**start small, make it real**. Every idea is one of today's examples, just change it a little bit."
  He lists a club vote (one address per member), a fundraiser, event tickets, certificates, a class coin, and a team safe deal. "I will give you
  even more ideas" (the handout's list did). **Ideas he sounds keen on**: Uzbekistan's **Open Budget** citizen vote done as a
  DAO, "no corruption" [11:01] (but he warns vote-buying still works: "people are buying the votes of other citizens… the
  same thing can happen here"). Also the DAO generally ("my favourite" [10:18]) and NFT tickets that can't be faked. He asks
  "**which of these would be useful at INHA, in Uzbekistan?**" [43:26] about Polymarket-style bets, Sablier salary streams,
  a Nexus-style insurance pot, gold tokens, bug bounties and game items. **Cooler on**: Kickstarter-style trust, hyped NFT art, the metaverse.
  (In Part 1 he called prediction markets "quite shady".)
- **"In your projects maybe you will come up with something completely different"** [10:05]: own ideas are welcome. This matches the handout's "no approval needed".

## 1. Lido: staking for everyone [00:00]

- A validator needs **32 ETH**, **a computer that never sleeps**, and stake that stays locked. Most people have none of the three.
- **Liquid staking**: give **any amount** to a contract that stakes it with validators for you. You get **stETH** (your ETH +
  rewards) that you can sell or use at any time. It's like a **cloakroom tag**: it isn't the coat, but it proves the coat is yours.
- Asked of the chain [02:03]: name "Liquid staked Ether 2.0", an **ERC-20** "like in our homeworks". It manages **~9.7 M ETH**,
  the same as the stETH supply, and **only 0.15%** sits in the contract; the rest is working with validators. Largest project by money inside (**~$16.7 B**).
- **What you trust instead of a bank**: the contract, the validators it picks, and whoever can change its rules.
  *"A token can stand for locked money and still move freely."*

## 2. Beyond money: NFTs and a marketplace [04:06]

- **Marketplace = a contract that swaps an NFT for payment in one transaction** (atomic: both move or neither does). The
  seller never trusts the buyer, and nobody holds the goods in between.
- **OpenSea** is the company and the website. **Seaport** is the contract that actually trades. Any other website can call Seaport,
  so if OpenSea goes down, the contract still works.
- **Bored Ape Yacht Club** [06:17]: **10,000** tokens, one picture each. `ownerOf` is the whole ownership ("this image belongs to me, that's it").
  Seaport is **~23 KB** of code. He checked recently: in **50 blocks (~10 min), 7 sales** completed.
- **Names** (`vitalik.eth`, an ERC-721) and **games** (Axie Infinity; "like owning a car in GTA 6") [08:15].
  *If it's one of a kind and has an owner, it can be a token* (even the first tweet).

## 3. DAO: deciding together [10:11]

- **Decentralised Autonomous Organisation**: rules and money live in contracts, decisions are made by **vote of token holders**,
  and **the contract carries out the result** itself.
- **One token, one vote, not one person, one vote.** A holder of millions outvotes thousands holding one each.
- **His local example** [11:01]: Uzbekistan's **Open Budget** (citizens vote on which street's roads get fixed) as a DAO, with no
  middleman. But vote-buying works here too, and **ClassVote would need a rule of one address per student**. Even then, nobody stops a
  student opening a second account. A partial fix is to make tokens cost something.
- Execution [13:05]: "if the vote is to pay someone $10,000, the code sends it". (⚠️ "no human can stop it" is too strong; see above.)
- **Uniswap Governor Bravo** [13:45]: about 100 proposals (slide: 102). You need **1,000,000 UNI** behind you to propose, and **40,000,000 UNI (4%)** "for"
  votes to pass. Decision of **December 2025**: **part of every swap's fee now goes to the protocol** [14:29].

## 4. Build it: ClassVote, a vote in 15 lines [15:30]

"Come on, guys, if you studied any programming language, this is quite easy." (This is exactly the starter `ClassVote.sol`.)

```solidity
contract ClassVote {
    string public question;
    uint256 public yes;
    uint256 public no;
    mapping(address => bool) public voted;

    constructor(string memory q) { question = q; }   // memory: exists only while the constructor runs

    function vote(bool agree) public {
        require(!voted[msg.sender], "ClassVote: already voted");   // !  = "not": hasn't voted yet
        voted[msg.sender] = true;
        if (agree) yes += 1;
        else no += 1;
    }
}
```

- `voted` works like Term Project I's Guestbook: **one entry per address**.
- **Run** [18:45]: Accounts 1 and 3 vote yes, Account 2 votes no, and Account 1's second try fails with "already voted".
- **Gas** [19:02]: deploy **~471,000** (slide 471,527), first vote **~66,000** (66,448), and the **refused** vote still pays (24,123),
  "because someone is running this function". So don't waste gas voting twice.
- **Weak point** [19:47]: **one student with three addresses votes three times.** The chain sees addresses, not people. That's by design.

## 5. Build it: ClassFund, a fundraiser with refunds [20:29]

- **Kickstarter** (not a blockchain): people chip in, and the project starts when the goal is met. Example: a knife asking **$60,000**,
  ~5,100 backers, 21 days [21:49]. The risk is that the owner stops working, or the platform withholds the money.
- **The rules** [22:30]: anyone may `give` until the goal is reached. **Before** that, anyone may take their own money back. **After** it,
  only the organiser may `collect`, all at once, and nobody can get a refund.

```solidity
contract ClassFund {
    address public organiser;
    uint256 public goal;
    uint256 public raised;
    mapping(address => uint256) public given;

    constructor(uint256 goalWei) { organiser = msg.sender; goal = goalWei; }

    function give() public payable {                       // the donation button
        require(raised < goal, "ClassFund: goal already reached");
        given[msg.sender] += msg.value;
        raised += msg.value;
    }

    function refund() public {                             // check → write 0 → pay
        require(raised < goal, "ClassFund: goal reached, no refunds");
        uint256 amount = given[msg.sender];
        require(amount > 0, "ClassFund: nothing to refund");
        given[msg.sender] = 0;
        raised -= amount;
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "ClassFund: payment failed");
    }

    function collect() public {                            // the organiser's button
        require(msg.sender == organiser, "ClassFund: only the organiser");
        require(raised >= goal, "ClassFund: goal not reached");
        (bool ok, ) = organiser.call{value: raised}("");
        require(ok, "ClassFund: payment failed");
    }
}
```

- **"As I told you in the security lecture, don't immediately refund the money"** [24:36]. **Check, write zero, then pay**, so
  there's no re-entrancy robbery. *The rules of the fund are the code, and nobody can change them halfway.*
- Real ones exist: **Juicebox** ("light enough for a group of friends") [26:44].

## 6. Run it: goal 5 ETH, three accounts [26:50]

Account 1 is the organiser; Accounts 2 and 3 are donors. (Gas figures are from the slide.)

| # | Who and what | Result | Pot |
|---|---|---|---|
| 1 | Account 2 gives 3 ETH | done (68,135 gas) | 3 |
| 2 | Account 3 gives 1 ETH | done (51,035) | 4 |
| 3 | Account 3 gets "cold feet": refund | done; goal not reached, so allowed (it still pays gas) | 3 |
| 4 | Account 1, "greedy", collects early [28:23] | **failed**: goal not reached | 3 |
| 5 | Account 3 gives 2 ETH | done; **goal reached** [28:46] | **5** |
| 6 | Account 2 wants a refund | **failed**: goal reached, no refunds | 5 |
| 7 | Account 2 gives 1 ETH more | **failed**: goal already reached (Kickstarter would accept it) | 5 |
| 8 | A "thief" (Account 3) presses collect [29:39] | **failed**: only the organiser | 5 |
| 9 | Account 1 collects | done: 5 ETH to him | 0 |

**Every "failed" is a `require` doing its job: nobody had to be trusted.** But see §7: once step 9 is done, nothing forces delivery.

## 7. His Kickstarter story: the iBand [30:42]

He backed the **iBand** in **2017** for **€150**. It's a headband that detects REM sleep and flashes a red light or plays sounds
so you realise you're dreaming (lucid dreaming, "like Inception"). The goal was $50,000 and it raised far more. **It never arrived.** Kickstarter
warns that your money may never come back. Other campaigns he shows [35:16] are a Mac keyboard, a watch-to-smartwatch kit, and a two-temperature bed.
**The same thing can happen with ClassFund**: "No one is stopping the organiser to take the money when everything is reached and go away."
An oracle could help, but every fix has a drawback [36:13].

## 8. Build it: ClassTicket, concert tickets as NFTs [36:42]

```solidity
import "@openzeppelin/contracts@5.6.1/token/ERC721/ERC721.sol";   // the standard NFT recipe

contract ClassTicket is ERC721 {
    uint256 public price = 0.01 ether;      // ⚠️ TP2 requires ≤ 0.001 ETH
    uint256 public seats = 100;
    uint256 public sold;

    constructor() ERC721("INHA Spring Concert", "TKT") {}

    function buy() public payable {
        require(msg.value == price, "ClassTicket: wrong price");   // exactly the price, no change given
        require(sold < seats, "ClassTicket: sold out");
        sold += 1;
        _mint(msg.sender, sold);                                     // creates ticket #sold, recorded for good
    }
}
```

- **Run** [39:21]: Account 2 pays 0.01 and gets ticket 1. Account 3 pays 0.005 and **fails**, then pays 0.01 and gets ticket 2. With
  **`transferFrom`** (from the library) Account 2 gives ticket 1 to Account 3, so tickets can be resold or gifted [39:43].
- **Why it beats a PDF or a screenshot** [40:40]: a scammer can sell one screenshot to ten people. The guard at the door **asks the
  chain who owns ticket 2** and checks your wallet's address. "You cannot fake it", and the cryptography makes faking expensive.
- **What's missing?** [41:14] ClassFund had `collect`, but ClassTicket doesn't, so **the ticket money is trapped in the contract
  forever**, even for the concert organiser. "Don't assume they're there. Read the library."
- **Gas** [42:02]: deploy "≈ 1 million" (⚠️ slide **1,944,418**, since the ERC-721 rules come along), and **~95,000** per mint (the first ticket; later ones 77,799).
- The payoff: fakes are gone, bots can't buy all the supply in a second, fans can resell, and there's no middleman [42:57].
  *A ticket is an NFT with a price and a seat count.*

## 9. More examples, one line each [43:17]

Each one is **a list, some money, and rules about who may move it when**. "That's the recipe for your own."

| Kind | Example | What the contract does |
|---|---|---|
| prediction market | **Polymarket** (on another chain, Polygon) | holds bets; pays winners when an **oracle** reports the real-world result |
| payment over time | **Sablier** | releases salary at a constant rate; the worker takes what's earned so far |
| insurance | **Nexus Mutual** (~$76 M inside) | members pay into a common pot; members **vote** whether a claim is real |
| real-world assets | gold / fund tokens | a list of owners; the company keeps the gold |
| bug bounty | 2 projects listed | pays automatically whoever proves a bug |
| games | 29 projects listed | items and characters as NFTs the player owns outside the company |

*"Rules, money and a list: everything else is just design."*

## 10. What can go wrong 1: the sandwich [47:32]

(Data source: DefiLlama.) **Front-running**: your transaction waits in public for a few seconds before entering a block. A **bot** sees it,
**buys just before you** (raising the price), lets you buy at a worse price, then **sells just after**. Nothing is hacked: it's three allowed calls in a chosen order.

Pool: **10 ETH × 1,000 CLS = 10,000** (x · y must stay 10,000). Alone, 1 ETH would get you **90.909 CLS**.

| Order | Who | Does | Gets | Pool after (ETH / CLS) |
|---|---|---|---|---|
| 1 · front | bot (Account 3) | buys with 2 ETH | **166.667 CLS** | 12 / 833.333 |
| 2 · victim | you (Account 2) | buy with 1 ETH | **64.103 CLS** instead of 90.909 | 13 / 769.231 |
| 3 · back | bot | sells 166.667 CLS | **2.315 ETH** for its 2 ETH | 10.685 / 935.897 |

**Defence: send the least you'll accept with your swap** [51:03]. With a minimum of **90 CLS**, the swap fails instead of being
robbed ("price moved"). Websites call this **slippage**.

## 11. What can go wrong 2: who can switch it off? [51:30]

| Part | Who runs it | Can it be stopped? |
|---|---|---|
| the website | a company or team | yes, but the contract still works. "If you studied this course you can get your money back using **Etherscan or Remix**"; ordinary people would struggle |
| the node behind the wallet | usually a company | it can refuse you; use another |
| the contract | nobody, or its admin | only if it has a **pause, an owner or a proxy** |
| tokens inside | their issuers | **USDT** can pause/freeze; **USDC** can replace its program (proxy) |
| the price | the oracle's signers | they decide "the price" |
| order in a block | whoever builds the block | they choose the order (the sandwich), but **can't break your minimum** |
| the rules | token holders, by vote | yes (Uniswap's fee, Dec 2025) |

*Before you trust a dApp, or build one, go down this list.*

## 12. Before you build: the six questions [53:51]

The table is in the **Term Project II** section above. **"A good project answers all six in one sentence each. The last row is the most
important one."** *"Code settles who may do what; people still settle whether it was worth doing."* [55:58]

## 13. Ideas from today's bricks [56:05]

**"Start small, make it real."** Each idea is one of today's examples, changed a little: a **club vote** (one address per member), a
**fundraiser** for an event, **event tickets**, **certificates**, a **class coin**, and a **team safe deal**. "The project rules come
separately… I will give you even more ideas." He stops to wait for the project details [57:08].

---

**Next (per the slides): scaling.** *"Sixty million gas per block for the whole world. How can that be enough?"*
