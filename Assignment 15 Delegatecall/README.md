# Assignment 15 — Delegatecall

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Contract A contract B ka code matching storage layouts ke saath `delegatecall` se chalaye. Dono contracts ki stored values compare hon, aur record ho ke delegated code ko `msg.sender` kaun nazar aata hai.

## Concept asaan alfaaz mein

`call()` mein B ka code B ki storage par chalta hai. `delegatecall` mein B ka **code** chalta hai lekin **storage A ki** istemal hoti hai, aur `msg.sender` bhi asal bulane wala rehta hai, A nahi. Yehi proxy contracts ki buniyad hai. Khatra ye hai ke agar dono ka storage layout match na kare to ghalat slot par data likha jayega — is liye yahan dono mein slot 0 par `value` aur slot 1 par `lastSender` rakha gaya hai.

## Files

- `src/DelegatecallDemo.sol` — `Logic` (contract B) aur `ProxyA` (contract A)
- `test/DelegatecallDemo.t.sol` — 5 tests
- `script/DeployDelegatecallDemo.s.sol` — Sepolia deployment

## Local build aur tests

```bash
forge build
forge test -vv

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 15 Delegatecall"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployDelegatecallDemo.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
