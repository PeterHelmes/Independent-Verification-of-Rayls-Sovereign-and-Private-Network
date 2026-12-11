# Raw Command Output Archive

Preserve the actual terminal output for every material command.

Naming convention:
CMD-001-baseline-environment.txt
CMD-002-repository-docker-inspection.txt
CMD-003-git-identity.txt

Requirements:
- Preserve original output, including errors and warnings.
- Do not silently edit or summarise raw output.
- Redact credentials, tokens, private keys and secret URLs.
- Link each file to its entry in evidence/command-log.md.
- Keep interpretation in the command log, not in raw output files.


## Experiment 03 records

- CMD-122: PNH role membership query.
- CMD-123: grant PRIVATE_NETWORK_OPERATOR to the second local development account.
- CMD-124: submit and verify the two participant-status transactions.
- CMD-125: inspect both transaction receipts.

Each command has a paired `.txt` output record. The outputs are transcribed
from the recorded terminal results; exact original wall-clock times were
not retained. The command scripts require locally supplied Anvil
development keys through environment variables; no private-key literals
are intentionally stored in these scripts.

The original complete command invocations for the unauthorized,
administrator and post-grant static-call simulations were not available
for archival. Their recorded outcomes are documented in
`evidence/raw/json-rpc/experiment-03/observations.md`; no reconstructed
scripts are represented as original executions.
