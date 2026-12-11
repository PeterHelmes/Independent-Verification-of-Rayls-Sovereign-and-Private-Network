# JSON-RPC Evidence Register

## Purpose
Preserve complete JSON-RPC requests and responses used to independently
inspect Rayls Sovereign and Private Network behaviour.

## Capture Requirements
For every material RPC observation, preserve:

1. Experiment ID.
2. Capture ID.
3. Timestamp and timezone.
4. Participant or node identifier.
5. RPC endpoint identifier (redact credentials and secrets).
6. Chain ID, where available.
7. Exact JSON-RPC request.
8. Exact JSON-RPC response.
9. HTTP status and relevant headers, where available.
10. Errors, null results and timeouts.
11. Interpretation and limitations.

## Evidence Separation
- Original submission-time captures must be distinguished from later re-queries.
- Preserve raw responses without silently modifying their contents.
- Keep interpretation outside the raw evidence files.
- Never treat a null result as proof of transaction confidentiality.
- Never treat an RPC error as equivalent to a null result.
- Record unsupported methods as unsupported observations.
- Redact secrets before committing evidence.

## Capture Locations
- Experiment 01: raw/json-rpc/experiment-01/
- Experiment 02: raw/json-rpc/experiment-02/
- Experiment 03: raw/json-rpc/experiment-03/
- Experiment 04: raw/json-rpc/experiment-04/
- Experiment 05: raw/json-rpc/experiment-05/

## Register
Append each capture with its ID, method, participant, timestamp,
filename and interpretation.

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

## Experiment 02 — Participant visibility observations

The following observations are recorded from the archived command
transcripts. They are not a separately structured raw JSON-RPC capture
bundle. Individual request/response timestamps and endpoint identifiers
must not be inferred where they are not preserved in the transcripts.

| Observation | Participant A | Participant B | Interpretation |
|---|---|---|---|
| Chain ID | Not independently established in the preserved Experiment 02 RPC output | Not independently established in the preserved Experiment 02 RPC output | No participant-to-participant chain-ID comparison claimed |
| Transaction lookup | Transaction returned | `null` | Not visible through B at observation time |
| Receipt lookup | Receipt returned | `null` | Not visible through B at observation time |
| Corresponding block lookup | Block returned | `null` | Not visible through B at observation time |
| `eth_syncing` | `false` | `false` | Does not establish synchronization between participants |
| `net_peerCount` | `0` | `0` | No connected peers reported by either participant |

Transaction hash:
`0x71bfb43265647f26db93519fb418f0c3b3f2e298e2f8b8fcc29263113aca002c`

Block number: `14425` (`0x3859`).

Block hash:
`0x09f2705f766b072ab80703841af4509a5e211906912232235e8cb0cc6e4f9d06`

The observations are inconclusive regarding architectural privacy because
participant synchronization, peer connectivity and complete deployment
were not established. See `../experiments/02-participant-visibility.md`.


Chain-ID evidence qualification: `CMD-105` records `0x3039` for the
original node baseline. The `unknown-12346.json` manifest filename in
`CMD-112` is not treated as a substitute for a participant's direct
`eth_chainId` response. The Experiment 02 participant chain IDs are
therefore left unverified in this register.
