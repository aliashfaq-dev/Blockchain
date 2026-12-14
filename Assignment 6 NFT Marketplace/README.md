# Assignment 6: NFT Marketplace

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Build a minting marketplace. A user approves five ERC-20 tokens, pays the marketplace, and receives a newly minted NFT. Check the payment and the new token owner.

## Contracts

Is assignment mein teen contract hain:

- `src/AliToken.sol` — ERC-20 token (ALI), payment ke liye. Assignment 4 wala token.
- `src/AliNFT.sol` — ERC-721 NFT (ALINFT), jo khareedne par mint hota hai. Assignment 5 wala NFT.
- `src/NFTMarketplace.sol` — marketplace jo payment le kar NFT mint karta hai.

## Marketplace Kaise Kaam Karta Hai

- NFT ki price **5 ALI** hai.
- Buyer pehle token contract mein `approve(marketplace, 5 ALI)` karta hai. Is se marketplace ko 5 token kharch karne ki ijazat milti hai.
- Phir buyer `buyNFT(uri)` call karta hai.
- Marketplace `transferFrom` se buyer ke 5 ALI apnay paas le leta hai.
- Payment miltay hi marketplace naya NFT mint kar ke buyer ko de deta hai.
- `NFTPurchased` event emit hota hai, jis mein buyer, token ID aur price hoti hai.
- Payment marketplace contract mein jama hoti hai. Owner `withdrawPayments()` se saari payment nikaal sakta hai.

Approve zaroori hai: agar buyer ne approve na kiya ho, ya 5 se kam approve kiya ho, to `buyNFT` revert ho jayega aur NFT mint nahi hoga. Ye is liye hai ke koi contract tumhare token tumhari ijazat ke baghair nahi le sakta.

## Task ki Misaal

1. Buyer ke paas 100 ALI hain.
2. Buyer marketplace ko 5 ALI approve karta hai.
3. Buyer `buyNFT("ipfs://marketplace-nft-1")` call karta hai.
4. Buyer ka balance 95 ALI reh jata hai, marketplace ke paas 5 ALI aa jate hain, aur allowance 0 ho jati hai.
5. Naya NFT mint hota hai aur `ownerOf(tokenId)` buyer ko dikhata hai.

## Project Structure

```text
Assignment 6/
├── foundry.toml
├── src/
│   ├── AliToken.sol
│   ├── AliNFT.sol
│   └── NFTMarketplace.sol
├── test/
│   └── NFTMarketplace.t.sol
└── script/
    └── DeployNFTMarketplace.s.sol
```

Deployment ka order: pehle token, phir NFT, phir marketplace — kyunkay marketplace ko dono ke address chahiye hote hain.

## Commands

Contracts compile karne ke liye:

```bash
forge build
```

Tests chalanay ke liye:

```bash
forge test -vv
```

## Test Result

5 tests likhe gaye aur saaray passed hain:

- `testPriceIsFiveTokens` — NFT ki price 5 ALI hai.
- `testApproveFiveTokensAndBuyNft` — 5 ALI approve kar ke NFT khareeda gaya; buyer ka balance 5 kam, marketplace ke paas 5 ALI, allowance 0, aur `ownerOf` buyer hai.
- `testBuyWithoutApproveReverts` — approve ke baghair khareed fail hoti hai.
- `testBuyWithLessApproveReverts` — 5 se kam approve par khareed fail hoti hai.
- `testOwnerCanWithdrawPayments` — owner marketplace se payment nikaal sakta hai.

```text
5 passed; 0 failed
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
cd "Assignment 6 NFT Marketplace"
```

### Step 2 — Dependency install karo (sirf pehli dafa)

Is assignment ke tests `forge-std` library use karte hain, jo repo mein shamil nahi hai. Ek dafa ye command chalao:

```bash
forge install --no-git foundry-rs/forge-std
```

### Step 3 — Build karo

```bash
forge build
```

Sab theek ho to `Compiler run successful` aayega.

### Step 4 — Tests chalao

```bash
forge test -vv
```

**Expected result:** `5 tests passed, 0 failed` — agar ye aaye to samjho assignment bilkul sahi chal raha hai. ✅

Sirf ek test chalana ho to:

```bash
forge test --match-test testPriceIsFiveTokens -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployNFTMarketplace.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployNFTMarketplace.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
