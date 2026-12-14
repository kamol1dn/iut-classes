# Platforms and Applications: Who Else Uses a Blockchain? (Part 1)

**Blockchain · Week 14 · 62:46 · Jalolliddin Yusupov**
Video: [mp4](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).mp4) · Transcript: [txt](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).txt) · Subtitles: [srt](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).srt)
Slides: [pdf](../../slides/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).pdf) · Slide summary: [md](../week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).md) · Part 2: [md](week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 17, Part 1: who needs a blockchain, and how known members vote.** It covers the **iced-tea company** that renamed itself
"Blockchain", **ten years of a promise**, what each blockchain feature **costs**, the **trusted third party**, the **six-question test**
(Wüst and Gervais, 2018), **permissioned** chains, the **four everyday cases**, the **consortium** table, **consensus**, **pBFT** and its
phases, **Raft** with a live demo, and **Raft vs pBFT** with majority vs supermajority (slides pp. 1–17). It stops just before
"how many liars can a group survive?" (p. 18). The last six minutes are a **talk about teams and quiz cheating** [56:06–62:40] (see
"Course announcements" at the end).

---

## 🥚 Hidden messages and small print

- **No easter egg.** The first 26 seconds are lost: "Oh my God, my microphone was off, I guess" [00:26]. He restarts the intro. At [10:21]
  he checks "am I recording? yeah".
- **This is Lecture 17**: "for **16 lectures** we used the blockchain that anybody can join" [02:26].
- **Two videos.** "I will stop here, I will start the next video later" [62:40]. **Part 2 starts at p. 18** (how many liars), then
  Hyperledger Fabric, the graveyard, stablecoins, the other platforms, IPFS and the dApp test.
- **Career pitch, the Uzbekistan aside** [13:48–17:31]: "I've never seen this much progress in some other countries." Italian professors
  who have come for **10–15 years** are "shocked". In **Italy** a phone/card bus ticket took "**two or three years**", because by law the old
  coin machines had to keep working alongside. "In Uzbekistan… in the morning you wake up and you have the news, we have the new technology
  and everyone must use it." So: "after you graduate these things can be easily proposed to the other businesses… very few specialists in
  this field… AI can build anything, but now you know about this stuff."
- **"There is nothing illegal about this if you don't involve any money"** [17:12]: his reason for teaching private chains. (It matches
  p. 35's line for your pitch: "no money changes hands; or: we use test ETH only".)
- **Local examples he adds**: the **Central Bank** of Uzbekistan as a consortium's controller ("they don't use it, of course, just an
  example") [19:13]; **Korzinka** as the private company that runs its own chain [23:02]; eClass/INS as the grades database [07:13].
- **Personal**: he studied Byzantine agreement in a distributed programming course and spent "one week to understand the algorithm, but
  now I see it was quite easy" [43:04]. The heartbeat reminds him of "the movie… of DiCaprio, I forgot" [48:32]. He was **head of the
  academic department** with **six** team members [57:13], and says he is "very strict in my company" [61:51].
- **The Raft demo** [45:05–47:48] is the website on p. 15 (deniz.co/raft-consensus): "I hope this website is still alive… Last year I
  used it… I really love this website. Without this, it would be very difficult for me to explain."

### 🎯 Flagged for Quiz 4, Term Project II or exams

Quiz 4 (3%, "the last quiz") runs **Wed 12-16 10:00 → Wed 12-23 23:59**, 1 hour, 1 attempt *(from UPCOMING; he doesn't say it here)*.

- **Raft election, an exercise is coming** [49:30]: "I have a very nice **exercise** on this, so **get ready**." Know the steps: timeout
  **150–300 ms**, Term **1 → 2**, vote for yourself, **RequestVote**, **majority 3 of 5**, heartbeats, split vote → new Term (§11).
- **The supermajority formula** [49:41]: "I gave you formula I guess earlier, but **I will have to share with you also the supermajority**."
  That's p. 17: **y ÷ (y + n) ≥ q**, usually **q = ⅔** (§12). Part 2 opens with "exercise time" on **n ≥ 3f + 1**.
- **What didn't work** [06:49]: "I want to show you also what didn't work, because **this is also very important for you**." (The graveyard
  is in Part 2.)
- **The six questions before any pitch** [10:54]: "if you want to bring your pitch… by proposing to use a blockchain, **you must first ask
  this question**." Part 2 ends by saying he will ask these in your **Term Project II** slot.
- **Your quiz time is watched** [58:23–61:26]: students who scored 100 in a few minutes are "**my potential targets to ask a question**" in
  the Term Project II call (see Course announcements).

### ⚠️ Spoken slips (checked against the slides and the slide summary)

- **"They posed three questions"** [10:11]. The paper's test has **six** questions (Q1–Q6), and **four of its seven endings** say "don't use
  a blockchain" (that part he says right).
- **"The coin and the strangers were not the problem, because they were the problem; actually the companies were the problem"** [05:11].
  The slide: the coin and the strangers **were the point**. Without them a blockchain is a slow database shared by people who must agree
  on who runs it.
- **Trusted third party** [09:08–09:58]: "banks trust each other… the court trusts the other smaller courts… university trusts every
  university." The slide's meaning is **one** party that **everybody in the deal** trusts to keep the record (a bank, a court, a land office,
  a university). If it exists and stays online, **use its database**.
- **"Bitcoin… used it"** [32:11] about Byzantine fault tolerance. Bitcoin needs Byzantine fault tolerance (the slide lists it as a reason to
  study the problem), but it gets it from **proof of work**, not from pBFT.
- **"2f + 1 will be the number of known faulty nodes"** [34:49] (probably the audio for "non-faulty"). **2f + 1 = the minimum of honest
  (non-faulty) nodes; 3f + 1 = the minimum total.**
- **pBFT "is very fast"** [35:41]. Fast and final compared with proof of work, but p. 17 calls it **slower than Raft** (3 phases, all-to-all
  messages).
- **"Two out of three"** for Prepare/Commit [38:50, 39:20]. The slide says **at least two-thirds**, and p. 18 makes it exact: a decision needs
  **2f + 1** votes, e.g. **3 of 4**, which is what his own generals story uses [40:09].
- **"PBFT is called crash fault tolerant, which is Raft"** [41:44]. Garbled: **Raft** is crash-fault tolerant; **pBFT** is Byzantine-fault
  tolerant.
- **Raft works "as long as at least half of the nodes are available"** [43:41] (also the slide's wording). In practice it needs a
  **majority**, more than half: **3 of 5**, as he says at [49:37].
- **"If they don't hear from a leader for a certain amount of time, we call it heartbeat"** [44:03]. That waiting time is the **election
  timeout**; the **heartbeat** is the leader's empty AppendEntries message that resets it (he gets it right at [48:12]).
- **"No environmental trust at all"** for proof of work [29:34]. The slide's table says **low**.

### For Quiz 4 and Term Project II: what this part gives you

- **The six-question test** (§5) is the frame for both. Learn the order and each "exit": Q1 file · Q2 database · Q3 let the trusted party
  keep it · Q4 unknown writers → **public chain** · Q5 they trust each other → shared database · Q6 outsiders check? **yes → public with a
  guest list, no → private with a guest list**.
- **The four cases** (§7): grades stop at **Q2**, flatmates at **Q3**, Seoul → Tashkent at **Q4 (public)**, five banks at **Q6 (private
  with a guest list)**.
- **BFT numbers**: f faulty → **2f + 1 honest, 3f + 1 total**; 3 generals + 1 traitor has **no solution** (3 < 4) [34:55].
- **Raft vs pBFT** (§12): majority vs supermajority, crash vs lie, private vs consortium.

## 1. The iced-tea company that added "blockchain" [00:50]

- In December 2017 a small iced-tea company ("like Lipton, maybe… a smaller company") added **blockchain** to its name. Its shares closed
  up **183%** that day. "**He had nothing about blockchain.**"
- Within **two months** Nasdaq began to delist it for misleading investors: investors "trust the Nasdaq… that Nasdaq will not let this kind
  of liars" sell stocks [02:04].
- In **2021** **three people** were charged with **insider trading** on the name change: they bought on secret knowledge [02:26].
- The five questions of the lecture [03:17], then the teaser: "**245 billion** United States dollars" sit on **four chains** today [04:13].

## 2. Ten years of a promise [04:42]

- Around **2016**: "**Blockchain, not Bitcoin**": keep the database nobody can secretly rewrite, forget the coin. "Companies wanted the record
  without the strangers."
- What they found (⚠️ his wording is garbled, see slips): without the coin and the strangers it's a slow database shared by people who must
  agree on who runs it.
- The timeline, read fast [05:34]: land titles on a chain (Honduras, 2015), Walmart's **mangoes in 2.2 seconds**, the iced-tea firm,
  TradeLens and Libra, IBM's Food Trust, and today's stablecoin dollars and bank ledgers.

## 3. What each feature costs [06:49]

- A **use case** = a real job a tool does for real people. "Blockchain for X" is a slogan. A use case says **who writes, who reads, and what
  goes wrong without it**.
- His prompt [07:13]: your grades sit in the **eClass or INS database**. What would a blockchain add?
- The p. 4 table, in his words [07:36]: every node keeps a full copy (nobody can lose it; thousands of computers store the same data) ·
  hash-chained blocks (the past is visible; **no undo**) · same rules in the EVM (no trust in the operator; checked many times, "that's why
  it's very slow") · anyone joins with a key ("**the thief needs no permission also for joining this gang**") · everything public ("you
  really don't want that your competitors read your transactions").
- "**Each of them has a price.** Now we'll see if this price is worth paying" [09:08].

## 4. The trusted third party [09:08]

- Somebody **everyone in the deal** is willing to trust to keep the record honestly: a bank, a court, a land office, a university. If such
  a party exists and stays online, **use its database** (⚠️ his examples blur this; see slips).

## 5. The test: "Do you need a Blockchain?" [09:58]

- The paper by **Wüst and Gervais, 2018**: "you can read about this". **Four of its seven endings: don't use a blockchain** (⚠️ he says
  "three questions").
- "If you want to bring your pitch, your startup, to any company by proposing to use a blockchain, **you must first ask this question**" [10:54].
- He walks it [11:19–13:21]:

| # | Question | His exit |
|---|---|---|
| Q1 | do you need a shared record? | no → "just use file or normal app" |
| Q2 | do several parties write to it? | no → normal database; "if you are just in one company, don't use blockchain". Yes: "like different universities in Uzbekistan" |
| Q3 | is there **nobody** all of them would trust? | there is → keep a database |
| Q4 | are all the writers known? | **unknown → public chain**, Bitcoin or Ethereum, "you don't have to reinvent something" |
| Q5 | do the writers distrust each other? | they trust → shared database; "don't overload this project… very expensive in terms of computation" |
| Q6 | must outsiders be able to check it? | **yes → public with a guest list · no → private with a guest list**. His example: banks "don't trust each other because they are competitors, but they know each other" |

- Then the Uzbekistan career aside [13:48–17:31] (see small print).

## 6. Permissioned blockchains [17:31]

- His matrix: Bitcoin and Ethereum are **permissionless**, "let's agree on this word". Their downsides [17:59]: **less privacy** ("even the
  thieves can join"), **low performance and scalability**, **not energy efficient**.
- **Permissioned** = an **invite-only** network: "you only invite the people you know". It limits **who can take part and what role** each
  plays; participants are known ("banks know each other… others' bank from abroad cannot join").
- The six attributes [19:13]: access control · centralised governance (his example: the **Central Bank** of Uzbekistan could control it) ·
  identity management · data privacy (competitors can't read your transactions) · immutability · scalability and flexibility ("you have
  only few people there").

## 7. Four everyday cases [20:00]

Colours: **green** = yes · **red** = no, leave for a database · **blue** = no, and it points to a kind of chain · **grey** = never reached.

| Case | Ends at | Verdict, in his words |
|---|---|---|
| your grades | **Q2 ✗** | "simple database can fix it" |
| shopping list of **5** flatmates | **Q3 ✗** | "you trust each other… you use just one application" |
| **$200** from Seoul to your family in Tashkent | **Q4 (blue)** | strangers, no bank common to both: **public chain** |
| **5** banks settling each night | **Q6 (blue)** | "no common boss, members are known, no outsiders": **permissioned chain with a guest list** |

"**Strangers point to a public chain, known rivals to a private one**" [21:53].

## 8. A chain with a guest list: the consortium [22:16]

- **Consortium** = a group of companies that agree to run something together; each member runs a node; an agreed list decides who joins
  ("if you don't want to involve some other bank, you don't agree on this"). A **consortium chain** is a permissioned chain owned by such a group.
- His walk through the p. 8 table [23:02–25:21], with **Korzinka** as the private company and **banks** as the consortium:

| | Ethereum | Consortium (banks) | Private (Korzinka) |
|---|---|---|---|
| run a node | everyone | the members | the company itself |
| write | anyone | members, "by the rules they sign" | the company |
| read | anyone ("that's the disadvantage") | members; "sometimes some regulators can come in" | only Korzinka |
| who you are | "a key with no name… you can stay private" | key **and a certificate** with your company's name | an employee login |
| next block | proof of stake / work, thousands of validators | **a vote** among a handful of known nodes | no need: the owner decides |
| still a blockchain? | yes | **yes, if members check each other** | "**barely a database**" |

- "That's why the private companies don't tend to use the blockchain" [25:21]. The question that leads on: **how do a few known members
  agree when one may cheat?**

## 9. Consensus [25:43]

- **Consensus = agreement.** His questions [26:06]: how does the network agree to write? "What if only **nine out of 10** say let's don't
  write, one says let's write, who will decide?" What stops a malicious member? What if two valid transactions come at the same time?
- **Consensus mechanism** = "a very simple term, just a fancy name": **the protocol**, a set of rules that lets the nodes agree on the
  **validity and order** of transactions, so every copy of the ledger is identical. "**One of the most important decisions** in a blockchain
  design": it sets speed, security, scalability and energy [27:13].
- **Permissioned is cheaper to agree** [27:42]: "you know the actors", so no expensive puzzle. "You are removing one constraint from your
  formula." Simple **voting** protocols are enough; the goal shifts from **Sybil** attacks to keeping going when nodes **crash or lie**.
- "These are not born just because of the blockchain… very well known even before" [28:52].
- p. 9's table [29:17]: Raft and pBFT have high trust in the environment; **Raft uses less energy than pBFT**; proof of work has the lowest
  trust and the highest energy.

## 10. pBFT: the Byzantine generals [29:43]

- **The story** [30:07]: "I'm not good at history", but: generals around a castle, far apart, send **messengers** to agree to attack or not.
  A **traitor** may vote "attack" and then keep his troops home. Traitors = nodes that **send conflicting messages**, and "you don't know if
  he is a traitor".
- **Why study it** [32:05]: extreme fault tolerance. **Boeing 777 and 787** flight controls: "even among **10** of your sensors, one of them
  misbehaving… it still keeps going." Research since the **1980s**, "way before the blockchains".
- **pBFT** [33:15]: leader-based, multi-stage voting. One **primary (leader)**, the rest **backup** nodes; honest nodes agree by majority rule.
- **The numbers** [34:32]: **f** faulty → **2f + 1** honest needed, **3f + 1** total. "**There is no solution for three generals and one
  traitor**": 3 < 3·1 + 1 = 4.
- "It's very popular for the permissioned networks where the trust is not that absolute" [35:48].

## 11. pBFT's phases, as the generals [35:48]

| Phase | What happens | His generals version |
|---|---|---|
| Request | a client sends a transaction to the primary | |
| Pre-prepare | the primary bundles a block, gives it a **sequence number**, broadcasts it | "my official command: attack at midnight" [36:45] |
| Prepare | backups check the **signature** and the **sequence number** ("so that someone is not doing the **replay attack**"), then broadcast "prepare" to all | lieutenants send messengers: "I heard attack at midnight. What did you hear?" [37:48] |
| Commit | with matching prepares from **two-thirds**, "it proves the supermajority saw the same order"; broadcast "commit" | "we are all agreed… I am committing to this plan" [39:20] |
| Reply | with commits from two-thirds the block is final: execute, write, reply; the client waits for enough matching replies | "**three out of four** of us agree… the one who said attack in the morning is clearly the traitor"; they ignore him [40:09] |

- "It's quite long, but the idea is quite simple" [40:34]. **In blockchain terms** (p. 12): request = a user's transaction, primary = block
  proposer, three phases = the vote on the block, commit = block added [40:59].

## 12. Raft: crash-fault tolerant [41:29]

- **Crash fault tolerant**: nodes may halt or disconnect ("maybe offline, maybe something crashed, maybe no network"), but the system keeps
  **one state of truth**. Raft is "quite faster".
- From **Stanford, 2013**; its main goal is **understandability** [42:39].
- Leader-based: **leader election → log replication → commit** [43:52].

### The live demo [45:05]

He turns on all the servers: heartbeats go out, a **candidate** asks for votes and becomes **leader**, then every log gets "🔥", then
"pizza". He **kills the leader**: the followers wait for the heartbeat, become candidates, one wins, and "thumbs up" still reaches everyone
"except this guy who died". He kills a follower and wakes one up: "beer", "pizza", "still works. **It's an amazing algorithm.**"

### Phase 1, leader election (p. 14) [47:48]

1. Everyone starts as a **follower**.
2. Each has a **randomized election timeout, 150–300 ms** ("you can change it"). The heartbeat is the leader saying "I'm alive, I'm alive".
3. The first whose timeout runs out **increments the Term (1 → 2)**, becomes **candidate**, **votes for itself**, sends **RequestVote**.
4. A follower that hasn't voted this Term votes yes and resets its own timeout.
5. **Majority, 3 of 5** → **leader** [49:37]. It sends empty **AppendEntries** heartbeats: "I am the boss, don't start your own election."
6. **Split vote**: timeouts run out, the Term goes up, vote again. "Randomized timeout will make it highly unlikely this happens next time."

He flags an **exercise** here [49:30] (see 🎯).

### Phase 2, log replication and commit (p. 15) [50:51]

Client sends "👍" to the leader → leader appends it **uncommitted** → sends it to followers → each appends and sends an **acknowledgement**
→ with a **majority** the leader **commits** ("in blockchain terms this is when the transaction is finalized") → the next heartbeat carries
the **commit index**, "hey, that entry… it's now official" → followers commit → the leader answers the client, "even if some of the nodes
went offline".

- **In blockchain terms** (p. 16) [52:32]: leader = block producer (the only one that makes blocks) · log entry = transaction (batched like a
  block) · replicated log = the ledger · commit = finality. **Used in Hyperledger Fabric's ordering service** [53:18] (Part 2).

## 13. Raft vs pBFT, majority vs supermajority [53:45]

| | Raft | pBFT |
|---|---|---|
| assumes | nodes are honest but can **crash** | nodes can **cheat, lie, attack** |
| trust | "**I trust you, but I don't trust your server**" | "**I don't trust you or your server**": "much stronger… that's why the algorithm must be expensive" |
| votes | simple **majority**, 3 of 5 | **supermajority**, ~⅔ (66%) or more |

- **Majority** = just over half. His example [54:53]: **five** flatmates, **three** want pizza, "you have to get pizza". Raft assumes nobody
  lies, so over half is safe; if a server crashes the rest still form a majority.
- **Supermajority** [55:20]: e.g. a group of **four** where one is a liar, so you require **three of four** to agree. "Computers can lie": with a
  simple majority, liars could outvote the others.
- p. 17's formula (not read out): **y ÷ (y + n) ≥ q**, usually q = ⅔. A majority (y > n) need not be a supermajority.
- Then the teams talk (below).

---

## Course announcements [56:06–62:40]

Nothing in this part about Quiz 4's dates, Homework 4, grades or office hours. Instead, two warnings:

- **Stop messaging him about teammates** [56:06–58:00, 61:26–62:40]: he gets messages from students who "don't like some person in their
  teams". "This is life, guys… you have to cope with them." "If someone is not working, at some points you have to work for them." "**Your
  part is enough. Their fault will not impact your outcome. Show me what you did.**" "You are **300**… **I don't want to read any message
  related to the teams.** Do your job, do your part, and hope for the best."
- **The Term Project II meeting is also a check on you** [57:59–61:26]: "I will talk with you in this Zoom. You will show me your work, but
  my goal is this…" He shows an AI-built **HTML dashboard of every student's quiz log** ("I have every details of you"): about **300
  students** took "a very difficult quiz" (probably Quiz 3). Those who spent **over an hour** and scored less: "kudos… I really strongly
  respect you." Some finished in **11 minutes**, **6 minutes**, even **1 minute**, with **100**. "I'm not claiming you are the cheater…
  but I have them tagged in my list. **On that day, these are my potential targets to ask a question.**" "If really they know the topic it
  is totally fine… maybe after this video they will go and study a bit." The one-hour students: "I'm not going to ask anything" from them.
  (The handout already says **he picks which member answers**, alone.)
- "Our goal is to study here" [62:40].

---

**Continued in [Part 2](week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).md)**: "**How many liars can a group survive?**"
(the n ≥ 3f + 1 exercise), **Hyperledger Fabric**, the **graveyard** (TradeLens, CHESS, Food Trust) and **Walmart Canada's** success,
**stablecoins** and their laws, tokenised funds, **the other platforms**, **IPFS**, and running the test on **your dApp**. Slides pp. 18–36.
