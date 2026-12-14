# Assignment 7: Factory Contract

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Deploy a new ERC-20 token, NFT collection, and marketplace in one transaction through a factory contract, and record the addresses for each creator.

## Contracts

Is assignment mein chaar contract hain:

- `src/AliToken.sol` — ERC-20 token (ALI).
- `src/AliNFT.sol` — ERC-721 NFT collection (ALINFT).
- `src/NFTMarketplace.sol` — marketplace jahan 5 ALI mein NFT mint hota hai.
- `src/MarketplaceFactory.sol` — factory jo teenon contract ek saath deploy karti hai.

## Factory Kaise Kaam Karti Hai

- Creator `createMarketplace(initialSupply)` call karta hai.
- Factory pehle naya `AliToken` deploy karti hai. Token ki saari supply creator ko milti hai.
- Phir factory nayi `AliNFT` collection deploy karti hai.
- Phir factory naya `NFTMarketplace` deploy karti hai, jis ka owner creator hota hai.
- Teenon addresses creator ke naam par record ho jate hain, aur `MarketplaceCreated` event emit hota hai.
- Ye sab ek hi transaction mein hota hai.

Do tabdeeliyan khaas hain:

- Token ke constructor mein `recipient` hai, taake supply factory ke bajaye creator ko mile.
- Marketplace ke constructor mein `marketplaceOwner` hai, taake payment creator nikaal sakay, factory nahi.

## Record Parhna

- `getDeploymentCount(creator)` — batata hai creator ne kitni deployments banayi hain.
- `getDeployment(creator, index)` — us deployment ke token, NFT aur marketplace addresses deta hai.
- `totalDeployments` — factory se bani kul deployments.

Har creator ki deployments alag record hoti hain. Ek creator dusray creator ki deployment se alag token aur marketplace rakhta hai.

## Project Structure

```text
Assignment 7/
├── foundry.toml
├── src/
│   ├── AliToken.sol
│   ├── AliNFT.sol
│   ├── NFTMarketplace.sol
│   └── MarketplaceFactory.sol
├── test/
│   └── MarketplaceFactory.t.sol
└── script/
    └── DeployMarketplaceFactory.s.sol
```

Deployment script pehle factory deploy karti hai, phir factory se ek marketplace banwati hai.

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

- `testCreateMarketplaceDeploysAllThree` — ek call mein token, NFT aur marketplace deploy hotay hain; supply aur ownership creator ko milti hai.
- `testDeploymentRecordedPerCreator` — teenon addresses creator ke naam par record hotay hain.
- `testDifferentCreatorsGetSeparateDeployments` — dusray creator ko alag token aur alag deployment milti hai.
- `testFactoryMarketplaceWorksEndToEnd` — factory walay marketplace se 5 ALI approve kar ke NFT khareeda gaya; payment aur `ownerOf` check hue.
- `testGetDeploymentOutOfRangeReverts` — na-maujood deployment parhna revert hota hai.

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
cd "Assignment 7 Factory Contract"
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
forge test --match-test testCreateMarketplaceDeploysAllThree -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployMarketplaceFactory.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployMarketplaceFactory.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
