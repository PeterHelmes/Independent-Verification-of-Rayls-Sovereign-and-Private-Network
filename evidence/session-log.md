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
