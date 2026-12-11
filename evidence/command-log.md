# Command and Output Register

This is the chronological register of commands executed during the investigation.

For every command, record:
- Entry ID and date/time (UTC where available).
- Purpose and hypothesis.
- Read-only or modifying classification.
- Exact command executed.
- Expected output.
- Actual output or path to preserved raw output.
- Interpretation and errors.
- Result and next action.

Never omit failed commands. Redact secrets before preserving output.

## Initial Baseline Commands

### CMD-001 — Environment inspection
Purpose: Identify the initial Codespace operating system, installed tools, Git state and repository contents.
Classification: Read-only.
Command: Initial environment inspection command supplied and executed on 2026-12-09.
Output: See `../research/environment.md` for the observed results.
Result: Completed.

### CMD-002 — Repository and Docker inspection
Purpose: Verify repository identity, latest commit, README, Docker daemon and running containers.
Classification: Read-only.
Command: Repository identity and Docker inspection command supplied and executed on 2026-12-09.
Output: Origin was `https://github.com/PeterHelmes/Independent-Verification-of-Rayls-Sovereign-and-Private-Network`; latest commit was `8ac603e98d8699b1389d4745f331fdc3567644d`; Docker reported zero containers and zero running containers; working tree was clean.
Result: Completed.

### CMD-003 — Git identity verification
Purpose: Verify Git author configuration, repository remote, branch and working tree.
Classification: Read-only.
Command: Git user configuration and remote confirmation command supplied and executed on 2026-12-09.
Output: Git username `PeterHelmes`; configured email `valuesm.ith100@gmail.com`; origin points to the official PeterHelmes repository; branch `main`; working tree clean.
Result: Completed.

## Subsequent Commands
Append each new command as CMD-004, CMD-005, and so on.

### CMD-004 — Documentation structure creation
Purpose: Create the initial research, experiment, evidence and report files.
Classification: Modifying.
Date: 2026-12-09.
Result: All initial files were verified in the repository.
Raw output: Creation output was not separately archived at execution time.
Note: The created files were verified by a subsequent filesystem listing.

### CMD-005 — JSON-RPC evidence structure
Purpose: Establish a JSON-RPC register and per-experiment raw capture directories.
Classification: Modifying.
Date: 2026-12-09.
Result: Register and all five experiment directories verified.
Raw output: Creation output was not separately archived at execution time.
Note: The later verification confirmed the register contents and directory names.

### CMD-006 — Documentation and JSON-RPC verification
Purpose: Verify the RPC register, five raw capture directories, documentation files and Git status.
Classification: Read-only.
Date: 2026-12-09.
Result: Register and directories exist; documentation files are present; files remain untracked.
Raw output: `raw/commands/CMD-006-documentation-verification.txt`.

### Baseline output provenance note
The files CMD-001 through CMD-003 contain the terminal outputs pasted by the researcher into this conversation. They are transcript-preserved records, not independently recaptured terminal sessions. CMD-004 and CMD-005 creation output was not preserved verbatim because the pasted terminal text was corrupted/truncated. Their resulting files and directories were subsequently verified. CMD-006 is a verification summary, not a verbatim terminal transcript.

### CMD-007 — Documentation evidence archive
Purpose: Preserve available baseline terminal outputs and document their provenance.
Classification: Modifying.
Date: 2026-12-09.
Output: `raw/commands/CMD-001-baseline-environment.txt`, `CMD-002-repository-docker-inspection.txt`, `CMD-003-git-identity.txt`, and `CMD-007-documentation-verification.txt`.
Result: Transcript-provided baseline outputs archived; unavailable creation output explicitly disclosed.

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


### Evidence closeout and staging preparation
- CMD-053 updated the Experiment 01, session, RPC and command records with the native transfer findings.
- CMD-054 reviewed those documentation changes and checked for terminal-paste corruption.
- CMD-055 and CMD-056 reviewed the generated Compose configuration and identified a local BLS passphrase assignment. The generated Compose file is excluded from version control.
- CMD-057 created the initial `.gitignore`; CMD-058 verified its contents and script syntax.
- CMD-059 added an exception for archived command logs.
- CMD-060 checked command/output pairs CMD-008 through CMD-059; no incomplete pairs were reported.
- CMD-061 identified passphrase assignments in archived outputs. CMD-062 preserved original copies locally and attempted redaction.
- CMD-063 and CMD-064 corrected the redaction of YAML and line-number-prefixed output.
- CMD-065 narrowed ignore rules to avoid accidentally excluding evidence filenames.
- CMD-066 audited CMD-008 through CMD-065 for pair completeness and shell syntax. It detected a remaining literal in a diagnostic output.
- CMD-067 located the diagnostic references; CMD-068 redacted them.
- CMD-069 verified CMD-008 through CMD-068: 61 complete pairs, no shell syntax errors, and no literal BLS passphrase in archived text outputs. It also checked the Compose and local-backup exclusions.
- CMD-070 reviewed the command log, session log and Experiment 01 documentation before staging.

The original unredacted copies created during CMD-062 are retained in the ignored local-only `.local-evidence/` directory. They are not part of the public evidence archive. The archived text outputs contain redacted passphrase assignments.


### Final audit and redaction
- CMD-071 updated the command and session registers through CMD-070.
- CMD-072 reviewed the working-tree scope: four modified tracked files, 131 command archive files at that point, and confirmed that the generated Compose file and local backup directory were ignored.
- CMD-073 audited staging candidates and identified four command scripts containing a literal local BLS passphrase assignment. It also identified historical archive pairing exceptions and an additional CMD-022 runtime log.
- CMD-074 classified the four script matches as executable environment-variable assignments; matches in CMD-062 were references used by redaction logic.
- CMD-075 inspected the affected command contexts without exposing the passphrase.
- CMD-076 replaced the four literal values with a redaction placeholder in the archived scripts.
- CMD-077 found no matching literal assignment in the scanned command scripts and text outputs, verified the four redacted scripts, confirmed complete CMD-008 through CMD-076 script/output pairs, and reported zero Bash syntax errors across 70 scripts.
- CMD-078 reviewed the command and session register endings, Experiment 01 limitations, Git status and whitespace integrity.

These checks are scoped to the files and patterns described in the individual audit commands. They do not constitute a comprehensive secrets audit of the entire repository.


### Final sensitive-pattern audit
- CMD-080 reviewed the working-tree candidates and ignored local files. Its scan identified two literal-token references in CMD-075's inspection script.
- CMD-081 rewrote CMD-075 to construct the search token from separate string fragments.
- CMD-082 verified CMD-075 syntax, found zero matching literal assignments in the scanned command archive scripts and text outputs, and reported zero syntax errors across 75 archived shell scripts.

The CMD-080 through CMD-082 checks are limited to their documented command archive scope and matching pattern. They do not constitute a comprehensive repository-wide secrets audit.

## Experiment 02 — Participant visibility investigation

The following archived records document the Experiment 02 setup, execution,
inspection and closeout activity:

- CMD-101: focused final check.
- CMD-102–CMD-104: readiness, existing stack and Compose topology inspection.
- CMD-105: original node baseline.
- CMD-106–CMD-107: original node stop and isolated-stack readiness check.
- CMD-108: Experiment 02 initialization.
- CMD-110: Experiment 02 start output; no matching script is archived.
- CMD-112–CMD-113: deployment failure and public-chain configuration inspection.
- CMD-114–CMD-120: state, recovery, Compose, file-location and environment inspections.
- CMD-121: Compose regeneration attempt.

CMD-109 and CMD-111 are not present in the supplied archive listing.
CMD-110 has an output file but no matching script. These gaps are retained
as archive limitations rather than reconstructed.

CMD-112 records successful partial deployment followed by Batch 2 failure
because `PUBLIC_CHAIN_ID` was not set. The deployment process exited with
code 3. This did not establish a complete participant deployment.

Experiment 02 was concluded with an evidence-limited finding. Its report records the observed
transaction and RPC results, environment limitations and claim boundary.
No further recovery or deployment is part of this experiment.


## Experiment 03 — Private Network Participant Permissioning

### CMD-122 — Query PNH role membership
Purpose: Inspect registered PNH roles and the deployment signer's role membership.
Classification: Read-only.
Command: `evidence/raw/commands/CMD-122-query-pnh-roles.sh`.
Output: `evidence/raw/commands/CMD-122-query-pnh-roles.txt`.
Result: Deployment signer held ADMIN_ROLE (ID 0), but not the listed business roles.

### CMD-123 — Grant PRIVATE_NETWORK_OPERATOR
Purpose: Grant the participant-management business role to the second local development account.
Classification: Modifying — PNH Hub access-control state.
Command: `evidence/raw/commands/CMD-123-grant-private-network-operator.sh`.
Output: `evidence/raw/commands/CMD-123-grant-private-network-operator.txt`.
Result: Grant transaction `0xfe3f8cd4d77dd601a99f7a36a2472f6f5ac63ce1fcc1e65606394e4233c6849d`; role membership verified true, execution delay zero seconds.

### CMD-124 — Submit participant-status transitions
Purpose: Change participant 12345 from ACTIVE to INACTIVE and restore it to ACTIVE, verifying state after each transaction.
Classification: Modifying — two PNH Hub transactions.
Command: `evidence/raw/commands/CMD-124-submit-participant-status-transitions.sh`.
Output: `evidence/raw/commands/CMD-124-submit-participant-status-transitions.txt`.
Result: Both transactions confirmed; blocks 6507 and 6511; final status ACTIVE (1).

### CMD-125 — Inspect participant-status receipts
Purpose: Retrieve both transaction receipts and inspect logs emitted by the ParticipantStorageV1 proxy.
Classification: Read-only.
Command: `evidence/raw/commands/CMD-125-inspect-participant-status-receipts.sh`.
Output: `evidence/raw/commands/CMD-125-inspect-participant-status-receipts.txt`.
Result: Both receipts had status 1 and gas used 225324. No ParticipantStorageV1 proxy event was decoded by the supplied ABI inspection.

### Additional Experiment 03 observations and archive qualifications

- An unauthorized static call reverted with `RaylsAccessManaged__Unauthorized(address)`.
- The deployment administrator's static call succeeded.
- After the business-role grant, the recipient's static call succeeded.
- These static-call outcomes are documented in `evidence/raw/json-rpc/experiment-03/observations.md`. Their complete original command invocations were not available for archival and have not been reconstructed.
- A malformed private-key input during an earlier role-grant attempt produced Hardhat HH8 account-validation errors before task execution. The corrected invocation is archived as CMD-123. The complete failed invocation was not retained in the available record.
- The command output files are transcriptions of the recorded terminal results. Original execution timestamps were not retained.

Experiment 03 is complete for the tested local PNH Hub permissioning scope.
The result does not establish permission enforcement on both private nodes,
cross-institution messaging, or production deployment behavior.
