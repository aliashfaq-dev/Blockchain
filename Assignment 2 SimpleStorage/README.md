# Assignment 2: Solidity Programming

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Write a contract that stores a value, lets a user update it, and emits an event when it changes. Use it to explain the difference between reading state and sending a transaction.

## Contract: SimpleStorage

`src/SimpleStorage.sol` mein ek contract hai jo ek number store karta hai:

- `myNumber` — stored value. Ye `public` hai, is liye isay bahir se parha ja sakta hai.
- `setNumber(uint256 _number)` — number ko nayi value se update karta hai.
- `getNumber()` — stored number wapas deta hai. Ye `view` function hai.
- `NumberUpdated` event — jab number change hota hai, ye event emit hota hai. Is mein user ka address, purana number aur naya number hota hai.

## Reading State vs Sending a Transaction

### Reading state (state parhna)

`getNumber()` aur `myNumber` ko parhna state parhna hai.

- Blockchain par koi cheez change nahi hoti.
- Koi transaction nahi banti.
- Gas nahi lagti, kyunkay node sirf apnay paas maujood data se jawab de deta hai.
- Jawab foran mil jata hai, block confirm honay ka intezaar nahi karna parta.

Misaal: notebook mein likha number sirf dekhna. Dekhne se notebook mein kuch change nahi hota.

### Sending a transaction (transaction bhejna)

`setNumber(7)` call karna transaction bhejna hai, kyunkay is se stored number change hota hai.

- Blockchain ki state change hoti hai, is liye transaction ko block mein shamil hona parta hai.
- Transaction par wallet se signature lagta hai.
- Gas lagti hai, kyunkay network ko ye change record karna parta hai.
- Event emit hota hai, jo blockchain ke log mein record ho jata hai.
- Transaction confirm honay mein waqt lagta hai.

Misaal: notebook mein purana number mita kar naya number likhna. Ab notebook change ho gayi hai, aur sab ko ye change record karna parega.

### Farq ek nazar mein

| Cheez | State parhna (`getNumber`) | Transaction bhejna (`setNumber`) |
|---|---|---|
| State change hoti hai? | Nahi | Haan |
| Gas lagti hai? | Nahi | Haan |
| Signature chahiye? | Nahi | Haan |
| Block mein shamil hona parta hai? | Nahi | Haan |
| Event emit hota hai? | Nahi | Haan, `NumberUpdated` |

## Project Structure

```text
Assignment 2/
├── foundry.toml
├── src/
│   └── SimpleStorage.sol
├── test/
│   └── SimpleStorage.t.sol
└── script/
    └── DeploySimpleStorage.s.sol
```

## Commands

Contract compile karne ke liye:

```bash
forge build
```

Tests chalanay ke liye:

```bash
forge test -vv
```

## Test Result

3 tests likhe gaye aur teeno passed hain:

- `testInitialNumberIsZero` — shuru mein number 0 hota hai.
- `testSetAndGetNumber` — number set kar ke wapas parha ja sakta hai.
- `testSetNumberEmitsEvent` — number change honay par `NumberUpdated` event emit hota hai.

```text
3 passed; 0 failed
```

## How to Run / Test Karne Ka Tareeqa

**Made by Ali Ashfaq**

Koi bhi is assignment ko clone karke khud test kar sakta hai ke code asal mein chal raha hai ya nahi. Neeche saare steps diye hain.

### Step 0 — Foundry install karo (sirf pehli dafa)

Agar computer par Foundry nahi hai to pehle install karo (macOS/Linux; Windows par Git Bash ya WSL use karo):

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
forge --version
```

`forge --version` par version nazar aaye to Foundry tayyar hai.

### Step 1 — Repo clone karo

```bash
git clone https://github.com/aliashfaq-dev/Blockchain.git
cd Blockchain
cd "Assignment 2 SimpleStorage"
```

### Step 2 — Dependency install karo (sirf pehli dafa)

Is assignment ke tests `forge-std` library use karte hain, jo repo mein shamil nahi hai. Ek dafa ye command chalao:

```bash
forge install --no-git foundry-rs/forge-std
```

### Step 3 — Build karo

```bash
forge build
```

Sab theek ho to `Compiler run successful` aayega.

### Step 4 — Tests chalao

```bash
forge test -vv
```

**Expected result:** `3 tests passed, 0 failed` — agar ye aaye to samjho assignment bilkul sahi chal raha hai. ✅

Sirf ek test chalana ho to:

```bash
forge test --match-test testInitialNumberIsZero -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeploySimpleStorage.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeploySimpleStorage.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
