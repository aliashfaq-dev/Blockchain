# Assignment 13 — EIP-3009 Transfer With Authorization

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Token holder ek transfer par sign kare jismein recipient, amount, validity window (`validAfter`/`validBefore`) aur unique nonce ho. Dusra wallet (relayer) woh authorization submit kar ke gas de, aur confirm ho ke authorization sirf ek dafa chalti hai.

## Concept asaan alfaaz mein

Aam transfer mein holder khud transaction bhejta hai aur gas deta hai. EIP-3009 mein holder sirf **sign** karta hai — ye muft hai, koi gas nahi. Phir koi bhi dusra wallet woh signature contract ko de kar transfer karwa sakta hai, gas relayer ki lagti hai, lekin paisay holder ke account se jate hain. Nonce ki wajah se wahi signature dobara nahi chal sakti, aur validity window ke baad signature expire ho jati hai. USDC yehi standard istemal karta hai.

## Files

- `src/AliDollar.sol` — AUSD token (6 decimals) EIP-3009 `transferWithAuthorization` ke saath
- `test/AliDollar.t.sol` — 5 tests
- `script/DeployAliDollar.s.sol` — Sepolia deployment

## Local build aur tests

```bash
forge build
forge test -vv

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
cd "Assignment 13 EIP-3009 Transfer With Authorization"
```

### Step 2 — Dependency

Is assignment ki koi bahir ki dependency nahi hai, seedha Step 3 par jao.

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
forge test --match-test testRelayerSubmitsAndHolderPays -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployAliDollar.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployAliDollar.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
