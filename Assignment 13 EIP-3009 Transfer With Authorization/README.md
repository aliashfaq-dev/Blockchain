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

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 13 EIP-3009 Transfer With Authorization"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployAliDollar.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
