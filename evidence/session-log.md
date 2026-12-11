# Research Session Log

Chronological record of milestones, decisions, errors, corrections and interpretations.

## 2026-12-09 — Session 001: Initial Codespace Baseline

### Repository decision
The official project repository is:
https://github.com/PeterHelmes/Independent-Verification-of-Rayls-Sovereign-and-Private-Network

The previous repository under Abasiekemeobot200 is superseded. All current project work must be maintained in the PeterHelmes repository.

### Environment
Initial Codespace inspection completed successfully.
Ubuntu 24.04.5 LTS; Docker daemon accessible; no running containers.
See `../research/environment.md`.

### Git
Branch: main.
Initial commit: 8ac603e98d8699b1389d4745f331fdc3567644d.
Working tree was clean at baseline.

### Decisions
- Preserve all commands and outputs.
- Keep raw evidence separate from interpretation.
- Use one command at a time.
- Avoid unnecessary installations, deployments and destructive changes.
- Do not expose secrets.

### Current status
Initial environment and repository checks completed.
No Rayls tooling installed.
No Docker containers started.
No contracts deployed.

### Next milestone
Establish the documentation structure and then inspect the official Rayls tooling and setup requirements before making environment changes.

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


### Evidence preservation and closeout
Commands CMD-053 through CMD-070 updated and reviewed the Experiment 01 records, checked evidence-pair integrity, added version-control exclusions, and redacted local BLS passphrase assignments from archived outputs. Original unredacted copies are retained locally under `.local-evidence/`, which is excluded from Git. The generated `docker-compose.yaml` is also excluded because it contains local development configuration.

CMD-069 reported 61 complete script/output pairs for CMD-008 through CMD-068, zero incomplete pairs, zero Bash syntax errors, and no literal BLS passphrase in archived text outputs. CMD-070 reviewed the documentation before staging. These checks do not constitute a full secrets audit of every file; staged content must still be reviewed before commit.


### Final pre-staging review
CMD-071 through CMD-078 completed the evidence-register update, Git scope review, sensitive-assignment identification and redaction, and archive integrity checks. Four archived Docker command scripts were sanitized by replacing the local BLS passphrase assignment value with a placeholder. CMD-077 reported no matching literal assignment in the scanned command scripts and text outputs, complete script/output pairs for CMD-008 through CMD-076, and zero Bash syntax errors across 70 scripts. CMD-078 confirmed the register endings and Experiment 01 limitations were intact and `git diff --check` passed.

The audit is limited to its documented file scope and patterns. The repository has not yet been staged or committed; staged content still requires a final review.


### Final sensitive-pattern audit
CMD-080 through CMD-082 completed the final command-archive review. CMD-075 was rewritten to avoid embedding the complete sensitive assignment token. CMD-082 reported zero matches for the scanned assignment pattern and zero Bash syntax errors across 75 archived scripts. This remains a scoped check, not a comprehensive repository-wide secrets audit. Staging and commit review remain outstanding.

## 2026-12-10 — Session 003: Participant visibility investigation

### Objective and execution
Experiment 02 compared transaction, receipt and block retrieval through
Participant A and Participant B RPC interfaces. A 1 wei transaction was
successfully executed on Participant A. Participant A returned the
transaction, receipt and containing block. Participant B returned null
for the transaction, receipt and corresponding block queries.

### Environment limitations
The preserved CMD-108 initialization transcript records a host RPC port
conflict on `127.0.0.1:8545`, followed by a failed stack-start attempt.
CMD-105 records chain ID `0x3039` for the original single-node baseline;
it does not establish either Experiment 02 participant's chain ID. The
preserved Experiment 02 evidence does not establish participant chain IDs
or genesis-file hashes. Both nodes reported zero peers. Participant B was
substantially behind Participant A and its logs recorded consensus/
execution lag, failed gossip publication and isolation. The contracts
deployment stopped during Batch 2 with `PUBLIC_CHAIN_ID not set`.

### Disposition
Cross-participant transaction visibility was not demonstrated. The result
does not prove privacy or the absence of architectural privacy. The
environment was not shown to be synchronized or fully operational.
Experiment 02 is concluded with an evidence-limited finding at this boundary. No
further recovery work is planned.

### Evidence preservation
Experiment 02 command records CMD-101 through CMD-121 are present with
documented numbering and pairing exceptions in the command archive.
The Experiment 02 report is recorded in
`experiments/02-participant-visibility.md`. RPC observations are based on
archived command transcripts; a separately structured raw JSON-RPC
capture bundle was not established.


## 2026-12-11 — Experiment 03 permissioning execution and closeout

Experiment 03 was executed against the local PNH Hub. The role query
identified ADMIN_ROLE and the business-role hierarchy. The deployment
administrator granted PRIVATE_NETWORK_OPERATOR to a second local
development account, and the role grant was verified on-chain.

An unauthorized static call to ParticipantStorageV1.updateStatus reverted
with `RaylsAccessManaged__Unauthorized(address)`. Static calls by the
administrator and the granted business-role account succeeded without
changing state.

The granted account then submitted two state-changing transactions for
participant chain ID 12345: ACTIVE → INACTIVE at block 6507, followed by
INACTIVE → ACTIVE at block 6511. Both receipts reported success, each
used 225324 gas, and subsequent state reads verified the requested status.
The participant was restored to ACTIVE.

Full transaction hashes, block hashes, contract addresses, role IDs,
participant baseline, receipt observations and limitations are recorded
in `experiments/03-participant-permissioning.md` and
`evidence/raw/json-rpc/experiment-03/observations.md`.

CMD-122 through CMD-125 preserve four recoverable command invocations
and their recorded outputs. The original complete invocations for three
static-call checks and the malformed initial role-grant attempt were not
available in the retained record; those gaps are explicitly disclosed.
No commands or files from Experiment 02 were modified.

Disposition: Experiment 03 complete for local PNH Hub permissioning.
No conclusion is made about enforcement across both private nodes,
cross-institution messaging, or production deployments.
