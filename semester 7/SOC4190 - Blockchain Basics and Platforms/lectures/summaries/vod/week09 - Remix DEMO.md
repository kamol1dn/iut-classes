# Remix DEMO

**Blockchain · Week 9 · 22:03 · Jalolliddin Yusupov**
Transcript: [txt](../../vod/week09%20-%20Remix%20DEMO.txt) · Subtitles: [srt](../../vod/week09%20-%20Remix%20DEMO.srt)
Slides: [pdf](../../slides/week09%20-%20Demo%20-%20Remix%20(slides).pdf) · Slide notes: [md](../week09%20-%20Demo%20-%20Remix%20(slides).md) · Gas, Wei, Fees: [md](week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).md) · Term Project I: [README](../../../homework/term-project-1/README.md)

**Write, compile, deploy, store, retrieve**: the whole life of a tiny contract (`Storage.sol`) in one browser tab, and the one idea he calls
"very, very important": a **transaction** (signed, paid, in a block, changes state) vs a **call** (free, no signature, no block).

---

## 🥚 Hidden messages and small print

- **No easter egg** in this part.
- **How to watch it** [01:49]: "This video has to be watched in this way: **stop my video, try it by yourself**, run it, and come back." At the end [21:02]:
  "Before continuing, please make sure you open this file, deploy it and run it."
- **"Your project will be based on this"** [21:50]. [Term Project I](../../../homework/term-project-1/README.md) (due 18 Nov) is this demo redone on
  **Sepolia with MetaMask**, storing your own **N** and then **N+1**, plus a guestbook contract. Its tasks A.0–A.5, B.4 (b) and C.4 map onto the sections below.
- **"You will be using this platform a lot, so get used to it"** [10:35]. "We'll be doing a lot of exercises like this" [18:23].
- **"This is a very, very important idea"** [18:11]: a call doesn't go into a block and doesn't change the state. "Remember, in Ethereum we have only two
  operations: one is transaction, the other is call" [17:40].
- **Promised material**: Solidity "we will study throughout the course" [01:22], more types than `uint` [07:22], a **counter (+1)** version of the contract
  "later on" [15:23], and what the **VM** and **Osaka** are [21:38].
- **Part numbering is muddled** [18:31]: "next time I think there will be part four for this Ethereum… let's call this one part three". The slide's title page says
  **"Ethereum, Part 2: Remix DEMO"**, and Term Project I calls it **Lecture 11**. In the [gas video](week09%20-%20Ethereum%20-%20Gas,%20Wei,%20Fees%20(Part%202).md)
  he said the demo would come before Part 3.
- **Skipped slide content**: he doesn't read out the deploy gas (**117,683** transaction / **59,509** execution), the calldata bytes (`6057361d` + 42 padded),
  the two block hashes (p. 11), or demo row 7 (**store 7, then retrieve**: the old value is gone, which is Term Project I's A.4). They're filled in below from the slides.
- Things he says that are wrong, shaky or inconsistent:
  - ⚠️ **"The public is the view for your function"** and **"If you make it private… But here it is private"** [07:49–08:04]. Both functions are **`public`**
    (anyone may call them). **`view`** is a separate keyword: the function only reads. A `private` function can be called only from inside **this contract**.
  - ⚠️ **ABI "is a bunch of machine-understandable code"** [09:42]. The ABI is the **menu**: the list of functions and their input types, so a wallet knows how to
    call them. The **bytecode** is what the machine runs.
  - ⚠️ **"You speak through your contract and the contract account answers"** [05:29]. You speak through your **EOA** (slide p. 4).
  - ⚠️ **"When you deploy, you are creating the block two. And when you store, you are creating the third block, which is block two"** [19:05].
    Deploy = **block 1**, store = **block 2** (the third block, counting block 0). He had it right at [05:21].
  - ⚠️ **"You are using someone else's computer. That's why you pay the…"** [15:57], cut off, then "reading is always free" [16:16]. A call from your wallet
    **costs nothing**. The gas Remix prints is paid only when **another contract** calls `retrieve` inside a transaction [17:06].
  - On screen he stores a number that sounds like **85** [13:19], then explains with the slide's **42**. *(My note: any value from 1 to 255 is one non-zero byte,
    so the cost is the same 43,718 gas either way, as long as the slot was empty.)*
  - "Osaka, which is the newest Ethereum rules" [21:20]: the newest live on **mainnet** (since 3 Dec 2025, per the slide). The gas deck says Sepolia already runs a later rule.

## 1. The five steps [00:01]

"Enough reading, let's do some real demo." After the account book and the gas meter: write a tiny program and answer **where it goes and who answers it**.

| Step | What happens |
|---|---|
| 1 · Write | `Storage.sol`, a few lines of Solidity |
| 2 · Compile | words become bytes |
| 3 · Deploy | a new contract account is born |
| 4 · Store 42 | a **transaction**: signed, paid in gas, in a block |
| 5 · Retrieve | a **call**: free, no block |

## 2. Remix and Solidity [00:48]

- **Remix** = a free website for writing contracts: **editor, compiler, test wallets and a practice blockchain**, all inside your browser. Unlike Sepolia,
  everything lives in your browser.
- **Solidity** = the main language for Ethereum contracts. Easy if you know C or Java. Files end in `.sol`.
- Open **app.remix.live** (remix.ethereum.org forwards there) → editor → **files → contracts → `1_Storage.sol`** (already there in the default workspace).
- A **test wallet** with **100 ETH** and an address, and the **Remix VM**, a test chain. **"Toy money, toy chain, but the real rules."** The same code runs later on Sepolia or mainnet.

## 3. The big picture: who talks to whom [03:11]

- **You** act through an **EOA** (externally owned account: controlled by a private key). You click a button; **Remix builds the message** ("these days we don't do it manually").
- A **node** (the program that keeps the book and runs contracts) receives it and runs the contract's **297 bytes**. The **contract account** answers.
  The **blockchain** keeps the history.
- **Two kinds of message**:

| Message | What it is |
|---|---|
| **Transaction** | signed, **paid in gas**, written into a block. **Changes the state** |
| **Call** | a question to a node. **No signature, no fee, no block** |

- `store(42)` carries your **nonce** (the number of transactions you've sent). The contract's **storage** is its own saved data; the **world state** is one line per account.
- The chain: **block 0** (the start of the test chain) → **block 1** (deploy) → **block 2** (store).

"You speak through an EOA. The contract account answers. The node does the work. The blockchain remembers."

## 4. Two accounts on one screen [05:45]

| | EOA: Account 1 | Contract account: Storage |
|---|---|---|
| Address in Remix | `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4` | `0xd9145CCE52D386f254917e481eB44e9943F39138` |
| Controlled by | whoever holds its private key | nobody: only its own code |
| Code | none | yes, 297 bytes |
| Storage | none | the variable `number` |
| Starts a transaction? | **yes** | **no**, it only responds |
| Where Remix shows it | the **Account** box at the top | **Deployed Contracts** |

## 5. Step 1 · Write `Storage.sol` [06:33]

```solidity
// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Storage {
    uint256 number;

    function store(uint256 num) public {
        number = num;
    }

    function retrieve() public view returns (uint256) {
        return number;
    }
}
```

| Piece | Meaning |
|---|---|
| `contract Storage` | **like a class in Java**: code plus its own saved data. Deployed, it becomes a contract account |
| `function store(uint256 num)` | a **named piece of code** that can run; takes one input and saves it |
| `uint256 number` | a whole number, 0 or more, **256 bits**, kept in the contract's **storage** (stays on the chain) |
| `public` · `view` | `public`: anyone can call it. `view`: only reads, changes nothing |
| `pragma solidity` | which **compiler versions** may build the file: ≥ 0.8.2 and < 0.9.0 |

"Pause the video, try to run it by yourself."

## 6. Step 2 · Compile [08:47]

- **Compile** = translate from words people read into **bytes the machine runs**. Solidity's compiler is **solc** (the slide's demo: 0.8.34).
- **Bytecode**: Storage's is **297 bytes**. **The chain never sees your Solidity**; it stores and runs only the bytes.
- **ABI** (Application Binary Interface): the list of functions and their inputs, which Remix turns into buttons. `store(uint256)` writes (a transaction),
  `retrieve() → uint256` reads (a call).
- Success = a **green tick**. Break the code and the compiler shows the error.

"Compile once: bytes for the chain, a menu for the people."

## 7. Step 3 · Deploy: a new account is born [10:45]

- **Deploy = a transaction with no receiver.** Account 1 signs a transaction whose **data is the bytecode** and whose **to field is empty**.
- The node runs the **constructor** (code that **runs only once**, at birth, as in Java) and opens a **new line in the book**: the contract account.
  *(My note: `Storage.sol` writes no constructor, so the compiler's default one runs.)*
- **The address is computed, not random**: from the **sender's address and its nonce** (0 for a first transaction). On a fresh Remix VM, Account 1 is the
  same for everyone, so **everyone's first contract gets `0x…9138`** [12:11]: "Is it the same in the class? 138, yes."

```
status             1 Transaction mined and execution completed
block number       1
contract address   0xd9145CCE52D386f254917e481eB44e9943F39138
from               0x5B38Da6a701c568545dCfcB03FcB875f56beddC4
transaction cost   117683 gas      (slide)
execution cost     59509 gas       (slide)
```

**Transaction cost** = everything this transaction paid for. **Execution cost** = the part spent **running the code**.
*(Slide notes: most of the execution cost is storing the code, **200 gas per byte × 297 = 59,400**. The rest of 117,683 is the 21,000 base, 32,000 for
creating a contract, and the data bytes.)* "From now on, the address is the contract."

## 8. Step 4 · Store 42: a transaction [13:03]

Type a number next to the **orange `store` button** → **Transact**. Remix builds a transaction **from Account 1 to the contract**, signs it and sends it to
the node. The node runs `store`, writes the value into storage, and the transaction lands in **block 2**. "The blockchain is not only used, like in Bitcoin,
for doing transactions, but also **to store**."

**Where did 43,718 gas go?** [14:28]

```
  21,000   any transaction
+    204   the 36 bytes of data
+ 22,514   running store (the execution cost)
= 43,718   transaction cost ✓
```

*(Slide notes: the data is `6057361d` (4 bytes: which function, `store(uint256)`) + 42 = `0x2a` padded to 32 bytes. Calldata costs **16 gas per non-zero byte,
4 per zero byte**: 5 non-zero × 16 = 80, 31 zero × 4 = 124, **80 + 124 = 204** ✓. Most of the 22,514 is writing into an **empty** storage slot, which is why
Term Project I's first `store(N)` costs more than `store(N+1)`, which only overwrites.)*

## 9. Step 5 · Retrieve: a call [15:09]

Press the **blue `retrieve` (Call)** button. Remix asks a node "run `retrieve` and tell me the result"; the node reads storage and answers **42**.
**Nothing signed, nothing paid, no block, no state change.**

**Why does Remix still print a gas number** (2,409, slide)? It only tells you what it **would** cost. It's charged only when **another contract** calls `retrieve`
inside a transaction. Calls from you are free.

| | Transaction (`store`) | Call (`retrieve`) |
|---|---|---|
| Signed by your key | yes | no |
| Costs a fee | yes, 43,718 gas | no (gas only counted) |
| Goes into a block | yes, block 2 | no |
| Changes the state | yes: `number` = 42 | no: only reads |

"Reading is free and instant. Writing is paid and waits for a block."

## 10. Where is the blockchain? [18:41]

In the **Remix VM** the blockchain is **real but tiny, and lives in your browser**: **block 0** (start) → **block 1** (deploy) → **block 2** (`store`). `retrieve` adds no block.

**The state after block 2**:

| Account | State |
|---|---|
| EOA `0x5B38…ddC4` | balance about **99.999… ETH** (gas paid twice) · **nonce 2** (two transactions sent) |
| Contract `0xd914…9138` | code 297 bytes · storage `number = 42` |

**"Two transactions, two blocks. One question, no block."**

## 11. Toy chain vs Sepolia [20:07]

| | Remix VM | MetaMask → Sepolia (Homework 2) |
|---|---|---|
| Accounts | test accounts, **100 ETH each** | your own key; "here you have to earn them" (faucet) |
| Blocks | made at once, **one per transaction** | about every **12 s**, like mainnet |
| Who can see it | **only you** | **anyone**, on a block explorer |
| Where it runs | your browser: wallet, node and chain in one place | thousands of nodes worldwide |

**Same file, same buttons; only the Environment menu changes** (slide p. 12). That one switch is Term Project I's A.0.

## 12. Before you continue [21:02]

Open the file, deploy it and run it. In **Deploy & run transactions** choose the Remix VM with the **Osaka** rules ("the newest Ethereum rules").
"Get your hands dirty already… your project will be based on this."

---

**Next: Ethereum validators** (week 10): who writes and votes on the block.
