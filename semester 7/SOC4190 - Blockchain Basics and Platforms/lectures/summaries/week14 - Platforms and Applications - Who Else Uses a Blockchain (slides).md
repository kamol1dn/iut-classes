# Week 14: Platforms and Applications: Who Else Uses a Blockchain? (slides)

**Blockchain · Week 14 (follows "Lecture 16", so presumably Lecture 17) · 37 pages · Dr. Jalolliddin Yusupov · dated 12/13/2026 · online, asynchronous**
Source: [week14 - Platforms and Applications - Who Else Uses a Blockchain (slides).pdf](../slides/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).pdf) *(5.9 MB)*.

> **This summary is from the slides only.** This week's two VODs are still downloading and have not been transcribed,
> so nothing he says out loud is here yet. Most pages are pictures, so the tables below were read off rendered pages.

Pages 6 and 9–17 have a **"SOC4190 2025"** footer. They are last year's slides on permissioned blockchains (consensus, pBFT, Raft),
reused here. The rest is new for 2026.

**Quiz 4** (3%, "the last quiz") opens **Wed 12-16 10:00** and closes Wed 12-23 23:59: 1 hour, 1 attempt. This is the
latest deck, so it is probably on this lecture. **Answer format:** a dot for decimals, no commas or spaces inside numbers
(`38.386`, `92046500`).

---

## The one-line story

From 2016 on, everyone wanted "blockchain, not Bitcoin": the record without the coin or the strangers. Most of those projects
closed, and it was rarely because the technology failed. A **six-question test** shows why. Where a trusted party already
exists, a database wins. Where known rivals share a record, a **permissioned (consortium) chain** like **Hyperledger Fabric** can
work, if nobody owns it. The use that really caught on is **stablecoins**, digital dollars on public chains (**245.4 billion
dollars** on 4 chains today). **Blockchains won where strangers move value; where a trusted party existed, a database won.**

## Part 1 · Who else uses it (p. 2–3)

**The iced-tea company (p. 2):** in December 2017 a small American iced-tea company added the word **blockchain** to its name
(Long Blockchain). On **21 Dec 2017** its shares closed up **more than 183%**. It owned no blockchain. Within two months **Nasdaq** began
to delist it for misleading investors. In **2021 three people** were charged with insider trading on the name change.
Compare: **245.4 billion** digital dollars on 4 chains, measured today.

The lecture's five questions: (1) why did everyone want one? (a word that sold shares) · (2) when is it the right tool? (six questions) ·
(3) what do companies build? (a chain with a guest list) · (4) what failed, what caught on? (real stories of both) ·
(5) which other platforms? (seven chains, measured).

**Ten years of a promise (p. 3):**
- **"Blockchain, not Bitcoin"** (around 2016): keep the database nobody can secretly rewrite, forget the coin. Companies wanted the record without the strangers.
- **What they found out:** the coin and the strangers were not the problem, **they were the point**. Without them a blockchain is a slow database shared by people who must agree on who runs it.

| When | What happened |
|---|---|
| 2015 | Honduras: land titles on a chain, stalled by December |
| 2017 | Walmart traces mangoes in 2.2 seconds |
| Dec 2017 | an iced-tea firm renames itself "Blockchain" |
| 2018–19 | TradeLens, Libra, bank networks: the big launches |
| 2022–23 | TradeLens, Libra, Australia's exchange, bank networks end |
| 2025 | IBM drops Food Trust; Brazil drops its chain |
| 2026 | 280 billion stablecoin dollars; banks open ledgers |

"First the word, then the company networks, then the graveyard; what grew quietly was money moving on public chains."

## Part 2 · The hype and the test (p. 4–7)

**Use case (p. 4):** a real job that a tool does for real people. "Blockchain for X" is a slogan. A use case says **who writes, who
reads, and what goes wrong without it**. *(Prompt: your university keeps your grades in a database. What would a blockchain add?)*

| What we learned this semester | What it gives you | What it costs you |
|---|---|---|
| every node keeps a full copy (Bitcoin, Ethereum) | no single owner can lose it or switch it off | thousands of computers store the same data |
| blocks are chained by hashes | changing the past is visible to everybody | mistakes stay too: no "undo" button |
| everybody runs the same rules (the EVM) | nobody needs to trust the operator | every transaction is checked many times: slow, and it has a fee |
| anyone can join with a key | strangers can deal with each other | a lost key is lost money; a thief needs no permission either |
| everything is public | anyone can check | your competitors can read it too |

**Trusted third party (p. 5):** somebody everybody in the deal is willing to trust to keep the record honestly: a bank, a court, a
land office, a university. **If such a party exists and stays online, use its database.**

**The test (p. 5):** from **Karl Wüst (ETH Zurich) and Arthur Gervais (Imperial College London), "Do you need a Blockchain?", 2018**.
One picture, six questions; **four of its seven endings say: do not use a blockchain.**

| # | Question | Answer that ends it | Ending |
|---|---|---|---|
| Q1 | Do you need to keep a shared record? | no | a file or a normal app |
| Q2 | Do several parties write to it? | no | a normal database |
| Q3 | Is there NOBODY all of them would trust? | there is somebody | let them keep the database |
| Q4 | Are all the writers known? | **unknown** | **a PUBLIC chain** (Bitcoin, Ethereum) |
| Q5 | Do the writers distrust each other? | they trust each other | a shared database is enough |
| Q6 | Must outsiders be able to check it? | **yes** → **PUBLIC, with a guest list** · **no** → **PRIVATE, with a guest list** | permissioned chain |

So: **three "yes" before Q4, or a blockchain does not earn its price.** Most ideas leave at Q2 or Q3.
Known writers who distrust each other point to a chain with a guest list; strangers point to a public chain.

**Introduction to permissioned blockchains (p. 6, 2025 slide):** a **permissioned blockchain** is an invite-only network. It restricts
who can take part and what role each can play. Access is controlled by **a set of rules**, and **participants are known** to one another.
Six key attributes: (1) access control · (2) centralized governance · (3) identity management · (4) data privacy · (5) immutability ·
(6) flexibility and scalability.
Disadvantages of permissionless chains: less privacy (fully transparent; anonymity makes bad actors hard to identify) · low
performance and scalability (few TPS, high fees) · not energy efficient (network-wide verification).

**Four everyday cases (p. 7).** Chip colours: green = yes · red = no, leave for a database · blue = no, and it points to a kind of
chain (Q4: public, Q6: private) · grey = never reached.

| The case | Through the test | Verdict |
|---|---|---|
| your grades at the university | Q1 ✓ · **Q2 ✗** | only the university writes them: **a database** |
| a shared shopping list of five flatmates | Q1 ✓ · Q2 ✓ · **Q3 ✗** | they trust a shared app on one company's server: **a database** |
| sending 200 dollars from Seoul to a family in Tashkent | Q1 ✓ · Q2 ✓ · Q3 ✓ · **Q4 ✗ (blue)** | strangers, no bank common to both: **a public chain** (Part 5 shows it is used) |
| five banks settling with each other each night | Q1–Q5 ✓ · **Q6 ✗ (blue)** | known members, no common boss, no outsiders: **a chain with a guest list** |

## Part 3 · A chain with a guest list (p. 8–21)

**Consortium (p. 8):** a group of companies that agree to run something together. Each member runs a node; an agreed list decides who
may join. A **consortium chain** is a permissioned chain owned by such a group. (From the forks lecture: public = anyone reads, writes,
runs a node; private = one company holds every key; permissioned = a list decides who may do what.)

| | Public (Ethereum) | Consortium (five banks) | Private (one company) |
|---|---|---|---|
| who may run a node | anyone | the members | the company |
| who may write | anyone who pays the fee | members, by the rules they signed | the company |
| who may read | anyone | members; sometimes a regulator | the company |
| who you are | a key, no name | a key **and** a certificate with your company's name | an employee login |
| how they agree on the next block | proof of stake: thousands of validators | a vote among a handful of known nodes | no need: one owner |
| is it still a blockchain? | yes | yes, if members check each other | barely: a database with extra steps |

### Consensus (p. 9, 2025 slide)

A **consensus mechanism** is the protocol ("set of rules") that lets the distributed nodes **reach agreement on the validity and order
of transactions**, so every copy of the ledger is identical. It sets the system's speed, security, scalability and energy use.
The questions it answers: how does the network agree what to write? how do all agree on the state? what stops a fraudulent
transaction? what if two valid transactions are proposed at the same time?

**Public vs permissioned:** because all participants are known, there is no need for an expensive "puzzle" (proof of work) against bad
actors; **voting-based protocols** are enough. The goal shifts from stopping anonymous **Sybil attacks** to keeping the system working
even if some **nodes fail** (crash or act maliciously).

| Consensus algorithm | Raft | pBFT | PoW |
|---|---|---|---|
| environmental trust | high | relatively high | low |
| energy consumption | low (communication) | high (communication) | very high (communication + mining) |

### pBFT, practical Byzantine Fault Tolerance (p. 10–12, 2025 slides)

- Byzantine problem: **traitor nodes send conflicting messages**, leading to a wrong result. Why study it: extreme fault tolerance is
  needed (Bitcoin; **Boeing 777 and 787** flight controls), and it has driven research since the 1980s.
- **pBFT** is a **leader-based** protocol with a multi-stage vote. Nodes are ordered: one **primary (leader)**, the rest **secondary (backup)**
  nodes. All honest nodes reach consensus by majority rule, even with malicious nodes present.
- **If f nodes are faulty, 2f + 1 non-faulty nodes are needed.** **2f + 1 = minimum honest nodes; 3f + 1 = minimum total nodes.**
  Hence **no solution for 3 generals and 1 traitor** (3 < 3·1 + 1 = 4).

**The phases (p. 11):** Request → Pre-prepare → Prepare → Commit → Reply (the slide says "4 phases"; the diagram has five columns).

| Phase | What happens |
|---|---|
| Request | a client sends a transaction to the leader |
| Pre-prepare | the leader bundles it into a block, gives it a **sequence number**, broadcasts to all replicas |
| Prepare | replicas validate it and broadcast a "prepare" vote to all others ("I received it and it looks valid") |
| Commit | with "prepare" votes from **at least two-thirds** of the network, a replica broadcasts a "commit" vote |
| Reply | with "commit" votes from two-thirds, the block is final: execute, write to the ledger, reply to the client |

**pBFT in blockchain terms (p. 12):** client request = a user's transaction ("send 10 coins") · primary node = the **block proposer** for this
round · the 3-phase process = the vote to validate and add the block · final commit = block added, state updated on every node.
If a malicious primary sends Block A to half the network and Block B to the other half, the **Prepare** phase catches it: nodes compare,
reject both and **elect a new primary**.

### Raft, crash-fault tolerant (p. 13–16, 2025 slides)

- **Crash fault tolerant:** nodes may halt or disconnect, and the system keeps one state of truth.
- **Raft:** by **Diego Ongaro and John Ousterhout, Stanford, 2013**. Main goal: **understandability**. Keeps making progress as long as
  **at least half** of the nodes are available (in practice a majority must answer, e.g. 3 of 5).
- Three steps: **leader election** → **log replication** → **commit**.

**Phase 1, leader election (p. 14):**
1. All nodes start as **Followers** in **Term 1**.
2. Each Follower has a **randomized election timeout (e.g. 150–300 ms)**: how long it waits for a leader's heartbeat.
3. The first whose timeout expires **increments the Term** (1 → 2), becomes a **Candidate**, **votes for itself**, sends **RequestVote** to all.
4. A Follower that has not voted in this Term votes yes and resets its timeout.
5. A Candidate with votes from a **majority (e.g. 3 of 5)** becomes **Leader**.
6. The Leader sends periodic **heartbeats** (empty **AppendEntries** messages): "I'm the boss", and they stop the Followers' timeouts.
7. Split vote (two Candidates at once, no majority): timeouts expire, Term goes up (to 3), new election. Random timeouts make repeats unlikely.

**Phase 2, log replication (p. 15):** client sends an entry to the Leader → Leader appends it locally as **uncommitted** → sends
AppendEntries to Followers → each Follower appends (uncommitted) and sends an **ACK** → with ACKs from a **majority (3 of 5)** the Leader
**commits** (in blockchain terms: the transaction is final) → it **tolerates the failure of the rest (2 of 5)** → the next heartbeat carries
the **commit index** → Followers commit → the Leader replies to the client. Demo: deniz.co/raft-consensus.

**Raft in blockchain terms (p. 16):** Leader = block proposer/producer (only it creates blocks) · log entry = transaction (the Leader batches
many into one entry, a block) · replicated log = the blockchain ledger · commit = block finality.
**Where used:** **Hyperledger Fabric's ordering service** can run Raft: "Orderer" nodes agree on the order before "Peer" nodes validate.

**Raft vs pBFT (p. 17):**

| Feature | Raft (crash-fault tolerant) | pBFT (Byzantine-fault tolerant) |
|---|---|---|
| assumes | nodes are **honest** but can **fail** (crash, go offline) | nodes can be **malicious** (lie, cheat, attack) |
| trust model | "I trust *you*, but I don't trust your *server*." | "I don't trust *you* OR your server." |
| tolerance | a simple **majority** (e.g. 3 of 5) | a **supermajority** (e.g. 3 of 4, or 5 of 7) |
| performance | **very fast**: fewer messages | **slower**: 3-phase, all-to-all messages, lots of traffic |
| use case | **private chains**, all members trusted (departments of one company) | **consortium chains**, members are competitors (different banks) |

- **Supermajority:** the share of "yes" votes reaches a quorum q above 50%, usually **q = ⅔**: **y / (y + n) ≥ q**.
- **(Non-super) majority:** **y > n** but y / (y + n) < q. An absolute majority need not be a supermajority: then a ⅔ quorum fails.

### How many liars can a group survive? (p. 18)

**The rule:** with **n** members of whom up to **f** may lie, BFT agreement works when **n ≥ 3f + 1**. A decision needs more than two
thirds, **2f + 1** votes, so that any two honest majorities overlap in an honest member.
**Liars it survives: f = (n − 1) ÷ 3, rounded down. Votes needed for a decision: 2f + 1.**

| Members n | Liars it survives f | Votes needed 2f + 1 | Example |
|---|---|---|---|
| 3 | 0: one liar can already split the group | 3 *(see note)* | three flatmates: one liar wins every argument |
| 4 | 1 | 3 | four banks: one may be hacked |
| 7 | 2 | 5 | a seven-member consortium |
| 180 | 59 | 119 | **Cosmos Hub** today: a public chain that agrees this way (votes weighted by stake), a block every **5.6 s** |

Checked with python: f and 2f + 1 match for n = 4, 7, 180. **Note:** for n = 3, 2f + 1 = 1, but the slide writes 3 (all three, which is
"more than two thirds" of 3). For n = 180, "more than two thirds" would be ⌊2·180/3⌋ + 1 = 121, but the slide uses 2f + 1 = 119. When n
is exactly 3f + 1 (4, 7, 10, 13 …) the two agree. **In a quiz, use the slide's formula (f = ⌊(n − 1)/3⌋, then 2f + 1) unless the question
words it otherwise.**
Ethereum is the same idea: its blocks become final after a **two-thirds vote of the stake**, with thousands of validators instead of five banks.

### Hyperledger Fabric, the companies' blockchain (p. 19–21)

**Hyperledger Fabric:** a blockchain platform for companies, open source, **no coin**. Every member is known by a **certificate**;
contracts are in ordinary programming languages. Kept by **LF Decentralized Trust**, the Linux Foundation's home for such projects
(since **Sept 2024**). Most consortium stories of Part 4 ran on it: **TradeLens, we.trade, Walmart's food tracing and freight bills**.
Current version **3.1.5 (June 2026)**; **2.5** is the long-support line for production.

| Fabric's word | What it means | On Ethereum it would be |
|---|---|---|
| organization and certificate | every member is a company; every node and user carries a certificate saying which one | a key with no name |
| peer | a member's node: keeps the ledger and runs the contracts | a node |
| **chaincode** | Fabric's name for a smart contract, written in **Go, Java or JavaScript** | a contract in Solidity |
| **channel** | a private sub-ledger shared by only some members; others do not even see it | nothing: everything is public |
| **ordering service** | a few nodes that put signed transactions in one order and cut blocks; they **do not run** them. They agree by **Raft** (survives crashed nodes) or, since **version 3.0 (Sept 2024)**, by **BFT** (survives lying ones) | whoever assembles the block |

**One transaction in Fabric: run, sign, order, check (p. 20)**

1. **Propose:** a member's app sends the request to some peers.
2. **Endorse:** peers of the banks the rule names run the chaincode, **do NOT write yet**, and sign the result.
   The **endorsement policy** says whose signatures are needed.
3. **Order:** the ordering service puts the signed results into a block.
4. **Check and write:** every peer of the channel checks the signatures and that nothing changed meanwhile, then writes the block;
   bad transactions are marked.

Why not let every node run everything? Banks don't want to show every deal to every member. *Whitepaper vs mainnet:* "everybody checks
everything" is true for Bitcoin and Ethereum; in Fabric, members trust the named peers' signatures. Fewer checks: **faster, more private,
and more trust.** Ethereum: every node runs every transaction. Fabric: only the named banks run it; the rest check signatures.

**Fabric and Ethereum side by side (p. 21).** "Ethereum lets **strangers** trust the rules. Fabric lets **known rivals** share a record
without trusting one of them to keep it."

| | Ethereum | Hyperledger Fabric |
|---|---|---|
| who may join | anyone with a key | only members with a certificate |
| the coin | ETH pays every fee | none: members pay for their own servers |
| who sees the data | everybody | the members of each channel |
| how blocks are agreed | proof of stake, thousands of validators | a few ordering nodes: Raft, or BFT since version 3.0 (2024) |
| contracts | Solidity on the EVM, the same on every node | chaincode in Go, Java or JavaScript, run by the named peers |
| if one member wants out | nothing changes | the others decide; the network may end when the big ones leave |
| where you have met it | every lecture since Ethereum | rarely by name: it runs inside companies |

## Part 4 · What did not catch on (p. 22–27)

**The graveyard and the garden (p. 22).** Red = closed, green = running and growing. **The closed ones were mostly technology that worked.**

| Project, and who | Platform | Years | Status |
|---|---|---|---|
| Long Blockchain · an iced-tea company | none | 2017–2021 | ✗ thrown off Nasdaq, 2018 |
| TradeLens · Maersk + IBM | Fabric | 2018–2023 | ✗ closed: rivals stayed out |
| we.trade · 12 banks + IBM | Fabric | 2017–2022 | ✗ insolvent: grew too slowly |
| Marco Polo, Contour · 30+ and 9 banks | Corda, a bank platform (R3) | → 2023 | ✗ the banks stopped paying |
| CHESS replacement · Australia's exchange | Digital Asset | 2017–2022 | ✗ cancelled; a database instead |
| Libra / Diem · Facebook + 27 firms | its own | 2019–2022 | ✗ stopped by regulators |
| Drex pilot · Brazil's central bank | Ethereum software | → 2025 | ✗ chain switched off: privacy law |
| DL Freight · Walmart Canada + truckers | Fabric | 2019 → | ✓ disputes 70% → under 2% |
| Swift's shared ledger · 17 banks | its own | 2025 → | ✓ first live payment, Aug 2026 |
| stablecoins · Tether, Circle, PayPal | public chains | today | ✓ 280 billion dollars, Dec 2026 |

**TradeLens: good software, wrong owner (p. 23).** Maersk (a giant container shipping line) and IBM built it so carriers, ports and customs
see the same container events. Test: **Q1–Q5 ✓, Q6 ✗**: a consortium of rivals, nobody's boss. But it was **Maersk's and IBM's**: for every
other shipping line, the operator was a competitor.

| When | What happened |
|---|---|
| Aug 2018 | launch announced, with **94 early users** |
| platform | Hyperledger Fabric, on IBM's cloud |
| owners | only Maersk and IBM; other lines were reluctant to join a network so close to one rival |
| 29 Nov 2022 | closure announced: "full global industry collaboration has not been achieved" |
| early 2023 | switched off |

**Same platform, other ending: Walmart Canada's freight bills (p. 24).** Rate, waiting time, fuel: Walmart Canada and **about 70 trucking
companies** argued over most invoices. In 2019 each load's data went on a shared Fabric ledger that both sides see and that computes the bill.
Test: **Q1–Q5 ✓, Q6 ✗**: many writers, nobody all trust with the numbers, known members, no outsiders: **a private chain with a guest list**.
And the biggest customer asked everyone to join.

| When | What happened |
|---|---|
| before | about **70%** of invoices were disputed |
| 2019 | running after about **60 days** of work, built by **DLT Labs** on Hyperledger Fabric |
| Aug 2020 | **fewer than 2%** of **150,000+** invoices disputed |
| why it worked | one large customer set the rules; every carrier gained by being paid faster |

"It worked where everybody had a reason to join, and one rule-maker to ask them."

**The stock exchange that gave up: Australia's CHESS (p. 25).** In 2017 the **ASX** chose a ledger from **Digital Asset** to replace CHESS, its
system that records who owns which shares. In 2022, after an outside review, it stopped; the replacement is an ordinary database product.
Test: **Q1 ✓, Q2 ✓, Q3 ✗**: many writers, but the exchange **is** the trusted third party. A blockchain had nothing to add.

| When | What happened |
|---|---|
| 2017 | blockchain replacement announced, with Digital Asset |
| 16 Nov 2022 | stopped after a review: "the path we were on will not meet" the standards |
| the cost | **245–255 million Australian dollars** written off |
| 2023 → Apr 2026 | an ordinary product (**TCS BaNCS**) chosen; its first part went live |
| 2026 | a court fined the ASX **20.5 million Australian dollars**: in 2022 it had called the project "progressing well" |

**Mangoes in 2.2 seconds, and the problem a chain cannot solve (p. 26).** In 2016–2017 Walmart and IBM tested tracing sliced mangoes back to
the farm. In **February 2018** Walmart's head of food safety told the US Congress: **about 7 days** before, **2.2 seconds** with the shared ledger.
In **Sept 2018** Walmart told its leafy-greens suppliers to join by **Sept 2019**. In **May 2025** IBM withdrew the product, **Food Trust**, from
sale. The tracing rule stayed; the product did not.
Farm → packing → ship → warehouse → shop: **the chain proves who typed what, and when. It cannot see the mango.** A wrong label typed at
the farm is kept forever, perfectly: the **oracle problem** from the DeFi lecture. What worked: every supplier typing the same records into
one system, because the biggest buyer asked. **"Garbage in, garbage forever."**

**Why projects die: five reasons, five stories (p. 27).** Not the technology: they died of people, money and law, the questions of the
test asked too late.

| The reason | Which question of the test | The story |
|---|---|---|
| a trusted party already existed, and it was cheaper | Q3 said "database" | Australia's exchange; the **digital euro**, which Europe's central bank builds **without** a blockchain |
| the rivals would not join a network owned by one of them; the volume never came | the test passed; the owners were wrong | TradeLens; the bank networks we.trade, Marco Polo, Contour |
| the law said no | outside the test | Libra; Brazil's Drex: a record nobody can erase met a law that lets people erase their data |
| the data entering it was not trustworthy | a chain keeps only what is typed | land registries; food labels |
| it was only a word | never asked | Long Blockchain |

"Ask the test before the code."

## Part 5 · What caught on (p. 28–31)

**Digital dollars on public chains (p. 28).** USDT and USDC are tokens (lecture on tokens): a contract with a balance per address, created by a
company that holds real dollars. On **15 Nov 2026**: **84.3 billion** USDT on Ethereum; today **80.3 billion**.
**Eight contracts on four chains hold 245.4 billion dollars' worth.** More USDT lives on **Tron** than on Ethereum: Tron's transfers are
cheap and many exchanges use it. On Ethereum USDT follows **ERC-20**; on Tron it follows **TRC-20**.

| Token on chain | Billion dollars |
|---|---|
| USDT on Tron | **94.2** |
| USDT on Ethereum | **80.3** |
| USDC on Ethereum | 46.6 |
| USDT on BNB Smart Chain | 9.2 |
| USDC on Solana | 8.3 |
| USDT on Solana | 3.8 |
| PYUSD on Ethereum | 1.5 |
| USDC on BNB Smart Chain | 1.5 |
| **total** | **245.4** (checked) |

Derived (python): USDT 187.5 · USDC 56.4 · on Ethereum 128.4 (p. 32 says 128.5, rounding) · Tron's USDT = 38.386% of the 245.4 ·
USDT on Ethereum fell 4.0 billion (−4.745%) since 15 Nov.

**Why stablecoins passed the test (p. 29).** **Q1 ✓, Q2 ✓, Q3 ✓, Q4 ✗ (blue)**: sender and receiver are strangers in two countries, no bank common
to both: **public chain**. Yet the **issuer is a trusted third party**: it holds the dollars and **can freeze tokens**, as the USDT contract
showed. For years stablecoins had no law; now the EU and the US say who may issue one and what must stand behind each token.

| Where | The rule, in plain words | Since |
|---|---|---|
| European Union: **MiCA** | an issuer needs a licence and full reserves; EU exchanges had to stop offering USDT, which has no such licence (by end of March 2025) | rules for stablecoins since **30 Jun 2024** |
| United States: the **GENIUS Act** | at least one dollar of cash, deposits or short government debt per token; only approved issuers; reserves published every month; no interest to holders | signed **18 Jul 2025**; **in force 18 Jan 2027** |
| the whole market | total supply of dollar stablecoins: **197.5 billion (Dec 2024) → peak 312.3 billion (17 May 2026) → 280.5 billion today** | not only up: **−10% since May** |

Checked: (280.5 − 312.3) ÷ 312.3 = −10.183%; Dec 2024 → today +42.025%; the 245.4 on the eight contracts is 87.487% of all 280.5.
"Public rails, a regulated issuer: the mix that caught on."

**Who pays with them (p. 30).** Not only traders: a worker abroad sends dollars home without a bank in between; a shop accepts them; a card
company settles its bills with them. In **Latin America** stablecoins were **more than half of all purchases on exchanges in 2024–2025**,
because local money keeps losing value. **PYUSD on Ethereum: 1.5 billion tokens at block 26,606,510**: a payments company older than Bitcoin
now issues a token on a public chain.

| Who | What they do with stablecoins | Since |
|---|---|---|
| Visa | settles part of its bills with banks in **USDC, on Ethereum and Solana**; by Sep 2026 **more than 20 billion dollars a year** | Sep 2023 (Solana) |
| Stripe | bought **Bridge**, a stablecoin company (about **1.1 billion dollars**, as reported); businesses in **101 countries** can hold and send stablecoins; its own chain, **Tempo**, went live | Feb 2025 · May 2025 · Mar 2026 |
| PayPal | issues its own dollar token, **PYUSD**, on Ethereum and later other chains | Aug 2023 |
| JPMorgan | a bank deposit as a token (**JPMD**), for big clients, on **Base** (the layer 2 from Lecture 16) | Nov 2025 |

"The rails are public; the companies are familiar."

**Funds and shares as tokens: read the small print (p. 31).** **BUIDL** (from the tokens lecture): **170,275,396** tokens on Ethereum on 15 Nov
2026, **166,285,026** today, on this one contract (−3,990,370, −2.343%). One token = one dollar of a fund holding US government debt; the
whole fund is spread over 9 chains. A token can be a share of a real fund, a bet on a price, or the issuer's promise to pay. The chain records
who holds it; **only the contract outside the chain says what it is**.

| Example | What it is | The small print |
|---|---|---|
| BlackRock BUIDL | a fund of short US government debt; one token = one dollar; about **2.08 billion dollars on 9 chains**, held by only **104 addresses**: big institutions | Mar 2024 |
| "stock tokens" in the EU (Robinhood, on Arbitrum) | follow the price of US shares, even of companies not on any exchange | **not shares**: no ownership, no vote; one company said in public they are not its shares |
| Nasdaq's pilot | real shares, traded and settled in token form through the US settlement system | approved **18 Mar 2026**; **the same rights as the share** |

"A token is a promise; the law decides what it is worth."

## Part 6 · The other platforms (p. 32–33)

**The other public platforms, measured today (p. 32).** Same questions as for the layer 2s: who runs it, how fast is a block, what is it
used for, what is the honest weakness? None answers "nothing".

| Platform | Since | Known for | Seconds per block (measured) | The honest catch |
|---|---|---|---|---|
| Ethereum | 2015 | contracts, DeFi, the layer 2s; **128.5 billion** stablecoin dollars | **12.02 s** | slow and costly on its own (Lecture 16) |
| Solana | 2020 | fast trading; payments (Visa, PayPal); funds | **0.21 s** (a slot) | has stopped several times; once **~19 h (2023)** |
| Tron | 2018 | **USDT transfers**: more USDT than Ethereum | **3.00 s** | only **27 elected block producers** |
| BNB Smart Chain | 2020 | cheap Ethereum-style apps; started by Binance | 0.45 s | few validators; they **halted it** after a theft, 2022 |
| TON | 2021 | inside **Telegram**: wallet, Mini Apps, gifts as NFTs | 0.41 s (main chain) | lives with one app; Telegram itself quit it in 2020 |
| Avalanche (C-Chain) | 2020 | funds and bank pilots (BUIDL, Franklin's fund) | 0.99 s | blocks not final for **~5 h, Feb 2024** |
| Polygon | 2020 | Polymarket, payments; the sidechain of Lecture 16 | 1.50 s | its own validators guard its bridge |

"Faster chains buy speed with fewer block makers, or one company behind them." *(Prompt: most USDT is on Tron. Would you put your savings there?)*
Blocks per day = 86,400 ÷ seconds per block: Ethereum 7,188 · Tron 28,800 · Polygon 57,600 · Solana 411,429 slots.

**Where do the files live? IPFS (p. 33).** **IPFS (InterPlanetary File System):** computers sharing files **by their hash**. A file's
**content address** is computed from its bytes: change one letter, the address changes.
The contract (Bored Ape number 0: `tokenURI(0)` answers an `ipfs://` address) → the description (a small text file: 6 traits, fur, eyes …,
and the picture's address) → the picture (a PNG of **133,270 bytes**, its address is its own hash) → **who keeps it?** Any computer that
chooses to **"pin"** it; **nobody is paid to**.
`ipfs://QmeSjSinHpPnmXm…Wtq/0 → ipfs://QmRRPWG96cmgTn2…x6mQ`

**Why not keep the picture in the contract?** 133,270 bytes = **4,165 pieces of 32 bytes** (133,270 ÷ 32 = 4,164.69, **rounded up**); each new
piece costs **22,100 gas**: 4,165 × 22,100 = **92,046,500 gas**, more than a whole 60-million block (1.534 blocks). At Lecture 16's prices
(2.99 gwei, ETH = 1,577.52 dollars): 92,046,500 × 2.99 × 10⁻⁹ = 0.27522 ETH × 1,577.52 = **434.164 dollars** (slide: 434). Checked with python.
"The chain keeps the address; somebody else must keep the file."

## Part 7 · The scorecard and your dApp (p. 34–36)

**Every story through one test (p. 34).** What the winners share: many parties who do not trust each other, no operator all would accept,
and **something digital to move**: money, a share of a fund, a vote. Where one of these was missing, a database won.

| Story | Through the test | What happened |
|---|---|---|
| Long Blockchain | **Q1 ✗** | a word, no record at all |
| Australia's CHESS | Q1 ✓ Q2 ✓ **Q3 ✗** | one trusted operator; cancelled |
| TradeLens | Q1–Q5 ✓ **Q6 ✗ (blue)** | right answer, wrong owner: rivals stayed out; closed |
| land registries | Q1 ✓ Q2 ✓ **Q3 ?** | honest clerks first; one delivered |
| Walmart Canada's freight bills | Q1–Q5 ✓ **Q6 ✗ (blue)** | a consortium with a reason to join; working |
| Libra | Q1–Q5 ✓ **Q6 ✓** | passed the test, stopped by the law |
| stablecoins | Q1–Q3 ✓ **Q4 ✗ (blue)** | public chains, regulated issuers; 245.4 billion today |
| tokenised funds | Q1–Q3 ✓ **Q4 ✗ (blue)** | growing; read what the token gives you |

**Your team's dApp: run the test before the presentation (p. 35).** For **Term Project II**: in your ten minutes you will be asked why your
idea needs a blockchain. Answer with the six questions in order and name the parties: **who writes, who reads, who would cheat, and who is
nobody's boss**. If your answer stops at Q3: who is the trusted party, and why not just use their database?

| Ask about your dApp | A strong answer sounds like |
|---|---|
| Q1–Q2 · whose record, and who writes to it? | "students of three faculties add entries; no faculty owns the list" |
| Q3 · is there somebody all of them would trust? | "the dean's office could, but students want a record the office cannot change alone" |
| Q4–Q5 · do the writers know and distrust each other? | "anyone with a wallet may vote, so we cannot know them: a public chain" |
| Q6 · must outsiders be able to check? | "parents and the press can verify the result on the explorer" |
| the law · could a regulator stop it? | "no money changes hands; or: we use test ETH only" |
| the rivals · why would the others join? | "it saves each of them work, and nobody of them owns it" |

"If you cannot answer Q3, the jury will."

**Five answers (p. 36):** (1) why did everyone want one? a word sold; the need was rare · (2) when is it the right tool? many writers,
nobody trusted · (3) what do companies build? known members who check each other · (4) what failed, what caught on? dollars on public
chains; few consortia · (5) which other platforms? the same questions, other trade-offs. What you can do now: put any idea through the six
questions, explain why a consortium needs BFT and how many liars it survives, name Fabric's parts, tell three projects that died and why,
read the dollars on four public chains.

---

## Quiz drill: the calculations and calls this lecture sets up

Work these before Quiz 4. The weekly quiz has used new numbers on the deck's formulas, so learn the method. Type answers with a dot for
decimals and no commas (`411428.571`, not `411,428.571`). All answers checked with python.

**1. BFT, liars survived.** A consortium has **n = 10** member nodes. Using f = ⌊(n − 1) ÷ 3⌋, how many lying members can it survive,
and how many votes does a decision need (2f + 1)?

<details><summary>Answer</summary>

f = ⌊9 ÷ 3⌋ = **3** liars · votes needed 2·3 + 1 = **7**. (n = 10 = 3·3 + 1, so this is the tightest size for f = 3.)
</details>

**2. BFT, minimum size.** The members want to survive **f = 4** lying nodes. What is the smallest number of nodes, and how many must
be honest?

<details><summary>Answer</summary>

Total n ≥ 3f + 1 = **13** · honest at least 2f + 1 = **9**.
</details>

**3. Three generals.** Why is there "no solution for 3 generals and 1 traitor" in pBFT?

<details><summary>Answer</summary>

With f = 1 you need n ≥ 3·1 + 1 = 4 nodes; 3 < 4. With 3 nodes f = ⌊2 ÷ 3⌋ = 0: **one liar can already split the group.**
</details>

**4. Raft vs pBFT on 7 nodes.** A Fabric ordering service has **7** orderers. How many **crashed** nodes does Raft tolerate, and how many
**lying** nodes does BFT tolerate?

<details><summary>Answer</summary>

Raft needs a simple majority: ⌊7 ÷ 2⌋ + 1 = 4 must answer, so it tolerates **3** crashes (the slide's 5-node example: majority 3,
tolerates 2). BFT: f = ⌊6 ÷ 3⌋ = **2** liars, 5 votes needed. Raft survives more failures because it assumes nobody lies.
</details>

**5. Supermajority.** In a vote, **y = 12** yes and **n = 7** no, quorum **q = ⅔**. Give y ÷ (y + n) to 3 decimals. Is it a supermajority?
Is it a majority?

<details><summary>Answer</summary>

12 ÷ 19 = **0.632** < 0.667, so **not** a supermajority (the ⅔ quorum fails), but y > n, so it **is** an absolute majority.
</details>

**6. The six-question test.** Ten universities want a shared register of diplomas. Each university writes its own graduates, no university
would let another keep the register alone, all members are known, they don't fully trust each other, and employers must be able to check a
diploma. Where does the test end?

<details><summary>Answer</summary>

Q1 ✓ Q2 ✓ Q3 ✓ (nobody all trust) · Q4: writers known → go on · Q5: they distrust → go on · Q6: outsiders must check = **yes** →
**PUBLIC, with a guest list** (a permissioned chain anyone can read). If employers did not need to check: **private, with a guest list**.
</details>

**7. Which ending?** Match: (a) your grades at the university, (b) Australia's share register, (c) sending 200 dollars Seoul → Tashkent,
(d) five banks settling each night.

<details><summary>Answer</summary>

(a) Q2 ✗ → normal database · (b) Q3 ✗, the exchange is the trusted third party → database (CHESS, cancelled) · (c) Q4 ✗, writers unknown →
**public chain** · (d) Q6 ✗ → **private chain with a guest list** (consortium).
</details>

**8. Stablecoin shares.** Eight contracts hold **245.4 billion** dollars; **USDT on Tron** holds **94.2 billion**. What percentage is on
Tron (3 decimals)? And the total dollar-stablecoin supply went from a peak of **312.3 billion** to **280.5 billion**: percentage change?

<details><summary>Answer</summary>

94.2 ÷ 245.4 × 100 = **38.386%** · (280.5 − 312.3) ÷ 312.3 × 100 = **−10.183%** (the slide: "−10% since May").
</details>

**9. Token supply change.** BUIDL on Ethereum went from **170,275,396** to **166,285,026** tokens. Change in tokens and in percent (3 decimals)?

<details><summary>Answer</summary>

166285026 − 170275396 = **−3990370** tokens · ÷ 170275396 × 100 = **−2.343%**. At one dollar per token, that is 3,990,370 dollars.
</details>

**10. Storing a file on-chain.** A picture is **200,000 bytes**. Each 32-byte piece costs **22,100 gas**. Gas price **2.99 gwei**, ETH =
**1,577.52 dollars**. How many pieces, how much gas, how many 60M-gas blocks, and how many dollars?

<details><summary>Answer</summary>

200,000 ÷ 32 = **6250** pieces (exact; round **up** otherwise, as the slide did: 4,164.69 → 4,165) · 6250 × 22,100 = **138125000** gas ·
÷ 60,000,000 = **2.302** blocks · 138125000 × 2.99 ÷ 10⁹ = 0.41299 ETH × 1577.52 = **651.506** dollars.
(Slide's Bored Ape: 133,270 B → 4165 → 92046500 gas → **434.164** dollars.)
</details>

**11. Blocks per day.** Measured block times: Tron **3.00 s**, Solana **0.21 s**, Ethereum **12.02 s**. Blocks (slots) per day?

<details><summary>Answer</summary>

86,400 ÷ 3.00 = **28800** · 86,400 ÷ 0.21 = **411428.571** · 86,400 ÷ 12.02 = **7188.020**.
</details>

**12. Disputes before and after.** Walmart Canada's carriers send **150,000** invoices. Before the ledger **70%** were disputed, after
it **2%**. How many disputed invoices before and after, and how many times fewer?

<details><summary>Answer</summary>

150000 × 0.70 = **105000** · 150000 × 0.02 = **3000** · 105000 ÷ 3000 = **35** times fewer.
</details>

**13. Mangoes.** Tracing took **about 7 days** before and **2.2 seconds** with the ledger. How many times faster (3 decimals)?

<details><summary>Answer</summary>

7 × 86,400 = 604,800 s ÷ 2.2 = **274909.091** times. (But the chain can't check the label: the oracle problem.)
</details>

**14. Fabric's parts.** Name the Fabric term: (a) a smart contract in Go/Java/JavaScript · (b) a private sub-ledger only some members see ·
(c) the nodes that order transactions and cut blocks but don't run them · (d) the rule saying whose signatures a transaction needs ·
(e) the order of the four steps of a transaction.

<details><summary>Answer</summary>

(a) **chaincode** · (b) **channel** · (c) **ordering service** (Raft, or BFT since 3.0, Sept 2024) · (d) **endorsement policy** ·
(e) **propose → endorse → order → check and write** (endorsing peers run but do not write yet).
</details>

**15. Why it died.** Match the project to the reason: TradeLens · CHESS · Libra · Long Blockchain · food labels.

<details><summary>Answer</summary>

TradeLens: rivals would not join a network owned by one of them · CHESS: a trusted party already existed (Q3) · Libra: the law said no
(outside the test) · Long Blockchain: it was only a word (never asked) · food labels: the data entering it was not trustworthy.
</details>
