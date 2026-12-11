# Experiment 03 — PNH JSON-RPC and contract observations

Date of recorded observations: 2026-12-11
Environment: local Rayls development stack
PNH RPC endpoint used from the Docker network: `http://private-hub:3445`
PNH chain ID: `1337`

## Contract addresses

| Contract | Address |
|---|---|
| RaylsAccessManagerV1 proxy | `0x0165878A594ca255338adfa4d48449f69242Eb8F` |
| ParticipantStorageV1 proxy | `0x162A433068F51e18b7d13932F27E66a3f99E6890` |
| DeploymentProxyRegistry | `0x4A679253410272dd5232B3Ff7cF5dbB88f295319` |

## Participant baseline

`getAllParticipants()` returned three records:

| Chain ID | Status | Role | Name | allowedToBroadcast |
|---:|---:|---:|---|---|
| 999 | 2 (INACTIVE) | 1 (ISSUER) | Auditor | true |
| 12345 | 1 (ACTIVE) | 1 (ISSUER) | Participant-12345 | true |
| 12346 | 1 (ACTIVE) | 1 (ISSUER) | Participant-12346 | true |

All three records showed owner ID
`0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266`.

The returned records also contained creation and update timestamps.
The values were `1796984812` for chain ID 999 and `1796984814` for
chain IDs 12345 and 12346.

Status values observed in the contract interface:
- NEW = 0
- ACTIVE = 1
- INACTIVE = 2
- FROZEN = 3

Participant role values:
- PARTICIPANT = 0
- ISSUER = 1
- AUDITOR = 2

## Role configuration

The deployment signer
`0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266`
had `ADMIN_ROLE` (role ID 0).

Business roles observed:
- PRIVATE_NETWORK_OPERATOR = 15
- NETWORK_AUDITOR = 16
- COMPLIANCE_OFFICER = 17
- TOKEN_MANAGER = 18

Observed role administration:
- ADMIN_ROLE administers PRIVATE_NETWORK_OPERATOR.
- PRIVATE_NETWORK_OPERATOR administers NETWORK_AUDITOR,
  COMPLIANCE_OFFICER and TOKEN_MANAGER.

Observed selector mappings included:
- `ParticipantStorageV1.updateStatus()` → PRIVATE_NETWORK_OPERATOR
- `ParticipantStorageV1.addParticipants()` → PRIVATE_NETWORK_OPERATOR
- `ParticipantStorageV1.updateRole()` → PRIVATE_NETWORK_OPERATOR
- `TokenRegistryV1.updateStatus()` → PRIVATE_NETWORK_OPERATOR
- `TokenRegistryV1.freezeToken()` and `unfreezeToken()` → COMPLIANCE_OFFICER
- `TeleportV1.setLockTime()` → PRIVATE_NETWORK_OPERATOR

The registry audit reported 30 managed contracts and 86 live mappings,
with 86/86 reported OK. It also reported an invalid-fragment warning
for the `baseStandard` enum type.

## Authorization simulations

The following results were observed using non-state-changing calls:

1. An unauthorized caller,
   `0x000000000000000000000000000000000000dEaD`,
   attempted to simulate `updateStatus(12345, 2)`.
   The call reverted with
   `RaylsAccessManaged__Unauthorized(address)`.
   Revert data:
   `0xbb34f40c000000000000000000000000000000000000000000000000000000000000dead`.
   Participant status remained 1.

2. The deployment signer, holding ADMIN_ROLE, successfully simulated
   the same operation. Participant status remained 1 because this was
   a static call.

3. After the business-role grant recorded in CMD-123, the recipient
   `0x70997970C51812dc3A010C7d01b50e0d17dc79C8`
   successfully simulated `updateStatus(12345, 2)`.
   The simulated transition was ACTIVE → INACTIVE; the on-chain
   status remained 1 because this was a static call.

The complete original terminal invocations for these three simulation
checks are not present in the archived command material. Their recorded
results are retained here without reconstructing command text.

## State-changing transactions

The account granted PRIVATE_NETWORK_OPERATOR submitted two transactions.

| Transition | Transaction hash | Block | Receipt status | Gas used |
|---|---|---:|---:|---:|
| ACTIVE → INACTIVE | `0xdbd838db3bbfdb97659b3d62633d5b47df2608d15c5d25aa47f2791a10254bd2` | 6507 | 1 | 225324 |
| INACTIVE → ACTIVE | `0xcb894dc83d06e0023f49e271fa456704cf7748fdc3521ed33a713679e93e527d` | 6511 | 1 | 225324 |

Block hashes:

- Block 6507:
  `0xad0bdf0b74e8b7a4abb99522c18b2e5967f59b5f268c170d4a96b5bb101dfb2a`
- Block 6511:
  `0x8d5c698af81166723d845af9ee073ff12b6ec2682a3695520aedf3e17f5bed3e`

Both receipts had transaction index 0 and status 1. The subsequent
contract state reads returned status 2 after the first transaction and
status 1 after the second. The participant was restored to ACTIVE.

Receipt inspection did not decode a ParticipantStorageV1 proxy event
from either receipt using the supplied ABI. This is a bounded observation,
not a claim that no event of any kind was emitted elsewhere in execution.

## Evidence provenance

The command scripts and output files in this directory are archival
records transcribed from the commands and outputs retained in the
research conversation. The exact original execution timestamps were
not retained. The local Anvil development keys used by the commands
are publicly documented test keys and must never be used on a live network.
