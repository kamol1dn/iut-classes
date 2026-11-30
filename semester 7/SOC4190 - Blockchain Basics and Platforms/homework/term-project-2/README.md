# Blockchain — Term Project II (25%): a small dApp for INHA or Uzbekistan, presented live

**Files due: Sun 2026-12-20, 23:55 by the eClass clock** (the PDF says 23:59; eClass closes at 23:55, and the LMS
clock is the one that counts). **One ZIP per team**, uploaded by one member, on
[eClass, assignment 74327](https://eclass.inha.ac.kr/mod/assign/view.php?id=74327).
**Presentations: 21–27 Dec, online, live, 10 minutes per team.** The slot timetable and the call link go up on eClass on **Fri 12-18**.
Posted 2026-11-29 in the week-12 section. Team work, 100 points = 25%. **This project replaces the final exam.**

Files: [SOC4190 Term Project 2.pdf](SOC4190%20Term%20Project%202.pdf) (the handout, 7 pages) ·
[SOC4190 Term Project 2 Template.docx](SOC4190%20Term%20Project%202%20Template.docx) (the project sheet) ·
[team_csv_example.csv](team_csv_example.csv) · [starters/](starters/) (from `starters.zip`):
[ClassVote.sol](starters/ClassVote.sol) · [ClassFund.sol](starters/ClassFund.sol) · [ClassToken.sol](starters/ClassToken.sol) · [ClassTicket.sol](starters/ClassTicket.sol).
Built on Lecture 15, week 12 *dApps and DeFi* ([summary](../../lectures/summaries/week12%20-%20dApps%20and%20DeFi%20(slides).md)),
and Lecture 14 *Security* for anything that pays ETH out (check → write → pay).

> **Two ways to get a personal zero, whatever the team scores:**
> 1. **No transaction of your own** to the team's contract, from **your registered address** (Account 1, the one
>    from Homework 2 / Term Project I / Homework 3). A *call* (blue button) is not a transaction.
> 2. **Absent from the call, or camera off**, at any point from the first minute to the last.
>
> **Never** show a Secret Recovery Phrase or private key — not in the sheet, not on the shared screen, not to a
> teammate, not to an AI tool. Each member presses their own buttons in their own MetaMask.

## What the lecture adds

The week-12 video *dApps and DeFi (Part 2)* ([summary](../../lectures/summaries/vod/week12%20-%20dApps%20and%20DeFi%20(Part%202).md))
was recorded before this handout, so it says nothing about teams, the ZIP or grading. It does:

- **Works the six questions for all three starters** (ClassVote, ClassFund, ClassTicket): model answers. "The last row is the most
  important one" (Q6, what the chain can't prove), and "what I will check… these questions".
- **Names each starter's weak spot**: one student with three addresses votes three times; the organiser can collect and vanish;
  ClassTicket has no `collect`, so the money is stuck forever. Refunds: check, write zero, then pay.
- **A refused transaction still costs gas** (useful for "show me one transaction").
- **If your website dies, the contract still works from Remix or Etherscan.** That's his answer to "who can switch it off?".
- **A quiz on this material** is announced, including questions about the three contracts. That isn't in the handout.
- ⚠️ He mentions "maybe the exam on this day"; the handout says the project replaces the final. Trust the handout.
- ⚠️ His Remix gas numbers (ClassVote deploy 471,527, a vote 66,448) are far below the handout's Sepolia estimates. Budget test ETH by the handout.

## Team first: the poll closes Sun 12-06

Teams are formed in the [Term Project II team poll](https://eclass.inha.ac.kr/mod/choice/view.php?id=73942)
(36 teams, **6–8 members**). No pick by Sun 12-06 23:55 = placed at random; teams under 6 get random members.
Your team number from the poll is the `NN` in the ZIP name and the `team` column of `team.csv`.

## What the team does, in five steps

1. **Pick one real problem** at INHA or in Uzbekistan. From the handout's list or your own. No approval needed.
   *If you cannot say in one sentence what the contract does, the idea is still too big.*
2. **Answer the six questions** (below), one sentence each, **before writing code**.
3. **Build and deploy on Sepolia.** From a starter or from scratch, but it must end up yours: your own names and
   texts **and at least one rule the starter doesn't have** (a `require` line or a function). Mark that rule in the sheet.
4. **Everybody uses it.** Each member sends ≥ 1 successful transaction to the contract from their own registered
   address and writes the hash in `team.csv`. Deploying counts for the deployer.
5. **Present it** in the 10-minute slot and answer the questions.

**Deploy in the first week, not on the last evening.** Sepolia needs test ETH, and faucets fail. The deployer
needs the most; teammates can top each other up with a plain transfer (as in Homework 2).

## The floor: below this a project is not graded

| # | Rule |
|---|---|
| 1 | One contract on Sepolia, deployed by a team member **from their registered address** |
| 2 | **Your own**: your names/texts + ≥ 1 rule of your own, marked in the sheet; any member may be asked to explain it |
| 3 | **Every member on the chain**: ≥ 1 successful transaction to the contract from their own registered address |
| 4 | **Sepolia only. Any payment ≤ 0.001 ETH** — change the starter's price (ClassTicket ships at 0.01 ether, ten times too much) |
| 5 | `src/` **compiles in Remix as it is**, with Remix's default compiler, and is exactly the code at the contract address |

## The four starters

| File | What it does | Good start for | Deploy gas (handout's estimate) | Gap left in on purpose |
|---|---|---|---|---|
| `ClassVote.sol` | one yes/no question, one vote per address | elections, polls, a club or mahalla decision | ~2.96 M (≈ 0.0044 Sepolia ETH at 1.5 gwei) | **any** address can vote, not only members |
| `ClassFund.sol` | fundraiser with a goal; refunds until the goal is hit; organiser collects after | events, charity, shared purchase, escrow-style deals | ~4.57 M | can't prove how the money is spent; no deadline |
| `ClassToken.sol` | plain ERC-20 (OpenZeppelin 5.6.1), 1000 CLS to the deployer | vouchers, points, credits | ~6.22 M | no rules at all beyond ERC-20 |
| `ClassTicket.sol` | ERC-721 ticket: pay `price`, get the next seat (100 seats) | tickets, certificates, membership cards | ~13.61 M (≈ 0.02 Sepolia ETH) | **no way to withdraw the ticket money**; price 0.01 ETH breaks rule 4 |

Per-transaction estimates: a vote ≈ 240 k gas, a gift to the fund ≈ 247 k, a ticket ≈ 363 k.
**Closing one of the deliberate gaps is a perfectly good "rule of your own"**, e.g. a member whitelist in ClassVote,
a `withdraw()` for the ticket money (check → write → pay), a deadline in ClassFund.
ClassToken and ClassTicket import OpenZeppelin by a versioned path (`@openzeppelin/contracts@5.6.1/...`), which Remix resolves by itself.

## The six questions (12 points on the sheet, + 4 for saying Q6 in the pitch)

One honest, specific sentence each:

| # | Question | A good answer |
|---|---|---|
| 1 | What lives in the contract? | names the variables: "who voted, and the two counts" |
| 2 | What stays off the chain? | something real: the concert, the printer, the discussion |
| 3 | Who holds the money? | an address, or "nobody: there is none" — never "the blockchain" |
| 4 | Who pays the gas? | the person, for each button |
| 5 | Who can stop or change it? | "nobody" or "the deployer, with this function", shown in the code |
| 6 | What can the chain not prove? | the honest one: that an address is one student, that the roof was repaired |

## The handout's idea list (pick, change, or bring your own)

Each idea comes with its "hard question", the part the chain can't settle, which is where the presentation gets interesting.
Two teams may pick the same idea; the contracts and answers must be their own.

**At INHA:** club-president election · student-council budget vote · canteen dish vote · course feedback poll
(ClassVote) · student-event fundraiser with refunds · graduation-party fund · shared printer for a dorm floor ·
textbook sale with release on delivery · lost-student-card reward (ClassFund pattern) · concert/hackathon tickets ·
seminar attendance certificate · employer-checkable diploma · club membership card · reading-room/lab booking
(ClassTicket, mostly no price) · print credits / canteen vouchers · volunteer-hour points · campus café loyalty
(ClassToken) · a two-signature team wallet (own contract).

**In Uzbekistan:** mahalla common fund · farmers' cooperative purchase vote (ClassVote) · school-roof repair fund ·
public charity collection · rented-flat deposit · hashar tools-and-food fund (ClassFund) · concert/football tickets ·
Samarkand–Bukhara–Khiva museum pass · Rishton ceramics / Margilan silk certificate · phone warranty card ·
volunteer badges (ClassTicket) · cotton/fruit batch record (own contract) · bazaar shared loyalty points ·
marshrutka ride credits · remittance so'm token (ClassToken).

## team.csv: checked by script before the slots

Header exactly: `team,contract,student_id,full_name,address,tx_hash,what_it_did` — one row per member
(see [team_csv_example.csv](team_csv_example.csv)). `contract` is the same in every row; `address` is 42 characters;
`tx_hash` is 66. One transaction per member, none used twice. His script asks Sepolia whether each transaction
**exists, succeeded, was sent from that member's address, and went to the contract**.
Check your own row: `https://sepolia.etherscan.io/tx/<hash>` → **From** = your address, **To** = the contract
(or "Contract Creation" for the deployer), **Status** = Success.
**A missing or failing row = zero for that member**, and the team loses a share of line 3.

## What you hand in

```
SOC4190_TP2_Team<NN>.zip        (NN = two digits, e.g. Team07)
├── sheet.pdf                   the project sheet (template → PDF), with the AI-tool line if you used one
├── team.csv
├── src/
│   └── <YourContract>.sol      exactly the deployed code (all files if several)
└── slides.pdf                  optional, at most 5 slides
```

A team that uploads nothing does not present.

## The 10-minute slot

Everyone in the call, **camera on**, display name `Team NN – Surname Name`. One member shares a screen with
**Remix, MetaMask and Etherscan already open** (and no window showing a phrase).

| Minutes | What happens |
|---|---|
| 0–5 | Pitch, in this order: (1) the problem and who has it; (2) the contract in Remix and **the lines that are your own rule**; (3) **one live Sepolia transaction** from a member's MetaMask, then the result read back (a call or Etherscan); (4) your honest answer to Q6 |
| 5–8 | Questions. **He picks which member answers**, and that member answers alone |
| 8–10 | Next team connects |

**The four questions every team gets** (you don't know who'll be asked):
1. **Why a blockchain?** What would be worse as a shared spreadsheet or the university's database?
2. **Who can stop or change it?** Show in the code what the deployer can do that nobody else can.
3. **Show me one transaction** on Etherscan: who sent it, what it did, how much gas, and why that much.
4. **How could somebody cheat it or rob it?** Which line stops them, or which line is missing?

Any member can be asked about any line; "I didn't write that part" is not an answer.
If Sepolia/faucet/MetaMask fails in the slot, open a transaction from `team.csv` on Etherscan and explain that one; it costs nothing.

## Grading (100)

| # | Line | Points |
|---|---|---|
| 1 | The problem: real, local, who has it and what they do today, understood in a minute | 45 between lines 1 and 2 (the handout doesn't split them) |
| 2 | It works: own contract on Sepolia, own rule shown in code, a live transaction | ↑ |
| 3 | Team on the chain: 15 × (members with a valid tx) ÷ (team size) | 15 |
| 4 | The four questions, answered by whoever was asked | 4 × 6 = 24 |
| 5 | Six questions on the sheet (12) + Q6 said in the pitch (4) | 16 |

Everyone gets the team total, except a member with no valid transaction (0) or absent/camera off (0).
AI tools are allowed for study and coding help; say which and for what in one line on the sheet. In the call, no tool answers for you.

## Checklist before upload (from the handout)

- [ ] ZIP named `SOC4190_TP2_Team<NN>.zip` with `sheet.pdf`, `team.csv`, `src/`
- [ ] Same contract address in the sheet and every `team.csv` row; it opens on sepolia.etherscan.io
- [ ] `src/` compiles in Remix as it is
- [ ] Your own rule marked in the sheet
- [ ] Every member has a row and has opened their own hash (From = them, To = contract, Success)
- [ ] All six questions answered, one sentence each
- [ ] No payment above 0.001 ETH
- [ ] No recovery phrase or private key anywhere
- [ ] You know your slot (eClass, 12-18), and you've run the pitch once against a 5-minute clock
