# Experiment 03 — Private Network Participant Permissioning

## Objective

Examine participant registration and status, role configuration, access
control, and the ability of authorized and unauthorized accounts to invoke
participant-management operations on the Rayls Private Network Hub (PNH).

## Status

**Complete — local PNH Hub permissioning evidence.**

The experiment verified role configuration, simulated authorization
boundaries, a business-role grant, and two mined participant-status
transitions on the local PNH Hub.

The result is specific to the tested Hub deployment. It does not establish
permission enforcement across both private nodes or across institutions.

## Environment and scope

- Local Rayls development stack.
- PNH chain ID: `1337`.
- PNH RPC endpoint from the Docker network: `http://private-hub:3445`.
- ParticipantStorageV1 proxy:
  `0x162A433068F51e18b7d13932F27E66a3f99E6890`.
- RaylsAccessManagerV1 proxy:
  `0x0165878A594ca255338adfa4d48449f69242Eb8F`.
- DeploymentProxyRegistry:
  `0x4A679253410272dd5232B3Ff7cF5dbB88f295319`.

## Method

1. Inspect registered PNH roles and the deployment signer's role membership.
2. Read the participant registry and identify the initial status of
   participant chain ID 12345.
3. Simulate a status update from an unauthorized address.
4. Simulate the operation from the deployment administrator.
5. Grant PRIVATE_NETWORK_OPERATOR to a second local development account.
6. Verify that the recipient holds the role and simulate the operation
   from that account.
7. Submit and confirm actual status transitions, checking contract state
   after each transaction.
8. Retrieve transaction receipts and record block hashes, receipt status,
   and gas usage.

## Findings

### Participant registry

`getAllParticipants()` returned three participant records. Chain ID 12345
was ACTIVE (status 1), with ISSUER role (role 1). Chain ID 12346 was also
ACTIVE with ISSUER role. The third record, chain ID 999, had status 2
(INACTIVE).

The contract interface exposed the status values NEW (0), ACTIVE (1),
INACTIVE (2), and FROZEN (3), and participant roles PARTICIPANT (0),
ISSUER (1), and AUDITOR (2).

### Role model

The deployment signer
`0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266`
held ADMIN_ROLE (ID 0), but did not initially hold the listed business
roles.

The inspected business roles were:

| Role | ID | Administrator |
|---|---:|---|
| PRIVATE_NETWORK_OPERATOR | 15 | ADMIN_ROLE |
| NETWORK_AUDITOR | 16 | PRIVATE_NETWORK_OPERATOR |
| COMPLIANCE_OFFICER | 17 | PRIVATE_NETWORK_OPERATOR |
| TOKEN_MANAGER | 18 | PRIVATE_NETWORK_OPERATOR |

Observed selector mappings assigned
`ParticipantStorageV1.updateStatus()`,
`addParticipants()`, and `updateRole()` to PRIVATE_NETWORK_OPERATOR.

The registry audit reported 30 managed contracts and 86 live selector
mappings, with 86 of 86 reported OK. The audit also emitted an
invalid-fragment warning for the `baseStandard` enum type.

### Authorization boundary

A simulated call to `updateStatus(12345, 2)` from
`0x000000000000000000000000000000000000dEaD`
reverted with `RaylsAccessManaged__Unauthorized(address)`.
The participant remained ACTIVE.

The deployment signer, which held ADMIN_ROLE, successfully simulated
the same operation.

After the role grant, the recipient account
`0x70997970C51812dc3A010C7d01b50e0d17dc79C8`
successfully simulated the operation as a business-role holder.

These simulations were non-state-changing calls. They are distinct from
the mined transactions described below.

### Business-role grant

The PNH administrator granted PRIVATE_NETWORK_OPERATOR (role ID 15) to
`0x70997970C51812dc3A010C7d01b50e0d17dc79C8`.

Grant transaction:

`0xfe3f8cd4d77dd601a99f7a36a2472f6f5ac63ce1fcc1e65606394e4233c6849d`

The task reported successful verification:
`hasRole=true`, with an execution delay of zero seconds.

### Mined participant-status transitions

The account holding PRIVATE_NETWORK_OPERATOR submitted two actual
transactions against ParticipantStorageV1.

| Operation | Transaction hash | Block | Receipt | Gas |
|---|---|---:|---:|---:|
| ACTIVE → INACTIVE | `0xdbd838db3bbfdb97659b3d62633d5b47df2608d15c5d25aa47f2791a10254bd2` | 6507 | Success (1) | 225324 |
| INACTIVE → ACTIVE | `0xcb894dc83d06e0023f49e271fa456704cf7748fdc3521ed33a713679e93e527d` | 6511 | Success (1) | 225324 |

The corresponding block hashes were:

- `0xad0bdf0b74e8b7a4abb99522c18b2e5967f59b5f268c170d4a96b5bb101dfb2a`
- `0x8d5c698af81166723d845af9ee073ff12b6ec2682a3695520aedf3e17f5bed3e`

After the first transaction, a state read returned INACTIVE (2).
After the second, it returned ACTIVE (1). Both receipts reported status 1.
The final participant state was ACTIVE.

Receipt inspection did not decode a ParticipantStorageV1 proxy event
from either receipt using the supplied ABI. The transaction receipts
and subsequent state reads are the primary evidence for these transitions.

## Interpretation

The observed PNH Hub behavior is consistent with role-gated participant
administration:

- An address without the required permission was rejected by the
  access-control check.
- The global administrator could perform the simulated operation.
- A separately granted PRIVATE_NETWORK_OPERATOR could perform the
  simulated operation and submit state-changing transactions.
- The resulting transactions were included in blocks with successful
  receipts, and subsequent contract reads reflected both requested
  status changes.

This demonstrates an operational permissioning path for the tested
ParticipantStorageV1 status-update function on the local PNH Hub.

It does not independently establish that every privileged function,
every role hierarchy edge, or every contract follows the same behavior.
Nor does it establish the enforcement of participant permissions at
the private-node RPC or cross-institution messaging layers.

## Limitations and claim boundaries

- Evidence is from a local development environment, not a production
  institutional deployment.
- The experiment's state-changing tests were executed against the PNH Hub.
  It did not establish equivalent permission enforcement independently
  on both private nodes.
- Cross-institution message delivery and enforcement were not tested here.
- The `allowedToBroadcast` field was observed in participant records,
  but its end-to-end enforcement was not tested.
- The registry audit's `baseStandard` invalid-fragment warning remains
  an observed tooling/interface warning; its operational impact was not
  established.
- The complete original invocations for the unauthorized, administrator,
  and post-grant static-call simulations were not retained in the
  available command archive. Their recorded outcomes are preserved in
  `evidence/raw/json-rpc/experiment-03/observations.md`.
- Original wall-clock execution times were not retained for the archived
  commands. The date is recorded as 2026-12-11.
- Local Anvil test keys are public development credentials and are not
  suitable for live networks.

## Reproducibility records

- `evidence/raw/commands/CMD-122-query-pnh-roles.sh`
- `evidence/raw/commands/CMD-123-grant-private-network-operator.sh`
- `evidence/raw/commands/CMD-124-submit-participant-status-transitions.sh`
- `evidence/raw/commands/CMD-125-inspect-participant-status-receipts.sh`
- `evidence/raw/json-rpc/experiment-03/observations.md`

The paired `.txt` files preserve the corresponding recorded outputs.
The command and output register records the archival provenance and
known gaps.

## Conclusion

Experiment 03 verified a working role-based participant-status
administration path on the local Rayls PNH Hub. An unauthorized
simulation reverted, a business role was granted and verified, and
the authorized account completed two successful on-chain status
transitions, restoring the participant to ACTIVE.

The evidence supports a bounded conclusion about PNH Hub
permissioning. It is not evidence of production readiness, complete
network-wide permission enforcement, or cross-institution security.
