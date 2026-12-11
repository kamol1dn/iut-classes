# Blockchain: Homework 4 (5%): same contract, second chain · two bills

**Due: Wed 2026-12-16, 23:55 by the eClass clock.** The PDF says 23:59, but the eClass page says 23:55, and the LMS clock
is the one that counts. Submit on [eClass, assignment 74440](https://eclass.inha.ac.kr/mod/assign/view.php?id=74440).
Assigned 09.12.2026 (eClass week-14 section). Individual work, 100 points scaled to 5%. **The last homework.**

Files: [SOC4190 Homework 4.pdf](SOC4190%20Homework%204.pdf) (the handout, 8 pages) ·
[SOC4190 Homework 4 Template.docx](SOC4190%20Homework%204%20Template.docx) (write the report in this).
Built on week 13 *Scaling: Ethereum Beyond One Chain* ("Lecture 16" in the handout):
[summary](../../lectures/summaries/week13%20-%20Scaling%20-%20Ethereum%20Beyond%20One%20Chain%20(slides).md).
It re-uses your **Term Project I** work: `1_Storage.sol` deployed on Sepolia, then `store(N)`.

> **His rules, from the handout:** a screenshot or sheet without your student ID, your own address or your own
> numbers is worth **zero**. Explorer screenshots need the **address bar** visible and **From = your registered
> address**. Remix screenshots need the **Account box** and the **network number**. MetaMask screenshots need the
> network name and your address. No cropped corners, no phone photos of the monitor.
> **B.2 is handwritten** (paper, photographed or scanned, name and ID on top). A typed version scores zero.
> **Never** show a Secret Recovery Phrase or private key: the report scores zero.

## What you hand in

```
SOC4190_HW4_<StudentID>_<Surname>.zip
└── report.pdf     the template filled in and exported to PDF; answers numbered A.1, B.1 …
```

At the top of the report: **N**, your **registered address** (MetaMask Account 1, the one from HW2, TP I and HW3),
and your **Storage contract's address on OP Sepolia**.

**N** = the last five digits of your student ID read as a number (leading zeros drop; 00000 → 1). Example U2310123 → N = 10123.

## The second chain

**OP Sepolia** is the test network of OP Mainnet (an optimistic rollup). It stands on Sepolia; one sequencer makes a block
every **2 s** and posts batches to Sepolia. Check every character:

| | OP Sepolia | Plan B: Base Sepolia |
|---|---|---|
| Chain ID | **11155420** | 84532 |
| RPC URL | `https://sepolia.optimism.io` | `https://sepolia.base.org` |
| Currency | ETH | ETH |
| Explorer | `https://testnet-explorer.optimism.io` (or `sepolia-optimism.etherscan.io`) | `https://base-sepolia.blockscout.com` |
| **Bridge contract, on Sepolia** | `0xFBb0621E0B23b5478B630BD55a5f21f67730B0F1` | `0xfd0Bf71F60660E2f608ed56e1659C450eB113120` |

Use Plan B only if your ETH hasn't arrived on OP Sepolia after **30 minutes** or OP Sepolia doesn't answer, and say so at the
top of the report. If **neither** works for a whole day, write to him before the deadline with a screenshot, then do A.3–A.4 in
Remix VM with the file renamed `<StudentID>_Storage.sol` and use Remix's "transaction cost" in B.1.

**Test ETH:** have **≥ 0.005 Sepolia ETH** on Account 1 before starting. The crossing carries 0.001 ETH, and its fee is larger than a
normal send: every crossing he read on 8 Dec used **634,051 gas**. No faucet needed on OP Sepolia; the bridge gets you there.

## Part A: same contract, second chain (do this first; it needs two live networks)

| Task | What to do | Hand in |
|---|---|---|
| **A.0** add OP Sepolia to MetaMask | On the OP Sepolia explorer press **Add OP Sepolia** (top right), check chain ID **11155420**, approve. Or add a custom network with the five values above. Turn on "Show test networks" if needed | nothing |
| **A.1** one address, two chains | MetaMask on OP Sepolia: same address, different balance. Open `…/address/<your address>` on the OP explorer | MetaMask screenshot (network, address, balance) + 2 sentences: (a) same address? what is an address made from (Lecture 5: the public key)? (b) why a different balance? |
| **A.2** cross the bridge | MetaMask **on Sepolia** → Send **0.001 ETH** to the bridge address (compare the first and last 4 characters). Wait for *Success* on sepolia.etherscan.io, note the **Timestamp**. ~70–84 s later the ETH appears on OP Sepolia under the explorer's **Internal txns** tab (from `L2StandardBridge`); open the *Parent txn hash* for its Timestamp | Sepolia tx hash; Etherscan screenshot (From = you, To = bridge, Value 0.001, Success); OP explorer *Internal txns* screenshot; the two timestamps and the seconds between them |
| **A.3** deploy Storage on L2 | MetaMask on **OP Sepolia**. remix.ethereum.org (that exact address) → `contracts/1_Storage.sol`, compile. Environment: **Browser Extension → MetaMask** (the first item). **Not** "Sepolia Testnet - MetaMask", **not** "L2 - Optimism - MetaMask" (that is mainnet, real ETH). Check Remix shows **11155420**, your account, a non-zero balance. Deploy `Storage`, value 0 | contract address; deploy tx hash; Remix screenshot (Environment + 11155420 + Account); explorer screenshot of the deploy (From = you, Success) |
| **A.4** store N, read it back | `store(N)` → Transact → Confirm; then `retrieve` → `0: uint256: N` | store tx hash; explorer screenshot (From = you); Remix screenshot with retrieve = N, Account and contract address visible |
| **A.5** three questions | 1–2 sentences each, typed. (1) Where is the 0.001 Sepolia ETH now, and what must happen before you can spend it on Sepolia again? (2) Who chose the block and order of your deploy and store on OP Sepolia, and how does Sepolia learn of them? (3) Name two of the lecture's four "who is in charge" questions and what each answer costs an optimistic-rollup user | the three answers |

Lecture hooks for A.5: the bridge **locks** on L1 and the L2 copy must be **burned** to unlock, after the **7-day challenge period**
on an optimistic rollup · **one sequencer** orders the L2 and posts **batches** (blobs) to L1 · the four questions: who orders,
who can replace the contracts (a 2-of-2 multisig), how long to take money out (7 days), where the data is (blobs, ~18 days).

## Part B: two bills (reading and arithmetic)

You now have the same two actions on two chains: deploy + `store(N)` on **Sepolia** (Term Project I) and on **OP Sepolia** (A.3, A.4).
If your TP I transactions are gone, redo them on Sepolia now (about ten minutes).

### B.1 The gas diary: four transactions, typed

Copy exactly what each explorer page shows, **with units**:

| Row | Sepolia (sepolia.etherscan.io) | OP Sepolia (testnet-explorer.optimism.io) |
|---|---|---|
| Nonce | Other Attributes → Nonce (*Click to show more*) | *View details* → Other → Nonce |
| Gas used | "Gas Limit & Usage by Txn": the **second** number | "Gas usage & limit by txn": the **first** number |
| Gas price | Gas Price | Gas price |
| Transaction fee | Transaction Fee | Transaction fee |
| L1 fee | — | L1 fee |

Table columns: Sepolia deploy · Sepolia store N · OP Sepolia deploy · OP Sepolia store N; rows: hash (first 10 characters), block
number, nonce, gas used, gas price, transaction fee, L1 fee. Then three answers:

1. Is "gas used" the same for the same deploy on both networks? Give both deploy numbers and the ratio. (Sepolia already runs newer
   rules where a new storage line costs extra; his estimates were **673,817** gas on Sepolia vs **118,733** on OP Sepolia.)
2. Your deploy's nonce on OP Sepolia vs your account's nonce on Sepolia, and why they differ for the same address (each chain keeps
   its own count).
3. Who receives the first bill, and what does the second bill (the L1 fee) pay for? (Sequencer / execution vs. the share of the blob
   that carries your transaction to Ethereum.)

### B.2 ✍ Price it by hand (handwritten, photographed)

Use the **gas used** of your two OP Sepolia rows: **Gd** (deploy) and **Gs** (store). Prices measured 3 Dec 2026:

| | Ethereum | Base | OP Mainnet |
|---|---|---|---|
| paid per unit of gas | 2.99 gwei | 0.00650 gwei | 0.00100 gwei |

1 ETH = 1,000,000,000 gwei = **1,577.52 dollars**. Model from the lecture, one ClassVote vote:
66,448 × 2.99 gwei = 198,679.52 gwei = 0.00019867952 ETH × 1,577.52 = **0.3134 dollars**.

Write out every multiplication:

1. Gd priced on Ethereum, Base and OP Mainnet (three dollar figures).
2. Gs priced on the same three chains.
3. A class vote with **N voters**, each sending one transaction of Gs gas: the total on Ethereum and on OP Mainnet.
4. How many times cheaper OP Mainnet is than Ethereum in your numbers (= 2.99 ÷ 0.001 = 2,990 whatever the gas), and one sentence:
   which part of an L2's bill this pricing leaves out (**the L1 fee**: see your B.1 table).

Keep at least three digits after the leading zeros (0.000687, not 0.0007). The sheet shows Gd and Gs at the top, six prices, two
totals, the ratio and the sentence, with your name and student ID.

## Part C: price your team's dApp (optional, no points)

Useful for the Term Project II talk. In **Remix VM** (not Sepolia), deploy your team's contract and run two of its actions; read
"transaction cost" in the terminal for each. Price the three on Ethereum 2.99 · Arbitrum One 0.0301 · Base 0.00650 · OP Mainnet
0.00100 gwei at 1,577.52 dollars per ETH (twelve results). Then answer the lecture's six questions for your dApp (cost, block time,
who orders, who changes the rules, how money gets out, same contract?) and say on which kind of chain it should live.

## Submission checklist (from the handout)

- ZIP named `SOC4190_HW4_<StudentID>_<Surname>.zip` with a `report.pdf` that opens.
- N, registered address and OP Sepolia Storage address at the top.
- The crossing was sent **on Sepolia**, from your registered address, to **this handout's** bridge address; its hash is in the report.
- Your OP Sepolia Storage still returns N from `retrieve`.
- B.1 has four filled columns, with units.
- Every explorer screenshot shows the address bar; every Remix screenshot shows the Account and network number.
- B.2 is a photo of handwriting with name and ID.
- No seed phrase or private key anywhere.

## Watch out

- **MetaMask "smart account" / EIP-7702 delegation.** If MetaMask sends your bridge deposit as a smart-account transaction, Etherscan
  shows **To = a delegation contract**, not the bridge. That breaks the A.2 screenshot rule (To = bridge), and the bridge may refuse a
  sender with code. Before you confirm A.2, check the To field in MetaMask. If it isn't the bridge, turn off the smart-account
  option for that send.
- Remix's network list has a real-money "L2 - Optimism" entry. Use **Browser Extension → MetaMask** and confirm **11155420**.
