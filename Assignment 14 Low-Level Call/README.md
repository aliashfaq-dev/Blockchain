# Assignment 14 — Low-Level Call `call()`

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development
**Student:** Ali Ashfaq
**Tool:** Foundry (Forge, Cast), Sepolia testnet, MetaMask

## Task

Contract A contract B ko low-level `call()` se bulaye. Success flag check ho, returned data parha jaye, aur B ki storage update inspect ki jaye.

## Concept asaan alfaaz mein

Aam tareeqay se dusray contract ka function bulane par agar woh fail ho jaye to tumhari poori transaction bhi revert ho jati hai. `call()` is se alag hai: ye sirf ek **success flag** (true/false) aur **returned data** wapas deta hai, revert nahi karta. Is liye tum khud faisla kar sakte ho ke fail honay par kya karna hai. Lekin khayal rahe: khali address par `call()` success de deta hai lekin data koi nahi — is liye target check karna zaroori hai, test mein ye bhi dikhaya gaya hai.

## Files

- `src/CallerCallee.sol` — `Caller` (contract A) aur `Callee` (contract B)
- `test/CallerCallee.t.sol` — 5 tests
- `script/DeployCallerCallee.s.sol` — Sepolia deployment

## Local build aur tests

```bash
forge build
forge test -vv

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
cd "Assignment 14 Low-Level Call"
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
forge test --match-test testCallSucceedsAndReturnsData -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

```bash
forge script script/DeployCallerCallee.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployCallerCallee.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
