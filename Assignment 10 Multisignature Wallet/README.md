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


## Manual owner-by-owner test (3 separate wallets)

The Forge tests use simulated addresses. This section demonstrates the same 2-of-3 workflow with three independent accounts signing real transactions on a local Anvil chain.

### 1. Start Anvil

In Terminal 1:

```bash
anvil
```

Keep it running. Copy the first three account addresses and private keys printed by Anvil. These are disposable local test accounts only.

### 2. Set owners and deploy

In Terminal 2, from this assignment directory (Git Bash or WSL):

```bash
export OWNER_1=0x<first-anvil-address>
export OWNER_2=0x<second-anvil-address>
export OWNER_3=0x<third-anvil-address>
```

Deploy using any Anvil test key. The deployer does not have to be an owner:

```bash
forge script script/DeployMultiSigWallet.s.sol \
  --rpc-url http://127.0.0.1:8545 \
  --private-key <anvil-deployer-private-key> \
  --broadcast
```

Copy the deployed contract address from the output:

```bash
export WALLET=0x<deployed-wallet-address>
export RECIPIENT=0x<fourth-anvil-account-address>
```

Confirm that three owners and a threshold of 2 were configured:

```bash
cast call $WALLET "getOwners()(address[])" --rpc-url http://127.0.0.1:8545
cast call $WALLET "requiredApprovals()(uint256)" --rpc-url http://127.0.0.1:8545
```

### 3. Deposit ETH into the multisig

```bash
cast send $WALLET --value 1ether --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-1-private-key>
cast balance $WALLET --rpc-url http://127.0.0.1:8545
```

Expected wallet balance: 1 ETH.

### 4. Owner 1 submits a payment

Owner 1 proposes a 0.2 ETH payment. The first transaction ID on a fresh wallet is `0`. The submitter's approval is automatically counted:

```bash
cast send $WALLET "submitTransaction(address,uint256)" $RECIPIENT 200000000000000000 --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-1-private-key>
cast call $WALLET "getTransaction(uint256)(address,uint256,bool,uint256)" 0 --rpc-url http://127.0.0.1:8545
cast call $WALLET "isConfirmed(uint256,address)(bool)" 0 $OWNER_1 --rpc-url http://127.0.0.1:8545
```

Expected: `executed=false`, confirmation count `1`, and Owner 1 confirmed.

### 5. Prove one approval is insufficient

Try to execute with Owner 1's key before Owner 2 approves:

```bash
cast send $WALLET "executeTransaction(uint256)" 0 --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-1-private-key>
```

Expected: revert (`NotEnoughConfirmations`). Check that no ETH reached the recipient:

```bash
cast balance $RECIPIENT --rpc-url http://127.0.0.1:8545
```

### 6. Owner 2 confirms with Owner 2's own key

This must be signed by Owner 2, not Owner 1:

```bash
cast send $WALLET "confirmTransaction(uint256)" 0 --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-2-private-key>
cast call $WALLET "getTransaction(uint256)(address,uint256,bool,uint256)" 0 --rpc-url http://127.0.0.1:8545
cast call $WALLET "isConfirmed(uint256,address)(bool)" 0 $OWNER_2 --rpc-url http://127.0.0.1:8545
```

Expected: confirmation count `2`; Owner 2's confirmation is `true`.

### 7. Owner 3 executes with Owner 3's own key

This demonstrates that a third owner can execute after two other owners approved:

```bash
cast send $WALLET "executeTransaction(uint256)" 0 --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-3-private-key>
cast balance $RECIPIENT --rpc-url http://127.0.0.1:8545
cast call $WALLET "getTransaction(uint256)(address,uint256,bool,uint256)" 0 --rpc-url http://127.0.0.1:8545
```

Expected: recipient balance increases by 0.2 ETH and `executed=true`.

### 8. Prove duplicate execution is blocked

```bash
cast send $WALLET "executeTransaction(uint256)" 0 --rpc-url http://127.0.0.1:8545 --private-key <anvil-owner-1-private-key>
```

Expected: revert (`TxAlreadyExecuted`). Recipient balance must not increase again.

### 9. Prove a non-owner is blocked

Use the fourth Anvil account's private key (the outsider):

```bash
cast send $WALLET "submitTransaction(address,uint256)" $RECIPIENT 1 --rpc-url http://127.0.0.1:8545 --private-key <anvil-outsider-private-key>
```

Expected: revert (`NotOwner`). The same owner-only restriction applies to confirming and executing.

## Sepolia owner-by-owner demonstration (optional)

Use three distinct Sepolia addresses for `OWNER_1`, `OWNER_2`, and `OWNER_3`. Put those public addresses and `SEPOLIA_RPC_URL` in a local `.env` file; never commit it. Each owner must have Sepolia ETH to pay gas.

```env
SEPOLIA_RPC_URL=https://your-sepolia-rpc-url
OWNER_1=0xFirstOwnerAddress
OWNER_2=0xSecondOwnerAddress
OWNER_3=0xThirdOwnerAddress
```

Load it with `source .env`, deploy using the Sepolia deployment command above, and then repeat Steps 4–8 using `$SEPOLIA_RPC_URL` instead of the Anvil URL. For each transaction, use the matching owner's own signing wallet/key: Owner 1 submits, Owner 2 confirms, and Owner 3 executes. The deployer is not automatically an owner unless its address is included in the configured owner list.

**Never paste a seed phrase or private key into a website or commit it to GitHub.** MetaMask owners should approve/sign from their own connected account; the owner keys must never be shared.

## Manual verification checklist

- [ ] Three unique owners and threshold 2 are configured.
- [ ] Owner 1's proposal creates one confirmation.
- [ ] Execution with one confirmation reverts.
- [ ] Owner 2 independently confirms; count becomes 2.
- [ ] Owner 3 executes; recipient receives exactly 0.2 ETH.
- [ ] A second execution reverts; no duplicate payment occurs.
- [ ] A non-owner action reverts.
