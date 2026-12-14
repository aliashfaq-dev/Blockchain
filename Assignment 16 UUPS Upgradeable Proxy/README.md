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

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 16 UUPS Upgradeable Proxy"
forge build
forge test -vv
```

Deploy se pehle `.env.example` ko `.env` mein copy karke apni values bharo (private key sirf testnet wali, kabhi GitHub par commit nahi karni):

```bash
cp .env.example .env
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployCounter.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
