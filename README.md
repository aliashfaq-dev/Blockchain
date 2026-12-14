# Blockchain Assignments

**Made by Ali Ashfaq**

Blockchain and Smart Contract Development assignments by **Ali Ashfaq**, built with Solidity and Foundry.

## Assignments

1. [Assignment 1 Blockchain fundamentals](<Assignment 1 Blockchain fundamentals/README.md>)
2. [Assignment 2 SimpleStorage](<Assignment 2 SimpleStorage/README.md>)
3. [Assignment 3 FundMe](<Assignment 3 FundMe/README.md>)
4. [Assignment 4 Ali Token (ERC-20)](<Assignment 4 Ali Token (ERC-20)/README.md>)
5. [Assignment 5 Ali NFT (ERC-721)](<Assignment 5 Ali NFT (ERC-721)/README.md>)
6. [Assignment 6 NFT Marketplace](<Assignment 6 NFT Marketplace/README.md>)
7. [Assignment 7 Factory Contract](<Assignment 7 Factory Contract/README.md>)
8. [Assignment 8 Foundry development, testing, and deployment](<Assignment 8 Foundry development, testing, and deployment/README.md>)
9. [Assignment 9 Decentralized Lottery](<Assignment 9 Decentralized Lottery/README.md>)
10. [Assignment 10 Multisignature Wallet](<Assignment 10 Multisignature Wallet/README.md>)
11. [Assignment 11 EIP-191 Signed Data](<Assignment 11 EIP-191 Signed Data/README.md>)
12. [Assignment 12 EIP-712 Typed Data](<Assignment 12 EIP-712 Typed Data/README.md>)
13. [Assignment 13 EIP-3009 Transfer With Authorization](<Assignment 13 EIP-3009 Transfer With Authorization/README.md>)
14. [Assignment 14 Low-Level Call](<Assignment 14 Low-Level Call/README.md>)
15. [Assignment 15 Delegatecall](<Assignment 15 Delegatecall/README.md>)
16. [Assignment 16 UUPS Upgradeable Proxy](<Assignment 16 UUPS Upgradeable Proxy/README.md>)
17. [Assignment 17 Wrapped Ethereum WETH](<Assignment 17 Wrapped Ethereum WETH/README.md>)
18. [Assignment 18 Collateral Backed Stablecoin](<Assignment 18 Collateral Backed Stablecoin/README.md>)
19. [Assignment 19 Custom Stablecoin UUPS Fee](<Assignment 19 Custom Stablecoin UUPS Fee/README.md>)
20. [Assignment 20 Chainlink CCIP Bridge](<Assignment 20 Chainlink CCIP Bridge/README.md>)
21. [Assignment 21 Custom Cross Chain Bridge](<Assignment 21 Custom Cross Chain Bridge/README.md>)

## How to Run / Test Karne Ka Tareeqa

**Made by Ali Ashfaq**

Koi bhi ye repo clone karke saare assignments khud test kar sakta hai ke code asal mein chal raha hai ya nahi.

### Step 0 — Foundry install karo (sirf pehli dafa)

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
forge --version
```

### Step 1 — Repo clone karo

```bash
git clone https://github.com/aliashfaq-dev/Blockchain.git
cd Blockchain
```

### Step 2 — Saare assignments ek saath test karo

```bash
bash test-all.sh
```

Ye script har assignment mein ja kar (jahan zaroorat ho wahan `forge-std` dependency install karke) `forge test` chalati hai aur akhir mein summary deti hai. **Expected result:** 20 code assignments pass, kul **104 tests passed, 0 failed** (Assignment 1 theory hai, woh skip ho jayega). ✅

### Step 3 — Sirf ek assignment test karo

Har assignment apne folder mein ek alag Foundry project hai:

```bash
cd "Assignment 4 Ali Token (ERC-20)"
forge install --no-git foundry-rs/forge-std   # sirf Assignment 2-8 ke liye, pehli dafa
forge build
forge test -vv
```

Har assignment ke apne `README.md` mein usay chalane, test karne aur deploy karne ki mukammal step-by-step instructions di gayi hain.

**Made by Ali Ashfaq**
