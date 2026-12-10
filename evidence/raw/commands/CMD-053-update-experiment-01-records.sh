#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

def append(path, content):
    p = Path(path)
    p.write_text(p.read_text().rstrip() + "\n\n" + content.strip() + "\n")

append("evidence/command-log.md", """
## CMD-008 to CMD-052 — Rayls setup, execution and evidence audit

Date: 2026-12-09.
Raw command scripts and outputs: `evidence/raw/commands/`.

### CLI and initial Axyl node
- CMD-008 installed Rayls CLI v2.1.0 (commit `b6d190c`).
- CMD-009 inspected CLI commands and initialization options.
- CMD-010 initialized the single-node Axyl environment and generated `docker-compose.yaml`.
- CMD-011 verified the node was healthy and its RPC returned chain ID 12345 (`0x3039`).
- CMD-012 found no RPC-unlocked accounts; syncing was false.
- CMD-013 inspected a funded candidate address. Its balance was observed, but key availability was not established.
- CMD-014 and CMD-015 inspected the generated node configuration and initialization process. The configuration used a local development passphrase and a pre-funded development address.
- CMD-016 to CMD-018 inspected keytool and development-node capabilities. No EVM signer import option was identified in the inspected help output.

### Separate development-chain startup
- CMD-019 to CMD-024 inspected `rayls dev` options and the Docker network. CMD-022 records an unsuccessful host-side invocation using an unsupported flag.
- CMD-025 records a failed container startup caused by volume permissions.
- CMD-026 corrected the development volume ownership.
- CMD-027 to CMD-032 diagnosed the absence of an HTTP RPC listener and inspected the relevant flags.
- CMD-033 records a failed HTTP startup caused by an internal port collision.
- CMD-034 corrected the internal and host port mapping.
- CMD-035 verified two distinct RPC endpoints: the original Axyl node on chain ID 12345 and the separate development node on chain ID 2017.
- CMD-036 and CMD-037 inspected the development account state and startup logs.
- CMD-038 to CMD-039 inspected signer options and verified pre-funded development accounts.

### Foundry and native transfer
- CMD-040 installed the Foundry bootstrap; CMD-041 installed Foundry v1.10.1.
- CMD-042 derived the standard public development account at mnemonic index 1. This mnemonic is for local testing only and must never be used with real assets.
- CMD-043 verified the derived account against the chain 2017 RPC.
- CMD-044 submitted the explicitly authorized 1 wei native-value transfer.
- CMD-045 verified the receipt and sender/recipient balance changes.
- CMD-046 queried the transaction directly through JSON-RPC.
- CMD-047 checked Codespace persistence after restart. The development container was stopped, while its named Docker volume remained present.
- CMD-048 checked the generated Compose configuration and Rayls CLI version.
- CMD-049 reviewed documentation structure.
- CMD-050 read the existing records before updating them.
- CMD-051 performed an initial evidence-pair audit with incorrectly padded command IDs. Its zero counts were false alarms caused by using two-digit IDs against three-digit filenames.
- CMD-052 corrected the audit to use three-digit IDs. It verified one script and one output for each command ID CMD-008 through CMD-051 (44 pairs). CMD-052 itself was created after that audit and is not included in the 44-pair count.

### Native transfer result
Chain ID: 2017 (`0x7e1`).
Transaction: `0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab`.
Block: 8847 (`0x228f`).
Block hash: `0x92625e0e479bb6f2f2136c23c29fccf90ae00c182b52b8da88ba9659271036dc`.
Status: `0x1`.
Gas used: 21,000 (`0x5208`).
Value: 1 wei.
Sender: `0x70997970c51812dc3a010c7d01b50e0d17dc79c8`.
Recipient: `0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc`.

The sender's observed balance after execution was `999999999999999999978999`; the recipient's was `1000000000000000000000001`. The sender nonce was 1 and the recipient nonce was 0. The sender's balance reduction of 21,001 raw units is consistent with 1 wei transferred plus 21,000 gas units at an effective gas price of 1.

Interpretation: successful native-value transaction submission, inclusion, execution and account-state update on the isolated chain 2017. This does not establish production-network behavior or multi-participant properties.
""")

append("evidence/session-log.md", """
## 2026-12-09 — Session 002: Local EVM execution

### Tooling and environment
Rayls CLI v2.1.0 and Foundry v1.10.1 were installed. A single Axyl privacy-node environment was initialized on chain ID 12345. A separate one-validator `rayls dev` environment was configured with HTTP RPC on host port 8546 and chain ID 2017.

The two environments are distinct. The chain 2017 development instance was launched separately using its own named Docker volume. Startup required correcting volume permissions and resolving an internal HTTP port collision. The failed attempts and corrections are preserved in CMD-022 and CMD-025 through CMD-034.

### EVM transaction
After verifying the standard local development signer, an explicitly authorized 1 wei native-value transfer was submitted on chain 2017. Its receipt reported status 1 at block 8847, with 21,000 gas used. A direct transaction query and post-transaction account balances corroborated execution.

### Evidence integrity
CMD-052 verified complete script/output pairs for CMD-008 through CMD-051. CMD-051's initial two-digit filename check was incorrect and its false alarms are documented in the command register.

### Current boundary
Experiment 01 has demonstrated a native-value EVM transaction on a local one-validator development chain. A Solidity contract has not been deployed. No conclusion is made about production deployment, multi-participant visibility, institutional permissioning, cross-institution messaging or Enygma DvP.

### Next milestone
Preserve and review the complete Experiment 01 evidence, then decide whether to authorize a controlled Solidity contract deployment. Do not deploy without explicit authorization.
""")

append("evidence/json-rpc-register.md", """
## Experiment 01 — Current RPC observations

The command transcripts in `raw/commands/` preserve the relevant CLI and JSON-RPC-derived outputs. They are not a substitute for a separately structured, timestamped raw JSON-RPC capture bundle.

| Observation | Environment | Result | Evidence |
|---|---|---|---|
| Chain ID | Initial Axyl node | `0x3039` (12345) | CMD-011, CMD-035 |
| Chain ID | Separate dev node | `0x7e1` (2017) | CMD-035, CMD-043 |
| Transaction receipt | Chain 2017 | Status `0x1`, block `0x228f`, gas `0x5208` | CMD-044, CMD-045 |
| Transaction lookup | Chain 2017 | Transaction returned with value `0x1` | CMD-046 |
| Post-transaction state | Chain 2017 | Sender nonce 1; recipient balance increased by 1 raw unit | CMD-045 |

Transaction hash: `0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab`.

Block hash: `0x92625e0e479bb6f2f2136c23c29fccf90ae00c182b52b8da88ba9659271036dc`.

These observations concern the local development instance only. A separate raw JSON-RPC capture with request, response, timestamp and endpoint identifier should be added if a formal capture bundle is required. No RPC credentials or private endpoint URLs should be committed.
""")

Path("experiments/01-evm-execution.md").write_text("""# Experiment 01 — EVM Execution on Rayls Sovereign

## Objective
Evaluate EVM transaction execution using a locally initialized Rayls Axyl environment and a separate local development chain. Distinguish observed native transaction behavior from untested contract execution and production-network claims.

## Status
**Partially completed.** A native-value transfer succeeded on a separate one-validator development chain (chain ID 2017). Solidity contract deployment and contract interaction remain untested.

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
""")

print("Updated: command log, session log, JSON-RPC register, Experiment 01.")
print("No transactions submitted; no contracts deployed; no Docker state changed.")
PY
