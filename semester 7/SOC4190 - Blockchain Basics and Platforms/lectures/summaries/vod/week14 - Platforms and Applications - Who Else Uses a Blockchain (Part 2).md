# Platforms and Applications: Who Else Uses a Blockchain? (Part 2)

**Blockchain · Week 14 · 42:56 · Jalolliddin Yusupov**
Video: [mp4](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).mp4) · Transcript: [txt](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).txt) · Subtitles: [srt](../../vod/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%202).srt)
Slides: [pdf](../../slides/week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).pdf) · Slide summary: [md](../week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(slides).md) · Part 1: [md](week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).md) · Term Project II: [README](../../../homework/term-project-2/README.md)

**Lecture 17, Part 2: who actually uses it, and what died.** It covers **how many liars a group survives** (n ≥ 3f + 1),
**Hyperledger Fabric** (its words, one transaction, Fabric vs Ethereum, a live news search), the **graveyard and the garden**, **TradeLens**,
**Walmart Canada's freight bills**, Australia's **CHESS**, the **mangoes** and the oracle problem, **five reasons projects die**, **stablecoins**
on public chains and their laws (**MiCA**, **GENIUS Act**), who pays with them, **tokens and small print**, **the other platforms**, **IPFS**,
and the **test for your dApp** (slides pp. 18–36). It ends abruptly at [42:44]: "Here I will stop, see you in the next videos."

---

## 🥚 Hidden messages and small print

- **No easter egg.** It picks up at p. 18: "So we were here and we spoke about the Raft… **Exercise time now**" [00:01].
- **More lectures are coming**: Uzbekistan "strongly banned" crypto "in the past, but now we have a **licensed** crypto exchange" (the name
  is unclear in the audio), "**I will speak about this in the next lectures**" [28:08–28:25]. And the sign-off: "see you in the next videos".
- **Live checks**:
  - **Fabric news** [11:20–12:34]: he searches "Hyperledger Fabric" news: "since January 2026, there's been much"; **AWS** (Amazon Managed
    Blockchain) offers Fabric, "because I used **Azure** in the past". "Not much as you can see, because it's not that common… now you can
    propose this."
  - **GENIUS Act news** [33:01–33:30]: "this is changing every single month… last time they were also planning to sign it, they couldn't do
    it." He reads a headline ending "final rule… effective on June 18", then "okay, now I'm not going to go in detail in these rules."
    ⚠️ Not checked here. The slide says **in force 18 Jan 2027**. Use the slide's date.
- **His opinions on trust**:
  - **JPMorgan's token**: "this one is **quite shady**… I think we spoke about this earlier, this one I really don't trust" [35:15]. ⚠️ The audio
    doesn't make clear which row he points at; JPMorgan's **JPMD** (on Base) is the row just read.
  - **BlackRock's BUIDL**: "there are a lot of shady things inside… you have to read the legal contract… now you can put it into AI" [35:38].
  - **Robinhood**: "very shady advertisement" for stock tokens: "no ownership, no voting… you just bet on the price" [36:51].
  - **Telegram**: "Telegram is shady. Don't trust on Telegram yet because it has some problems in trust" [36:41].
  - **Libra**: "I was really hoping to get this product. It was really nice" [27:09].
- **Personal**: he uses **PayPal** [34:21]; he signed up for **Robinhood** in the United States and "was able to buy the stocks on a phone"
  [36:05]; "my friend works in a **Korzinka**", the biggest customer of many farmers [18:11]. His **operating systems** course studied **ext4**
  last week [38:33].
- **Out of scope, in his words**: Tron's **TRC-20** ("I'm not going to cover this") [29:45]; the details of the stablecoin laws [33:30];
  how IPFS keeps files alive ("other mechanisms… **not part of this course, it's too much** for this course") [41:54].

### 🎯 Flagged for Quiz 4, Term Project II or exams

- **"Exercise time now"** [00:09] on **n ≥ 3f + 1**: "**you just need to apply the formula** that we have seen" [01:36]. f = ⌊(n − 1) ÷ 3⌋,
  votes needed **2f + 1**. Expect new n (the slide summary's drill has n = 10 → f 3, votes 7; f = 4 → n 13, honest 9).
- **Term Project II, your 10 minutes** [42:18–42:44]: "**you will be asked why your idea needs the blockchain. So answer with these six
  questions**… name the parties: who will write, who will read, who will cheat, who is nobody's boss. **So I will be asking these
  questions.**" That's the handout's question 1, "Why a blockchain?", and p. 35's table.
- **"Just remember… ask the questions in this way, Q1, Q2, Q3"** [41:54], about the scorecard (p. 34).
- **"If you have one trusted operator, database is always the answer"** [22:07], and "**you need to ask the test before the code**" [28:49].
  The CHESS case (Q3 ✗) is the model answer.
- **Why projects die** (p. 27) [26:22]: "in almost none of the closed projects… **blockchain itself was not the problem**. They died of people,
  or the money, or the law." Match project → reason (drill 15 in the slide summary).
- **Read the small print of a token** [35:15–37:18]: "don't trust the name of the token… read the legal contract."

### ⚠️ Spoken slips (checked against the slides and the slide summary)

- **n = 180: "the number of liars cannot be 59, but you can still survive"** [01:45]. It's the reverse: **180 members survive f = 59 liars**
  (⌊179 ÷ 3⌋ = 59) and need **2f + 1 = 119** votes. He skips the slide's example (**Cosmos Hub**, a block every **5.6 s**).
- **Fabric versions** [02:59]: "2026 June version 3.1, because **2.5**… **is not supported anymore**." The slide: current **3.1.5 (June 2026)**,
  and **2.5 is the long-support line** for production.
- **TradeLens "in December it was terminated"** [16:17]. The slide: closure **announced 29 Nov 2022**, **switched off early 2023**.
- **"The stock exchange that gave up the Hyperledger Fabric"** [20:32] and "go back to using a database instead of the Hyperledger" [21:19].
  The ASX's ledger was from **Digital Asset**, not Fabric (p. 22 lists the platform as Digital Asset).
- **"More than $250 million"** [21:06]. The slide: **245–255 million Australian dollars** written off. Then a court fined the ASX **A$20.5 M** (2026).
- **Mangoes: "it took them two seconds"** [23:30]. The slide (and Walmart's testimony): **2.2 seconds**, against about **7 days**.
- **USDT on Ethereum, 84 → 80 billion, "of course because of the price of Ethereum"** [29:34]. USDT is a **dollar** token: 1 USDT ≈ $1 whatever
  ETH does. The fall (**84.3 → 80.3 billion**, −4.0 billion, −4.745%) is tokens leaving that contract, not ETH's price.
- **"10 percent increase in this market"** [33:52]. The slide: the total fell from a peak of **312.3 billion (17 May 2026) to 280.5 billion**,
  **−10%** (−10.183%). Up only since Dec 2024 (197.5 → 280.5, +42.025%).
- **Swift's shared ledger "since August 2026"** [14:02]. The slide: running **since 2025**, **first live payment Aug 2026**.
- **IPFS "another application of the blockchain… a different blockchain"** [38:33, 41:35]. IPFS is **not a blockchain**: it's computers
  sharing files **by their hash**, and any computer may **pin** a file, "**nobody is paid to**". The chain keeps only the **address**.
- **The Bored Ape picture**, rounded or misheard [39:32–40:35]: "133 kilobytes" ✓ (**133,270 bytes**), but later "a png file that is
  **133 bytes**". "**4,000** pieces" is **4,165** (133,270 ÷ 32 = 4,164.69, rounded **up**); "**22,000** gas" is **22,100**; "**400** dollars" is
  **$434.164**. The slide's working: 4,165 × 22,100 = **92,046,500 gas** (1.534 blocks of 60M) × 2.99 gwei = 0.27522 ETH × $1,577.52.
- **Robinhood "a very famous stock exchange using a phone"** [36:05]. It's a **broker app**, not an exchange. The slide's row is its **EU stock
  tokens on Arbitrum**: not shares.
- **TON: "Telegram already stopped itself. It quit using the TON"** [38:09]. The slide: Telegram **quit the project in 2020**, yet TON today
  **lives inside Telegram** (wallet, Mini Apps, gifts as NFTs). "Lives with one app" is the catch.

### For Quiz 4 and Term Project II: what this part gives you

- **Calculations** (method, new numbers): BFT **f and 2f + 1** (§1); stablecoin **shares and % change** (§9–10: 94.2 ÷ 245.4 = 38.386%;
  312.3 → 280.5 = −10.183%); **storing a file on-chain** (§13: bytes ÷ 32 rounded up × 22,100 gas × gwei × 10⁻⁹ × ETH price); **blocks per
  day** = 86,400 ÷ seconds per block (§12). Type answers with a dot and no commas (`38.386`, `92046500`).
- **Fabric's five words** (§2): organisation + certificate, peer, **chaincode** (Go, Java, JavaScript), **channel**, **ordering service** (Raft,
  or BFT since 3.0). The four steps: **propose → endorse (run, don't write, sign) → order → check and write**.
- **Term Project II**: the six questions in order for your own dApp (§14), and the law row: "no money changes hands; or: we use test ETH
  only" (Part 1: "nothing illegal about this if you don't involve any money").

## 1. How many liars can a group survive? [00:01]

**n ≥ 3f + 1**, and a decision needs **more than two-thirds, 2f + 1** votes, "so that the two honest majorities always overlap in an
honest member". "You have seen this in the Ethereum" (finality by a ⅔ stake vote).

| n | f | 2f + 1 | What he says |
|---|---|---|---|
| 3 | 0 | 3 (slide) | "it's not enough… three flatmates, one liar wins every argument" |
| 4 | 1 | 3 | "four banks, one might be hacked is fine" |
| 7 | 2 | 5 | "two liars expected is fine" |
| 180 | 59 | 119 | ⚠️ "cannot be 59, but you can still survive" |

"**Small groups are fast and every member counts**" [01:20].

## 2. Hyperledger Fabric, the companies' blockchain [02:08]

- "A very famous blockchain platform for companies": **open source, no coin**, every member known by a **certificate** ("you must bring your
  certificate"), contracts in ordinary languages (**Go, Java**, JavaScript). Kept by the **Linux Foundation**'s decentralised-trust home.
- "I'm sure you didn't hear about this product in your life… because this is for the private company" [02:59]. On **Azure** or **AWS** "there
  is a Hyperledger Fabric. You can just install it and employ it."
- **The words** [03:27–05:03]:

| Fabric | His gloss | Ethereum |
|---|---|---|
| organisation and certificate | "every member is a company… carries a certificate" | a key with no name |
| peer | "the same as a node" | node |
| **chaincode** | the smart contract, in Go, Java, JavaScript "and some more" | Solidity |
| **channel** | a private sub-ledger shared by "just a small group" | nothing: Ethereum is public |
| **ordering service** | a few nodes put signed transactions in order and cut blocks; "**they don't run them**"; they agree by **Raft** or **BFT** | "anyone… can assemble the blocks" |

## 3. One transaction in Fabric [05:28]

- **Why not every node runs everything**: "banks don't want to show their deal to every member… if there is a big secret deal."
  "In Bitcoin and Ethereum, everybody checks everything. In Fabric, members just **trust the named peers' signatures**."
- The four steps [06:24–08:45]:
  1. **Propose**: the app sends the request to some peers.
  2. **Endorse** = "**simulation and signing**", "a very unique step": only the peers named in the **policy** run the chaincode, **don't write
     yet**, sign the result "to prove that they did work".
  3. **Order**: the ordering service puts the signed results "in a specific order" into a block.
  4. **Check and write**: every peer of the channel checks the **signatures** and that nothing changed meanwhile, then writes; bad ones are marked.
- "**Faster, private, and because fewer parties check, you don't have to spend too much energy**" [09:10]. "Mostly it relies on a trust."

## 4. Fabric vs Ethereum [09:10]

"**Ethereum allows any stranger to trust the rules. Fabric lets only the known rivals share the record** without trusting one of them to keep it."
His row-by-row read [09:42–11:20]: join (anyone / certificate holders) · coin (**ETH** / **none**: "members pay their own servers… just pay for
the energy") · data (everyone / each channel's members) · blocks (proof of stake, thousands / Raft, or **BFT since 3.0**) · contracts (Solidity
on the EVM everywhere / Java, Go, JavaScript, run by the named peers) · **a member leaves** (nothing happens / "the others must decide…
**if the big one leaves, usually the network ends**") · seen where (every lecture / "**it runs inside the companies, you don't see it in the news**").

## 5. The graveyard and the garden [12:34]

Red = closed, green = running and growing. "**The closed ones here were mostly technology that worked**… but there was another reason" [14:16].
His remarks on p. 22: Long Blockchain "of course died, thrown off from Nasdaq"; TradeLens and we.trade on Fabric ("we're not seeing [we.trade]
today"); Marco Polo; CHESS "worked at some point"; **Libra** stopped by regulation; **Walmart Canada** "working now… **70% disputes, now under
2%**"; **Swift**'s shared ledger ("last year we didn't see this"); stablecoins "**280 billion dollars**" today.

## 6. TradeLens: good software, wrong owner [14:40]

- **Maersk** (a giant container line) + **IBM**, **2018–2023**, on Fabric: carriers, ports and customs see the **same container events at the same
  time** "because there are people who don't trust each other", without showing them to the public.
- Test: a **consortium of rivals**, nobody's boss (Q1–Q5 ✓, Q6 ✗). But "**only two owners**. For every other shipping line, **the operator was
  the competitor**" [15:33]. Other lines "were not willing to share the data… because Maersk was already itself a competitor" [16:26].
- Closed: "**full global industry collaboration has not been achieved**" (⚠️ he says December; see slips).

## 7. Walmart Canada's freight bills: same platform, other ending [17:00]

- Walmart Canada and **about 70 trucking companies** argued over most invoices. In **2019** each load's data went on a **shared Fabric ledger**
  that both sides see and that **computes the bill** [17:19].
- Test: many writers ✓, nobody all trust with the numbers ✓, known members ✓, no outsiders → **a private chain with a guest list**. "**Still
  this one is working.**"
- **Why it worked**: "the biggest customer asked everyone to join." His **Korzinka** parallel [18:11–20:05]: Korzinka is the biggest customer of
  many farmers; "if Korzinka tomorrow wants to… force them to use it, trust me, they will use it."
- Numbers [18:56]: before, **70%** of invoices disputed · running after **60 days** of work on Fabric · **Aug 2020**: about **2%** (slide: under
  2% of **150,000+**). Every carrier "gained by being paid faster".
- "**Technology is not a problem. Same technology I showed you earlier. This time, just the right person at the right time is asking**" [20:05].

## 8. CHESS and the mangoes: a trusted party, and the oracle [20:30]

**Australia's exchange** [20:30–22:31]: the **ASX** tried to replace its share registry with a blockchain in **2017**. "A very big failure… I also
read this in the news." It wrote off about **$250 million** (⚠️ A$245–255 M), went back to a **database**, and was **fined** for misleading the
public. Test: many writers, but "**the ASX itself was trusted**… blockchain was completely not needed." "**If you have one trusted operator,
database is always the answer. Don't try to reinvent the wheel.**"

**Mangoes** [22:31–26:22]:
- **2016–17**, Walmart and IBM traced sliced mangoes back to the farm. His Korzinka picture: a rotten tomato, and "tracking the distributor is very
  difficult". Before: **7 days**. With the shared ledger: "two seconds" (slide **2.2 s**).
- **2018**: Walmart told its **leafy-greens** suppliers to join by **2019**. **May (2025)**: IBM withdrew **Food Trust** from sale.
- **The limit** [23:45]: the chain shows **who typed what, and when**, but "cannot verify if data is actually true… in the real world". A farmer
  types the wrong farm name on a tablet, and "**this mistake will stay there forever**".
- **The oracle problem** (from the DeFi lecture) [24:37]: oracles read the outside world (exchange rates last time). Here, his addition: people
  put a **temperature sensor** in the trucks as an oracle, so the chain learns when the freezer goes out of range [25:04].
- What made it work at first: "Walmart was the giant customer", so suppliers typed their records into one shared system.

## 9. Why projects die: five reasons [26:22]

| Reason | His example |
|---|---|
| a trusted party already existed, and was cheaper | "that's why they used the database" (CHESS) |
| the rivals wouldn't join | TradeLens |
| the law said no | **Libra**, "given by Facebook": European regulators, fear of **money laundering**, rebranded **Diem**, "the politicians made it impossible to launch" · **Brazil's Drex**: stopped in its pilot because its privacy design didn't match Brazil's law · and **Uzbekistan**: crypto "strongly banned in the past", a licensed exchange now |
| the data entering it wasn't trustworthy | food labels: "the chain keeps only what is typed" |
| it was only a word | Long Blockchain |

"**You need to ask the test before the code**" [28:49].

## 10. Digital dollars on public chains [28:49]

- **USDT and USDC** = tokens: a contract with a balance per address, created by a company that holds real dollars.
- **15 Nov**: **84 billion** USDT on Ethereum; "today, I checked, it is **80 billion**" (⚠️ his reason for the fall; see slips).
- **Most USDT is on Tron**: "Ethereum is expensive… Tron is quite cheap." On Tron it's **TRC-20**; "if you want to share your money from Tron to
  Ethereum… locking your money inside the Tron" (the bridge from Lecture 16) [30:11].
- Numbers he reads: **Tron $94 billion · Ethereum 80 · USDC 46 billion**, then **BNB** (Binance's smart chain). "Quite real money moving every
  second… anyone can join… **this is actually what is working currently in the world**" [30:37].
- *(Slide total: **245.4 billion** on eight contracts; Tron's share **38.386%**.)*

## 11. Why stablecoins passed, and the laws [31:00]

- Test: sender and receiver are **strangers in two countries**, **no bank common to both** → **Q4: public chain**. "Yet the issuer is a **trusted
  third party**… it holds the dollars and **can freeze the tokens whenever they want**… you saw the function, right? It can actually block your
  money" [31:23].
- **Laws**: "it can actually disrupt the market if something goes wrong" [31:44].
  - **MiCA** (EU): an issuer needs a **licence and full reserves**; EU exchanges had to **stop offering USDT** by the **end of March 2025**, "that's
    why stablecoins are actually not working in Europe now" [32:08].
  - **GENIUS Act** (US): at least **$1** of cash, deposits or short government debt per token; only approved issuers; **no interest** to holders;
    "going to be **forced January 18**" (slide: in force **18 Jan 2027**) [32:37].
- The market: ⚠️ "**10 percent increase**" [33:52]; the slide says **−10% since May** (see slips).

## 12. Who pays with them [33:58]

- "Not only the traders": a worker abroad sends dollars home "without bank in the middle for very few transaction fees"; shops accept them; card
  companies settle bills.
- **PayPal**: "I use PayPal. Now PayPal has its own token, **PYUSD**. There are **one and a half billion** tokens" [34:21].
- The p. 30 list, skimmed [34:47]: **Visa** (USDC), **Stripe** ("a very famous company for transactions"), PayPal, **JPMorgan** (⚠️ "quite shady", see
  small print). "We trust them because we know these companies, **but not always**. Always read the small print."

## 13. Tokens: read the small print [35:15]

- **BlackRock's BUIDL**: "a token is just the name… you have to read the legal contract."
- **Robinhood** [36:05]: got popular "in the last two, three years"; anyone can invest on a phone, "that's why there is a lot of volatility". Its
  **stock tokens**: "**not shares**… no ownership, no voting… you just bet on the price."
- **Nasdaq's pilot** [37:18]: "real shares… quite better… the **same rights** as a share, but again you have to read the details."

## 14. The other platforms [37:18]

Read in one breath from p. 32: **Solana** "is a problem because sometimes it's off", **offline 19 hours in 2023** · **Tron** cheap, "but only
**27 elected block producers**" · **BNB Smart Chain**: cheap Ethereum-style apps from Binance, "there was a theft and then it was stopped" ·
**TON**: inside Telegram (⚠️ "Telegram… quit using the TON") · "and there are many more… you should read about them before using it."
*(Slide's measured block times: Ethereum 12.02 s, Solana 0.21 s, Tron 3.00 s, BNB 0.45 s, TON 0.41 s, Avalanche 0.99 s, Polygon 1.50 s.)*

## 15. IPFS: where the files live [38:33]

- **InterPlanetary File System**: "a file system, like **NTFS**, like **FAT32**" (and the **ext4** of his OS course), but computers share files **by
  their hash**: the address is computed from the bytes, change something and the address changes.
- **Why not store the picture in the contract?** [39:19]: a **133 KB** image = "**4,000** pieces of 32 bytes", each "**22,000** gas", "**$400** just
  for sharing this file inside Ethereum… because you have to put this image on **every computer in the world**." *(Slide: 4,165 pieces,
  22,100 gas, 92,046,500 gas, **$434.164**.)*
- **Bored Ape #0** [40:07]: `tokenURI` gives an **ipfs://** address; the small description holds the picture's address; any computer that
  chooses to **pin** it keeps the file. How do you know it's not a copy? "**Run it through the hash function.** If it gives you the same result,
  it's the same file" [41:03].
- "**The chain keeps the address, somebody else will keep the file.**" If those computers go offline the file is lost; the rescue mechanisms are
  "too much for this course" [41:54].

## 16. Your team's dApp: run the test first [41:54]

- p. 34 in one line: "Just remember… ask the questions in this way, **Q1, Q2, Q3**."
- p. 35 [42:18]: "In your **10 minutes**, you will be asked **why your idea needs the blockchain**. Answer with these **six questions** in this order,
  name the parties: **who will write, who will read, who will cheat, who is nobody's boss**. So **I will be asking these questions**."
- p. 36 [42:40]: "Now you know how to put any blockchain idea through these six questions, and if they answer, you can actually start implementing."

---

## Course announcements

None in this part: no dates for Quiz 4 or Term Project II, no grades or office hours. The only course-related lines are the **Term Project II**
warning above ("you will be asked why your idea needs the blockchain… I will be asking these questions" [42:18–42:44]) and "I will speak about
this [Uzbekistan's licensed crypto exchange] **in the next lectures**" [28:23]. The teams and quiz-cheating talk is at the end of
[Part 1](week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).md).
*(From the course files, not said here: Quiz 4 opens **Wed 12-16 10:00**, closes **Wed 12-23 23:59**; Term Project II files **Sun 12-20 23:55**,
slot timetable on eClass **Fri 12-18**, presentations **21–27 Dec**, 10 minutes, camera on.)*

---

**Back to [Part 1](week14%20-%20Platforms%20and%20Applications%20-%20Who%20Else%20Uses%20a%20Blockchain%20(Part%201).md)**: the iced-tea company, the six-question test,
permissioned chains and the consortium, consensus, **pBFT**, **Raft** (with the live demo) and majority vs supermajority. **Next:** Quiz 4 (the last quiz)
and the Term Project II presentations.
