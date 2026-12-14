# Assignment 18 — Collateral-Backed Stablecoin

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Patrick Collins style project: collateral deposit karo, price feed se uski value nikalo, aur dollar-targeting stablecoin mint karo. Dikhao ke price girne se borrower ka health factor kaise badalta hai aur liquidation kab mumkin hoti hai.

## Concept asaan alfaaz mein

Stablecoin woh token hai jiski qeemat $1 ke aas paas rakhi jati hai. Is design mein tum pehle collateral (masalan WETH) lock karte ho, phir uski dollar value ke against stablecoin (aUSD) mint karte ho — ye ek qarz (debt) hai. Rule ye hai ke debt, collateral value ke **50%** se zyada nahi ho sakta, matlab hamesha 200% over-collateralized rehna parta hai. **Health factor** batata hai ke position kitni mehfooz hai: 2 matlab bohat mehfooz, 1 matlab bilkul kinare par, aur 1 se neeche gaya to koi bhi **liquidate** kar sakta hai — woh tumhara debt ada kar ke badle mein collateral + 10% bonus le jata hai. Collateral ki qeemat **price feed** se aati hai; yahan mock feed hai jiski price hum khud set kar sakte hain taake price girne ka asar test ho sake.

Note: ye simplified, self-contained version hai — asal Patrick Collins project mein asal WETH/WBTC, asal Chainlink price feeds aur OpenZeppelin istemal hote hain. Yahan mock collateral aur mock feed hain taake sab kuch local chal sake; logic (health factor, liquidation) wohi hai.

## Files

- `src/Stablecoin.sol` — `MockCollateral` (faucet wala mWETH), `MockPriceFeed` (settable price, 8 decimals), `AliUSD` (aUSD stablecoin), `StablecoinEngine` (deposit, mint, redeem, liquidate, health factor)
- `test/Stablecoin.t.sol` — 6 tests
- `script/DeployStablecoin.s.sol` — Sepolia deployment (price $2000 se shuru)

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
cd "Assignment 18 Collateral Backed Stablecoin"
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
forge test --match-test testDepositAndMint -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployStablecoin.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployStablecoin.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
