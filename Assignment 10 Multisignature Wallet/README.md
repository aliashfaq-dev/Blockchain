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
cd "Assignment 10 Multisignature Wallet"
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
forge test --match-test testThreeOwnersAndTwoApprovalsRequired -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

Deploy script ko 3 owner addresses chahiyein, pehle ye set karo:

```bash
export OWNER_1=0x... OWNER_2=0x... OWNER_3=0x...
```

```bash
forge script script/DeployMultiSigWallet.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployMultiSigWallet.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
