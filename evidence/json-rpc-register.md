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
