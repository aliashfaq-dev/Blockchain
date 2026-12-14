# Assignment 3: Fund Me Contract

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Build a Fund Me contract that accepts ETH contributions, records how much each address contributed, and lets only the owner withdraw the funds.

## Contract: FundMe

`src/FundMe.sol` ek donation box ki tarah hai: koi bhi ETH daal sakta hai, lekin paisay sirf owner nikaal sakta hai.

- `owner` — contract deploy karne wala address. Constructor mein `owner = msg.sender` se set hota hai.
- `contributions` — mapping jo har address ki di hui raqam record karti hai.
- `contributors` — un addresses ki list jinhon ne fund kiya.
- `fund()` — `payable` function hai. ETH receive karta hai, `msg.value` ko sender ke record mein jama karta hai, aur `Funded` event emit karta hai. Agar ETH 0 ho to transaction revert ho jati hai.
- `withdraw()` — sirf owner call kar sakta hai (`onlyOwner` modifier). Saara balance owner ko bhejta hai, sab contributions 0 kar deta hai, aur `Withdrawn` event emit karta hai.
- `getContribution(address)` — kisi address ki contribution parhta hai. Ye state parhna hai, is par gas nahi lagti.
- `getBalance()` — contract ka balance parhta hai.
- `receive()` — agar koi seedha contract ko ETH bheje, to wo bhi `fund()` ki tarah record ho jata hai.

## Ahem Concepts

- **payable:** jo function ETH receive kar sakta hai, usay `payable` likhna parta hai.
- **msg.value:** transaction ke saath bheji gayi ETH ki raqam.
- **msg.sender:** function call karne walay ka address.
- **mapping:** register jaisa data structure, jahan har address ke saamnay us ki raqam likhi hoti hai.
- **modifier:** function se pehle lagne wali shart. `onlyOwner` check karta hai ke call karne wala owner hai ya nahi.
- **require:** agar shart poori na ho to transaction revert ho jati hai.
- **call:** ETH bhejne ka tareeqa. `withdraw` mein owner ko balance `call` se bheja jata hai, aur success check kiya jata hai.

## Project Structure

```text
Assignment 3/
├── foundry.toml
├── src/
│   └── FundMe.sol
├── test/
│   └── FundMe.t.sol
└── script/
    └── DeployFundMe.s.sol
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

5 tests likhe gaye aur saaray passed hain:

- `testOwnerIsDeployer` — owner wahi hai jis ne contract deploy kiya.
- `testFundRecordsContribution` — fund karne par contribution aur balance record hota hai.
- `testFundWithZeroEthReverts` — 0 ETH bhejne par transaction revert hoti hai.
- `testOnlyOwnerCanWithdraw` — ghair-owner withdraw nahi kar sakta.
- `testOwnerCanWithdraw` — owner withdraw karta hai, contract khaali ho jata hai aur records reset ho jate hain.

```text
5 passed; 0 failed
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
cd "Assignment 3 FundMe"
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

**Expected result:** `5 tests passed, 0 failed` — agar ye aaye to samjho assignment bilkul sahi chal raha hai. ✅

Sirf ek test chalana ho to:

```bash
forge test --match-test testOwnerIsDeployer -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployFundMe.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployFundMe.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
