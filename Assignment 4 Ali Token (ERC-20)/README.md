# Assignment 4: ERC-20 Token

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq  
**Tool:** Foundry

## Task

Create a fungible ERC-20 token, transfer it between wallets, and use `approve` and `transferFrom` to allow limited spending by another address.

## Contract: AliToken

`src/AliToken.sol` ek ERC-20 token hai:

- **Name:** Ali Token
- **Symbol:** ALI
- **Decimals:** 18
- **Initial supply:** 1000 ALI, jo deploy karne walay wallet ko miltay hain.

Fungible ka matlab hai har token ek jaisa hai — ek ALI dusray ALI ke barabar hai, bilkul rupay ke note ki tarah.

## Ahem Functions

- `balanceOf(address)` — kisi wallet ka token balance parhta hai.
- `transfer(to, amount)` — apnay token dusray wallet ko bhejta hai. Balance kam ho ya address zero ho to transaction revert ho jati hai.
- `approve(spender, amount)` — kisi address ko ijazat deta hai ke wo tumhare itnay token kharch kar sakay. Is ijazat ko allowance kehte hain.
- `allowance(owner, spender)` — parhta hai ke spender ko kitni ijazat baqi hai.
- `transferFrom(from, to, amount)` — spender allowance istemal kar ke owner ke token bhejta hai. Har kharch par allowance kam ho jati hai, is liye spender ijazat se zyada nahi kharch kar sakta.

Har transfer par `Transfer` event aur har approve par `Approval` event emit hota hai, taake wallets aur explorers token ki harkat track kar sakain.

## Approve + TransferFrom ki Misaal

1. Ali `approve(spender, 50 ALI)` karta hai.
2. Spender `transferFrom(Ali, Bob, 30 ALI)` karta hai.
3. Bob ko 30 ALI mil jate hain, aur allowance 50 se kam ho kar 20 ALI reh jati hai.
4. Agar spender 20 ALI se zyada kharch karne ki koshish kare, transaction revert ho jayegi.

Yehi tareeqa DEX aur marketplace contracts istemal karte hain: pehle user approve karta hai, phir contract mehdood raqam kharch karta hai.

## Project Structure

```text
Assignment 4/
├── foundry.toml
├── src/
│   └── AliToken.sol
├── test/
│   └── AliToken.t.sol
└── script/
    └── DeployAliToken.s.sol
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

- `testInitialSupply` — total supply 1000 ALI hai aur saaray token deployer ke paas hain.
- `testTransfer` — token ek wallet se dusray wallet mein transfer hotay hain.
- `testTransferMoreThanBalanceReverts` — balance se zyada transfer fail hota hai.
- `testApproveAndTransferFrom` — approve ke baad spender mehdood raqam kharch karta hai aur allowance kam ho jati hai.
- `testTransferFromMoreThanAllowanceReverts` — allowance se zyada kharcha fail hota hai.

```text
5 passed; 0 failed
```

## How to Run

**Made by Ali Ashfaq**

Pehle [Foundry](https://book.getfoundry.sh/getting-started/installation) install karo, phir is assignment ke folder mein jao:

```bash
cd "Assignment 4 Ali Token (ERC-20)"
forge build
forge test -vv
```

### Deploy (Sepolia testnet)

```bash
forge script script/DeployAliToken.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Local test ke liye pehle ek terminal mein `anvil` chalao, phir `--rpc-url http://127.0.0.1:8545` aur Anvil ki test private key use karo.
