# Assignment 11: EIP-191 Signed Data

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Ek plain-text message sign karo, contract mein signature se **signer ka address recover** kar ke verify karo. Phir message mein **ek lafz badal** kar dikhao ke signature ab match nahi karti.

## Concept aasan alfaaz mein

Jab tum MetaMask mein koi message sign karte ho, tumhari private key se ek **signature** banti hai. Koi bhi shakhs us signature aur message se ye maloom kar sakta hai ke sign kis address ne kiya tha — isay **recover** karna kehte hain. Private key kabhi bahir nahi aati.

**EIP-191** ek usool hai: sign karne se pehle message ke aagay ek khaas prefix `\x19Ethereum Signed Message:\n` lagaya jata hai. Is se ye pakka ho jata hai ke ye signature sirf message ke liye hai, kisi transaction ko approve karne ke liye istemal nahi ho sakti.

Sab se ahem baat: signature message ke **har lafz** se bandhi hoti hai. Ek lafz bhi badal jaye to recovered address bilkul alag aata hai, aur verification fail ho jati hai. Yehi is assignment ka saboot hai.

Contract ke functions:

- `getMessageHash(message)` — message ka simple hash
- `getEthSignedMessageHash(message)` — EIP-191 prefix ke saath hash, yehi sign hota hai
- `recoverSigner(message, signature)` — signature se signer ka address nikaalta hai
- `verify(message, signature, expectedSigner)` — true tabhi jab recovered address expected signer ke barabar ho

## Files

```text
Assignment 11 EIP-191 Signed Data/
├── foundry.toml
├── src/
│   └── MessageVerifier.sol
├── test/
│   └── MessageVerifier.t.sol
├── script/
│   └── DeployMessageVerifier.s.sol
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
cd "Assignment 11 EIP-191 Signed Data"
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

**Expected result:** `5 tests passed, 0 failed` — agar ye aaye to samjho assignment bilkul sahi chal raha hai. ✅

Sirf ek test chalana ho to:

```bash
forge test --match-test testRecoverSignerFromSignature -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployMessageVerifier.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployMessageVerifier.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
