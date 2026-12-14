# Blockchain Assignments

**Made by Ali Ashfaq**

A collection of Solidity and smart-contract development assignments built with Foundry. Each numbered assignment is an independent project with its own `foundry.toml`, source code, tests, deployment scripts (where applicable), and assignment-specific README.

## Assignments

1. [Assignment 1 — Blockchain Fundamentals](<Assignment 1 Blockchain fundamentals/README.md>) — concepts and fundamentals
2. [Assignment 2 — SimpleStorage](<Assignment 2 SimpleStorage/README.md>)
3. [Assignment 3 — FundMe](<Assignment 3 FundMe/README.md>)
4. [Assignment 4 — Ali Token (ERC-20)](<Assignment 4 Ali Token (ERC-20)/README.md>)
5. [Assignment 5 — Ali NFT (ERC-721)](<Assignment 5 Ali NFT (ERC-721)/README.md>)
6. [Assignment 6 — NFT Marketplace](<Assignment 6 NFT Marketplace/README.md>)
7. [Assignment 7 — Factory Contract](<Assignment 7 Factory Contract/README.md>)
8. [Assignment 8 — Foundry Development, Testing, and Deployment](<Assignment 8 Foundry development, testing, and deployment/README.md>)
9. [Assignment 9 — Decentralized Lottery](<Assignment 9 Decentralized Lottery/README.md>)
10. [Assignment 10 — Multisignature Wallet](<Assignment 10 Multisignature Wallet/README.md>)
11. [Assignment 11 — EIP-191 Signed Data](<Assignment 11 EIP-191 Signed Data/README.md>)
12. [Assignment 12 — EIP-712 Typed Data](<Assignment 12 EIP-712 Typed Data/README.md>)
13. [Assignment 13 — EIP-3009 Transfer With Authorization](<Assignment 13 EIP-3009 Transfer With Authorization/README.md>)
14. [Assignment 14 — Low-Level Call](<Assignment 14 Low-Level Call/README.md>)
15. [Assignment 15 — Delegatecall](<Assignment 15 Delegatecall/README.md>)
16. [Assignment 16 — UUPS Upgradeable Proxy](<Assignment 16 UUPS Upgradeable Proxy/README.md>)
17. [Assignment 17 — Wrapped Ethereum (WETH)](<Assignment 17 Wrapped Ethereum WETH/README.md>)
18. [Assignment 18 — Collateral-Backed Stablecoin](<Assignment 18 Collateral Backed Stablecoin/README.md>)
19. [Assignment 19 — Custom Stablecoin UUPS Fee](<Assignment 19 Custom Stablecoin UUPS Fee/README.md>)
20. [Assignment 20 — Chainlink CCIP Bridge](<Assignment 20 Chainlink CCIP Bridge/README.md>)
21. [Assignment 21 — Custom Cross-Chain Bridge](<Assignment 21 Custom Cross Chain Bridge/README.md>)

## Requirements

- Git
- [Foundry](https://book.getfoundry.sh/getting-started/installation) (`forge`, `cast`, and `anvil`)
- Internet access for the first compiler/dependency downloads
- Windows users: use WSL or Git Bash for the shell commands in this repository

Install Foundry once:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
forge --version
cast --version
anvil --version
```

## Clone the repository

```bash
git clone https://github.com/aliashfaq-dev/Blockchain.git
cd Blockchain
```

## Run and test every coded assignment

From the repository root:

```bash
bash test-all.sh
```

The script discovers every `Assignment *` folder containing `foundry.toml`, installs `forge-std` if that project imports it and the dependency is missing, runs `forge test`, and prints a pass/fail summary. The theory-only Assignment 1 is skipped automatically.

A successful run ends with **0 failed assignments**. The exact number of tests can change as assignments evolve, so use the Forge output in your terminal as the authoritative test count.

## Build and test one assignment

Every coded assignment is a separate Foundry project. From the repository root, enter the assignment directory (keep the quotes because folder names contain spaces):

```bash
cd "Assignment 10 Multisignature Wallet"
forge build
forge test -vv
```

To run one specific test:

```bash
forge test --match-test testTwoDistinctApprovalsExecutePayment -vv
```

Return to the repository root before selecting another assignment:

```bash
cd ..
```

Each assignment README contains its own purpose, contract/file overview, dependencies, exact build/test commands, expected test behavior, deployment steps (where supported), manual interaction examples, and security notes. Follow that assignment's README because environment variables and deployment scripts differ between projects.

## Local blockchain and deployment

For assignments that include a deployment script, you can test deployment locally with Anvil:

```bash
anvil
```

Keep Anvil running. Open a second terminal, enter the relevant assignment folder, and follow its README deployment command using one of Anvil's disposable test private keys. Never use a real wallet private key on a local demo.

For a public testnet deployment, use a testnet RPC endpoint and a wallet funded only with testnet tokens. Create the required local `.env` file only where that assignment's README or `.env.example` specifies it. Never commit `.env`, seed phrases, or private keys.

## Important testing note

`forge test` runs deterministic local tests using Foundry's test accounts and cheatcodes; it does not require MetaMask or real funds. Manual wallet-owner workflows (especially the 2-of-3 multisig) are documented separately so that each signer can submit a transaction from their own account.

---

**Made by Ali Ashfaq**
