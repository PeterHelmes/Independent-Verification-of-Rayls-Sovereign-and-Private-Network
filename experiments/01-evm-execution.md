# Experiment 01 — EVM Execution on Rayls Sovereign

## Objective
Evaluate EVM transaction execution using a locally initialized Rayls Axyl environment and a separate local development chain. Distinguish observed native transaction behavior from untested contract execution and production-network claims.

## Status
**Completed — native-value transaction execution on a local development chain.** A native-value transfer succeeded on a separate one-validator development chain (chain ID 2017). Solidity contract deployment and contract interaction were outside the executed test and remain untested.

## Environment and Preconditions

### Initial Axyl node
- Rayls CLI: v2.1.0, commit `b6d190c`.
- Docker Compose service: `privacy-node-a`.
- RPC: local host port 8545.
- Chain ID: 12345 (`0x3039`).
- Initialized as a single Axyl privacy node.
- This setup did not include a demonstrated multi-participant Private Network, Hub, or public-chain bridge.

### Separate development node
- Started with the Rayls development command inside a separate container.
- Chain ID: 2017 (`0x7e1`).
- HTTP RPC exposed locally on host port 8546 and mapped to container port 8545.
- One-validator development network.
- Persistent Docker volume: `rayls-experiment-01-dev-data`.
- Startup corrections included volume ownership and HTTP port mapping; see CMD-025 to CMD-034.
- Foundry v1.10.1 was installed for transaction and contract tooling.

The two chain IDs identify separate local environments and must not be conflated.

## Method
1. Initialize and inspect the single Axyl node.
2. Inspect the Rayls development signer options.
3. Start a separate local development chain with HTTP RPC.
4. Derive the documented public development account and verify its funded state.
5. Submit an explicitly authorized 1 wei native-value transfer.
6. Verify its receipt, transaction fields and account-state changes.

## Commands and Outputs
See `../evidence/command-log.md` and `../evidence/raw/commands/`.
Key records: CMD-008 to CMD-018 (CLI and initial node); CMD-019 to CMD-039 (development-chain setup and signer verification); CMD-040 to CMD-046 (Foundry and transfer); CMD-047 to CMD-052 (persistence, configuration and evidence audit).

## Observations

### Native transfer
- Chain ID: 2017.
- Sender: `0x70997970c51812dc3a010c7d01b50e0d17dc79c8`.
- Recipient: `0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc`.
- Value: 1 wei.
- Transaction hash: `0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab`.
- Block number: 8847 (`0x228f`).
- Block hash: `0x92625e0e479bb6f2f2136c23c29fccf90ae00c182b52b8da88ba9659271036dc`.
- Receipt status: `0x1`.
- Gas used: 21,000 (`0x5208`).
- Effective gas price: 1 raw gas-price unit.
- A Transfer log was returned from `0x0000000000000000000000000000000000000400`.

### Account state
- Sender post-transaction balance: `999999999999999999978999`.
- Sender nonce: 1.
- Recipient post-transaction balance: `1000000000000000000000001`.
- Recipient nonce: 0.
- The sender balance reduction is consistent with 1 raw unit transferred plus 21,000 gas units paid at an effective gas price of 1.

### Restart persistence
After the Codespace was stopped and resumed, the repository files, Foundry installation and named development volume remained present. The development container was exited at the time of inspection. Persistence of the volume was observed; successful chain recovery and post-restart state continuity still require a controlled restart and re-query.

## Interpretation
The evidence demonstrates that the isolated chain 2017 accepted a signed native-value transaction, included it in a block, returned a successful receipt and reflected the expected account-state changes.

This is a bounded local development observation. The initial Axyl node on chain 12345 was not the endpoint used for this transfer. The result does not independently establish the behavior of a production Rayls Sovereign deployment.

## Limitations
- The successful transfer was performed on a one-validator local development chain, not a production or multi-institution network.
- No Solidity contract has yet been deployed or called.
- No second participant was used to compare transaction or state visibility.
- No participant registry, governance permissioning or unauthorized-participant test was performed.
- No Hub or relayer message was traced.
- No Enygma shielded payment or DvP flow was tested in this experiment.
- The public development mnemonic is strictly for local testing and must never be used with real assets.
- The command transcripts preserve relevant observations, but a separate formal raw JSON-RPC capture bundle has not yet been assembled.
- The initial Axyl node and separate development node are different environments; their observations cannot be combined as if they were one chain.
