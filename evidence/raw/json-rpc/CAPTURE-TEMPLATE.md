# JSON-RPC Capture Template

Create a separate capture file for each material request/response pair.

## Capture metadata
- Capture ID:
- Experiment:
- Timestamp (UTC, with timezone):
- Participant/node:
- Endpoint identifier (no credentials):
- Chain ID:
- Capture type: submission-time / contemporaneous query / later re-query
- HTTP status:
- Relevant response headers:

## Request
Preserve the exact JSON-RPC request, including jsonrpc version,
method, params and request ID.

## Response
Preserve the exact response, including result, error object and request ID.
Do not remove null results or errors.

## Interpretation
- Direct observation:
- What this establishes:
- What this does not establish:
- Related transaction/block identifiers:
- Related evidence files:
