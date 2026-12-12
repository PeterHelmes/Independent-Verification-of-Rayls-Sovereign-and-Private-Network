# Final Research Findings

## Executive Summary

This investigation examined Rayls Sovereign and Private Network through three local experiments:

1. EVM native-value transaction execution.
2. Participant-specific transaction visibility through two participant RPC interfaces.
3. Participant permissioning through the Private Network Hub (PNH).

The experiments produced different levels of evidence. A native-value transaction was successfully executed on a separate one-validator local development chain. A second experiment established that a transaction returned through Participant A's RPC interface was not returned through Participant B's interface at the time of observation, but the participant environments were not sufficiently characterized to attribute that result to privacy controls. The third experiment demonstrated role-gated participant administration and successful participant-status transitions in the tested local PNH environment.

These findings are limited to the environments, operations and observations recorded in the repository. They do not establish production readiness, institutional deployment suitability, network-wide permission enforcement, or the complete privacy and messaging capabilities of Rayls.

## Experiment Findings

### Experiment 01 — EVM Transaction Execution

**Disposition: Completed for the native-value transaction test.**

A native-value transaction was successfully submitted and verified on a separate one-validator local development chain with chain ID 2017.

Recorded transaction evidence:

| Field | Observed value |
|---|---|
| Transaction hash | `0xdc8b2e0d48ae6db0d4e6df2dd1fb433abd0af6346e6bb11eea0f9b563a2069ab` |
| Block number | `8847` (`0x228f`) |
| Block hash | `0x92625e0e479bb6f2f2136c23c29fccf90ae00c182b52b8da88ba9659271036dc` |
| Receipt status | `0x1` |
| Transferred value | `1 wei` |
| Gas used | `21,000` |

The receipt and account-state observations were consistent with successful native-value transaction execution.

The tested chain was a separate local development chain, not the initial Axyl node. Solidity contract deployment and interaction were not tested. The result therefore demonstrates the specific native-value transaction path, not comprehensive EVM compatibility or production-network behavior.

Full experiment record: [Experiment 01 — EVM Transaction Execution](../experiments/01-evm-execution.md).

### Experiment 02 — Participant-Specific Transaction Visibility

**Disposition: Concluded at the available evidence boundary.**

A transaction was successfully executed and returned through Participant A's RPC interface. At the time of observation, Participant B returned null for the corresponding transaction, receipt and block queries.

Recorded transaction evidence:

| Field | Observed value |
|---|---|
| Transaction hash | `0x71bfb43265647f26db93519fb418f0c3b3f2e298e2f8b8fcc29263113aca002c` |
| Block number | `14425` (`0x3859`) |
| Block hash | `0x09f2705f766b072ab80703841af4509a5e211906912232235e8cb0cc6e4f9d06` |
| Receipt status | `1` |
| Transferred value | `1 wei` |
| Gas used | `21,000` |

The available environment observations did not establish the intended participant topology or synchronized operation. Both nodes reported zero peers; Participant B was substantially behind Participant A in block height, and its logs indicated execution and consensus lag. Chain IDs and genesis hashes for the two participant environments were not established in the recorded test.

Consequently, the RPC difference cannot be attributed confidently to transaction privacy or participant-level access controls. It does not prove that the Rayls architecture provides privacy, and it does not prove that the architecture lacks privacy.

The experiment was concluded without further recovery, deployment or synchronization work.

Full experiment record: [Experiment 02 — Participant-Specific Transaction Visibility](../experiments/02-participant-visibility.md).

### Experiment 03 — Private Network Participant Permissioning

**Disposition: Completed for the tested local PNH Hub permissioning operations.**

The experiment examined participant records, role configuration, authorization checks and participant-status administration in the local PNH environment.

The recorded environment used chain ID `1337` and the endpoint `http://private-hub:3445`.

The investigation observed:

- Three participant records returned by `getAllParticipants`, including two ACTIVE participants and one INACTIVE participant.
- Configured administrative and operational roles, including `ADMIN_ROLE` and `PRIVATE_NETWORK_OPERATOR`.
- Selector mappings assigning participant-management operations such as `updateStatus()`, `addParticipants()` and `updateRole()` to `PRIVATE_NETWORK_OPERATOR`.
- A registry audit reporting 30 managed contracts and 86 live selector mappings, with 86 of 86 reported as OK. The audit also reported an invalid-fragment warning associated with a `baseStandard` enum.
- An unauthorized static call reverting with `RaylsAccessManaged__Unauthorized(address)`.
- Successful static calls from the administrator and an account granted the operator role.
- A successful operator-role grant, verified by `hasRole=true`.
- Two mined participant-status transitions: ACTIVE to INACTIVE and INACTIVE to ACTIVE. Both transactions had successful receipts, and subsequent state reads reflected the changes.

Recorded status-transition transactions:

| Transition | Transaction hash | Block | Receipt status | Gas used |
|---|---|---:|---:|---:|
| ACTIVE → INACTIVE | `0xdbd838db3bbfdb97659b3d62633d5b47df2608d15c5d25aa47f2791a10254bd2` | 6507 | 1 | 225,324 |
| INACTIVE → ACTIVE | `0xcb894dc83d06e0023f49e271fa456704cf7748fdc3521ed33a713679e93e527d` | 6511 | 1 | 225,324 |

These observations support the conclusion that the tested local PNH Hub configuration exposed role-gated participant administration and that the tested status transitions were executed successfully.

They do not establish that permission enforcement was effective across both private nodes or across institutions. The experiment did not test cross-institution messaging or end-to-end broadcast enforcement. The supplied ABI did not decode the relevant ParticipantStorageV1 proxy event during receipt inspection.

Full experiment record: [Experiment 03 — Participant Permissioning](../experiments/03-participant-permissioning.md).

## Evidence Register

The principal evidence is maintained in the repository:

| Evidence source | Purpose |
|---|---|
| `experiments/01-evm-execution.md` | Experiment 01 environment, transaction details, observations and limitations |
| `experiments/02-participant-visibility.md` | Experiment 02 RPC comparison, environment observations and claim boundary |
| `experiments/03-participant-permissioning.md` | Experiment 03 role configuration, authorization checks and status transitions |
| `evidence/command-log.md` | Chronological record of commands and associated experiment work |
| `evidence/session-log.md` | Session chronology and experiment dispositions |
| `evidence/json-rpc-register.md` | Register structure and locations for preserved RPC observations |
| `evidence/raw/json-rpc/experiment-03/observations.md` | Detailed Experiment 03 observations |

The experiment reports and raw records should be read together. A reported interpretation is not a substitute for the underlying command output or transaction evidence.

## Limitations

The findings have the following boundaries:

1. **Local development environments:** The experiments were conducted in local development environments. They do not demonstrate production deployment or institutional operational readiness.
2. **Limited EVM coverage:** Experiment 01 verified a native-value transfer only. Solidity contract deployment and interaction were not tested.
3. **Unresolved participant topology:** Experiment 02 did not establish participant chain identity, genesis equivalence, synchronization or intended connectivity. Its RPC result cannot establish an architectural privacy property.
4. **Bounded permissioning scope:** Experiment 03 tested selected PNH Hub role and participant-status operations. It did not establish permission enforcement across both private nodes or multiple institutions.
5. **Unverified capabilities:** Cross-institution messaging and private Enygma delivery-versus-payment were not tested in this investigation.
6. **Evidence completeness:** Some observations and limitations are documented in the experiment reports and command records. Missing or undecoded evidence must not be treated as proof of an unobserved behavior.
7. **No production or compliance conclusion:** These experiments do not establish system-wide security, regulatory compliance, financial-institution suitability or production performance.

## Conclusion

The three experiments provide bounded, reproducible observations of selected Rayls Sovereign and Private Network components in local development environments.

The first demonstrates successful native-value transaction execution on a separate local EVM development chain. The second records a difference in transaction retrieval between two participant RPC interfaces, but the available environment evidence is insufficient to identify privacy as its cause. The third demonstrates selected role-gated participant administration and successful participant-status transitions in the local PNH Hub environment.

Taken together, the results provide evidence about the specific operations tested. They do not independently verify the complete Rayls institutional architecture or establish that all advertised privacy, interoperability, permissioning and settlement capabilities operate end to end.

For financial institutions evaluating permissioned EVM infrastructure, the findings reinforce the importance of distinguishing documented architecture and vendor claims from independently reproduced behavior, and of examining the environment and evidence boundaries behind every technical conclusion.
