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

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 18 Collateral Backed Stablecoin"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployStablecoin.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
