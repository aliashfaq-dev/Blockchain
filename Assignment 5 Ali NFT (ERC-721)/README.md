# Assignment 5: ERC-721 NFT

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Mint two NFTs with distinct token IDs. Transfer one to another wallet and use `ownerOf` to show who owns each token afterward.

## Contract: AliNFT

`src/AliNFT.sol` ek ERC-721 NFT contract hai:

- **Name:** Ali NFT
- **Symbol:** ALINFT

ERC-20 se farq: ERC-20 mein har token ek jaisa hota hai, jaise rupay ka note. NFT mein har token unique hota hai, jaise ghar ki registry — har ek ki apni token ID aur apna malik hota hai.

## Ahem Functions

- `mint(to, uri)` — naya NFT banata hai. Har mint par agli token ID milti hai: 1, 2, 3... URI har NFT ki alag pehchan rakhta hai.
- `ownerOf(tokenId)` — batata hai is token ka malik kaun hai. Agar token maujood na ho to revert hota hai.
- `balanceOf(address)` — batata hai wallet mein kul kitnay NFT hain.
- `tokenURI(tokenId)` — token ki URI wapas deta hai.
- `approve(approved, tokenId)` — malik kisi address ko is token ko transfer karne ki ijazat deta hai.
- `getApproved(tokenId)` — batata hai kisay ijazat mili hui hai.
- `transferFrom(from, to, tokenId)` — NFT ek wallet se dusray wallet mein bhejta hai. Sirf malik ya approved address ye kar sakta hai. Transfer ke baad approval khatam ho jati hai.

Har mint aur transfer par `Transfer` event emit hota hai. Mint mein `from` zero address hota hai, kyunkay token pehle maujood nahi tha.

## Task ki Misaal

1. Alice ko token ID 1 mint hota hai, URI `ipfs://ali-nft-1`.
2. Alice ko token ID 2 mint hota hai, URI `ipfs://ali-nft-2`.
3. Alice token ID 1 Bob ko transfer karti hai.
4. Ab `ownerOf(1)` Bob hai, aur `ownerOf(2)` Alice hai.
5. `balanceOf(Alice)` 1 hai, aur `balanceOf(Bob)` bhi 1 hai.

## Project Structure

```text
Assignment 5/
├── foundry.toml
├── src/
│   └── AliNFT.sol
├── test/
│   └── AliNFT.t.sol
└── script/
    └── DeployAliNFT.s.sol
```

## Commands

Contract compile karne ke liye:

```bash
forge build
```

Tests chalanay ke liye:

```bash
forge test -vv
```

## Test Result

5 tests likhe gaye aur saaray passed hain:

- `testMintTwoNftsWithDistinctIds` — do NFT alag token IDs (1 aur 2) ke saath mint hotay hain, dono ka malik Alice hai.
- `testTransferOneNftAndCheckOwners` — ek NFT Bob ko transfer hota hai, `ownerOf` se dono ke malik confirm hotay hain.
- `testNonOwnerCannotTransfer` — ghair-malik NFT transfer nahi kar sakta.
- `testApproveAndTransfer` — approve ke baad approved address transfer kar sakta hai, aur approval khatam ho jati hai.
- `testOwnerOfNonExistentTokenReverts` — na-maujood token ka `ownerOf` revert hota hai.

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
cd "Assignment 5 Ali NFT (ERC-721)"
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
forge test --match-test testMintTwoNftsWithDistinctIds -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployAliNFT.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployAliNFT.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
