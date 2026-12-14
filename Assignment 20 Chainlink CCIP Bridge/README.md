# Assignment 20 — Chainlink CCIP Token Bridge

**Made by Ali Ashfaq**

**Student:** Ali Ashfaq

## Task

Chainlink ke Cross-Chain Interoperability Protocol (CCIP) se test tokens do chains ke darmiyan bhejo. Ek transfer ko source transaction se CCIP message ID tak, aur wahan se recipient ke destination balance tak trace karo.

## Concept asaan alfaaz mein

Do alag blockchains ek dusray ko seedha nahi dekh sakti, is liye tokens asal mein "travel" nahi karte. Bridge ka tareeqa ye hai: **source chain** par tokens burn (ya lock) ho jate hain, ek **message** dusri chain ko bheja jata hai ke "is recipient ko itne tokens de do", aur **destination chain** par utne hi tokens mint (ya release) ho jate hain. CCIP mein ye message pahunchanay ka kaam Chainlink ka network karta hai: tum source chain ke **CCIP Router** ko message dete ho, router tumhein ek **message ID** deta hai, aur destination chain par router tumharay receiver contract ka `ccipReceive` function call kar deta hai. Fees aam tor par LINK mein di jati hain.

Is project mein asal Chainlink dependency nahi hai — ek **mock CCIP router** hai jo wohi flow local simulate karta hai: `sendMessage` message ID deta hai, `deliver` destination bridge ka `ccipReceive` call karta hai. Dono "chains" (source token+bridge, destination token+bridge) local alag alag contracts hain. Asal testnet route neeche alag se samjhaya gaya hai.

## Files

- `src/CCIPBridge.sol` — `BridgeToken` (ABT), `MockCCIPRouter` (message ID + delivery), `SourceBridge` (burn + message bhejo), `DestinationBridge` (`ccipReceive` par mint)
- `test/CCIPBridge.t.sol` — 6 tests
- `script/DeployCCIPBridge.s.sol` — demo deployment (mock router + dono sides ek chain par)

## Local build aur tests

1. Is assignment ka folder khud VS Code mein kholo.
2. Ubuntu (WSL) terminal mein is folder mein jao.
3. Ye chalao:

```bash
forge build
forge test -vv
```

Result: **6 tests passed, 0 failed** — send par source tokens burn (100 → 75) aur destination par abhi kuch nahi, message ID record hota hai (chain selector, recipient, amount sahi), deliver par destination par 25 ABT mint, poora trace source balance → message ID → destination balance, ek message dobara deliver nahi ho sakta, aur router ke ilawa koi `ccipReceive` call kar ke nakli mint nahi kar sakta.

## Sepolia par deploy (mock demo)

1. `.env.example` ki copy `.env` banao aur apni values daalo: RPC URL, apna public Sepolia address, aur sirf testnet wali private key.
2. Terminal mein ye chalao:

```bash
sed -i 's/\r$//' .env
source .env
cast wallet address --private-key $OWNER_1_PRIVATE_KEY
```

Address tumharay MetaMask Sepolia address se match hona chahiye.

3. Deploy karo:

```bash
forge script script/DeployCCIPBridge.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $OWNER_1_PRIVATE_KEY --broadcast
```

**Warning:** Private key kabhi kisi ko mat bhejo, screenshot mat lo, aur GitHub par upload mat karo. `.env` is folder ki `.gitignore` mein hai, phir bhi ZIP ya folder share karne se pehle check kar lo ke `.env` andar na ho.

## Sepolia par khud kar ke dekho (mock flow)

1. Deploy ke baad addresses `.env` mein daalo (`SOURCE_BRIDGE_ADDRESS`, `DEST_BRIDGE_ADDRESS`, `ROUTER_ADDRESS`), phir `source .env` chalao.
2. Source token ka address deploy output se note karo, faucet se tokens lo, source bridge ko approve karo, phir `sendTokens` call karo — transaction ke `TokensSent` event mein **message ID** milega.
3. Us message ID se router par `deliver` call karo, phir destination token par recipient ka `balanceOf` check karo — utne hi tokens mint hue honge. Yehi tumhara trace hai: source tx → message ID → destination balance.

## Asal CCIP testnet route (real network)

Ye hissa asal Chainlink CCIP ke liye hai, mock se alag:

1. Do testnets chuno jo CCIP support karti hon (masalan Ethereum Sepolia aur ek aur CCIP testnet).
2. Har chain ke **CCIP Router address** aur **chain selector** hamesha official CCIP directory se lo: **docs.chain.link** par CCIP section mein "CCIP Directory" — wahan har network ke router, LINK token aur chain selector diye hotay hain. Address kabhi andazay ya purani post se mat lo, hamesha wahi se verify karo.
3. Source chain par apna sender contract router ke `getFee` se fee maloom karta hai (aam tor par LINK mein), router ko LINK approve kar ke `ccipSend` call karta hai, aur wapas **message ID** milta hai.
4. Destination chain par tumhara receiver contract `ccipReceive` implement karta hai; Chainlink network message deliver kar ke ye function call karta hai.
5. Transfer ko trace karne ke liye message ID ko **CCIP Explorer** (ccip.chain.link) par search karo — wahan source transaction, message status aur destination transaction teeno nazar aate hain. Phir destination par recipient ka balance check karo.

Is assignment ka code mock router par hai taake flow local, baghair LINK aur do testnets ke, samajh aur test ho sake. Asal route ke steps upar diye gaye hain; jab asal CCIP par jao to router addresses sirf official directory se lena.

## Evidence kya dikhana hai

- `forge build` successful aur `forge test -vv` mein 6 tests passed ka output.
- Ek transfer ka trace: source par balance kam, message ID, destination par recipient ka balance utna hi zyada (test output ya Sepolia mock flow ke outputs).
- Agar asal CCIP testnet par karo to CCIP Explorer par message ID ka page aur destination balance.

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
cd "Assignment 20 Chainlink CCIP Bridge"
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
forge test --match-test testSendBurnsSourceTokens -vv
```

### Step 5 — Deploy karo (optional)

Pehle local blockchain par try karo. Ek terminal mein Anvil chalao:

```bash
anvil
```

Dusre terminal mein (isi folder se) deploy script chalao, Anvil ki di hui test private key use karke:

Deploy se pehle `.env.example` ko `.env` mein copy karke apni values bharo, phir `source .env` karo. Private key sirf testnet wali use karna aur kabhi GitHub par commit nahi karna:

```bash
cp .env.example .env
# .env mein apni values likho
source .env
```

```bash
forge script script/DeployCCIPBridge.s.sol --rpc-url http://127.0.0.1:8545 --private-key <anvil-test-private-key> --broadcast
```

Sepolia testnet par deploy karna ho to apna RPC URL aur testnet private key do:

```bash
forge script script/DeployCCIPBridge.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Agar masla aaye

- `forge: command not found` — Foundry install nahi hua ya terminal restart nahi kiya. Step 0 dobara karo aur naya terminal kholo.
- `Source "forge-std/Test.sol" not found` — Step 2 wali dependency install nahi hui, woh command dobara chalao.
- Pehli dafa `forge build` par Solidity compiler download hota hai, is liye internet chahiye aur thora waqt lag sakta hai.
