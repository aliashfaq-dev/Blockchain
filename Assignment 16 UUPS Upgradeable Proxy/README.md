# Assignment 16 — UUPS Upgradeable Proxy

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Counter ko UUPS proxy ke peeche deploy karo, value set karo, phir V2 par upgrade karo jo naya function add kare. Same proxy address par purani value aur naya function dono verify hon.

## Concept asaan alfaaz mein

Proxy ek permanent address hai jo har call implementation contract ko `delegatecall` se bhej deta hai. Storage proxy ki hoti hai, code implementation ka. Upgrade ka matlab hai proxy ko nayi implementation ki taraf ishara kar dena — address wahi, data wahi, sirf code naya. **UUPS** mein upgrade ka function implementation ke andar hota hai (proxy ke andar nahi), aur sirf owner upgrade kar sakta hai. Constructor proxy par nahi chalta, is liye `initialize()` istemal hota hai jo sirf ek dafa chal sakta hai.

## Files

- `src/Counter.sol` — `CounterV1` aur `CounterV2` (V2 mein naya `increment()` function)
- `src/ERC1967Proxy.sol` — chhota sa ERC-1967 proxy
- `test/Counter.t.sol` — 6 tests
- `script/DeployCounter.s.sol` — V1 + proxy deploy
- `script/UpgradeCounter.s.sol` — V2 deploy kar ke upgrade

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
cd "Assignment 16 UUPS Upgradeable Proxy"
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

**Expected result:** `6 tests passed, 0 failed` — agar ye aaye to samjho assignment bilkul sahi chal raha hai. ✅

Sirf ek test chalana ho to:

```bash
forge test --match-test testProxyStartsWithInitialValue -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

Deploy se pehle `.env.example` ko `.env` mein copy karke apni values bharo, phir `source .env` karo. Private key sirf testnet wali use karna aur kabhi GitHub par commit nahi karna:

```bash
cp .env.example .env
# .env mein apni values likho
source .env
```

```bash
forge script script/DeployCounter.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployCounter.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
