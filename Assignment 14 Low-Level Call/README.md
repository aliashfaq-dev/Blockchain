# Assignment 14 — Low-Level Call `call()`

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Contract A contract B ko low-level `call()` se bulaye. Success flag check ho, returned data parha jaye, aur B ki storage update inspect ki jaye.

## Concept asaan alfaaz mein

Aam tareeqay se dusray contract ka function bulane par agar woh fail ho jaye to tumhari poori transaction bhi revert ho jati hai. `call()` is se alag hai: ye sirf ek **success flag** (true/false) aur **returned data** wapas deta hai, revert nahi karta. Is liye tum khud faisla kar sakte ho ke fail honay par kya karna hai. Lekin khayal rahe: khali address par `call()` success de deta hai lekin data koi nahi — is liye target check karna zaroori hai, test mein ye bhi dikhaya gaya hai.

## Files

- `src/CallerCallee.sol` — `Caller` (contract A) aur `Callee` (contract B)
- `test/CallerCallee.t.sol` — 5 tests
- `script/DeployCallerCallee.s.sol` — Sepolia deployment

## Local build aur tests

```bash
forge build
forge test -vv

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 14 Low-Level Call"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployCallerCallee.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
