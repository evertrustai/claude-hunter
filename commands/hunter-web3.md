---
name: hunter-web3
description: Start Web3/smart contract audit
---

# /hunter-web3

Start a Web3 or smart contract security audit.

## Instructions

1. Ask the user for the target:
   - Type: smart contract, DeFi protocol, NFT, DAO, bridge
   - Chain: Ethereum, Solana, Polygon, BSC, other
   - Language: Solidity, Rust, Move
   - Verified source available?
2. Load Web3 skills:
   - `web3/web3-bounty-auditor`
   - `web3/web3hunter`
3. Walk through Web3 testing areas:
   - Reentrancy attacks
   - Integer overflow/underflow
   - Access control issues
   - Flash loan attacks
   - Oracle manipulation
   - Front-running / MEV
   - Logic errors in state transitions
   - Upgrade proxy issues
4. For DeFi: test economic model assumptions
5. Document findings with contract address, function, and transaction hash
