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

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 11 EIP-191 Signed Data"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployMessageVerifier.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
