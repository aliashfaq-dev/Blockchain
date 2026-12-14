# Assignment 10: Multisignature Wallet

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Ek multisignature wallet banao jis ke **3 owners** hon aur kisi bhi payment ke liye **2 alag owners ki approvals** lazmi hon. Dikhao ke ek approval kaafi nahi hoti, aur jo payment execute ho jaye wo dobara execute nahi hoti.

## Concept aasan alfaaz mein

Aam wallet mein ek private key hoti hai — jis ke paas key hai, wo paisay nikaal sakta hai. Multisig wallet mein paisay contract ke paas hote hain aur payment tabhi nikalti hai jab tay shuda tadaad mein owners approve karein. Yahan 3 owners mein se 2 ki approval chahiye, isay **2-of-3 multisig** kehte hain.

Flow ye hai:

1. Ek owner `submitTransaction` se payment propose karta hai. Us ki apni approval gin li jati hai, yani abhi sirf **1 approval** hai.
2. Agar is waqt `executeTransaction` chalaya jaye to transaction **revert** ho jati hai, kyunkay 2 approvals chahiyein.
3. Dusra owner `confirmTransaction` se apni approval deta hai. Ek hi owner do dafa approval nahi de sakta, is liye approvals hamesha **alag alag** owners ki hoti hain.
4. Ab koi bhi owner `executeTransaction` chala sakta hai aur payment recipient ko chali jati hai.
5. Wahi payment dobara execute karne ki koshish revert ho jati hai — payment **sirf ek dafa** jati hai.

## Files

```text
Assignment 10 Multisignature Wallet/
├── foundry.toml
├── src/
│   └── MultiSigWallet.sol
├── test/
│   └── MultiSigWallet.t.sol
├── script/
│   └── DeployMultiSigWallet.s.sol
├── .env.example
└── README.md

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 10 Multisignature Wallet"
forge build
forge test -vv
```

Deploy script ko 3 owner addresses chahiyein, pehle ye set karo:

```bash
export OWNER_1=0x... OWNER_2=0x... OWNER_3=0x...
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployMultiSigWallet.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
