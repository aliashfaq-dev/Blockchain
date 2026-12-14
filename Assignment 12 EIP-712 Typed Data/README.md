# Assignment 12: EIP-712 Typed Data

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Ek **payment message** define karo jis mein recipient aur amount hon. Usay **EIP-712** ke tareeqay se sign karo, jahan domain chain aur verifying contract ko identify kare. Phir contract mein **on-chain verify** karo.

## Concept aasan alfaaz mein

Assignment 11 mein hum ne plain text sign kiya tha. Masla ye hai ke plain text sign karte waqt user ko saaf nazar nahi aata ke wo kis cheez ki ijazat de raha hai.

**EIP-712** is ka hal hai: data ek saaf structure mein hota hai, jaise:

```text
Payment
  recipient: 0x...
  amount: 5000000000000000000
  nonce: 1
  deadline: 1893456000

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 12 EIP-712 Typed Data"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployPaymentVerifier.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
