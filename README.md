# Independent Verification of Rayls Sovereign and Private Network

Independent, evidence-based research into institutional permissioned EVM infrastructure, framed around the question: **Who offers permissioned EVM networks for banks?**

This repository records a local, independently conducted investigation of Rayls Sovereign and Private Network through three experiments: EVM transaction execution, participant-specific transaction visibility, and Private Network Hub participant permissioning.

The work is intended to support a broader comparative article on institutional permissioned EVM approaches. Findings are bounded by the evidence collected in each experiment. Local development results are not evidence of production deployment, institutional readiness, regulatory compliance, or system-wide security.

## Research experiment status

| Experiment | Subject | Status |
|---|---|---|
| [01 — EVM transaction execution](experiments/01-evm-execution.md) | Execute and verify a local EVM transaction | Complete — local development evidence |
| [02 — Participant-specific transaction visibility](experiments/02-participant-visibility.md) | Compare transaction, receipt and block retrieval through two participant RPC interfaces | Concluded — participant synchronization and intended topology not established |
| [03 — Participant permissioning](experiments/03-participant-permissioning.md) | Examine participant access and permission controls | Complete — local PNH Hub permissioning evidence |

Experiment 01 demonstrates a successful native-value transaction on a separate, one-validator local development chain; it does not include Solidity contract deployment or interaction. Experiment 02 records an evidence-limited visibility result and does not establish either the presence or absence of architecture-level privacy. Experiment 03 demonstrates a role-gated participant-status administration path on the tested local PNH Hub; it does not establish network-wide or cross-institution enforcement. The investigation is limited to these three experiments.

## Evidence and research records

- [Command log](evidence/command-log.md) — command archive index and execution record.
- [Session log](evidence/session-log.md) — chronological research notes, decisions and experiment dispositions.
- [JSON-RPC evidence register](evidence/json-rpc-register.md) — recorded RPC observations.
- [Final research findings](reports/final-findings.md) — consolidated results, evidence register, limitations and conclusion.
- [Experiment reports](experiments/) — methods, results, evidence boundaries and limitations.
- [Raw command records](evidence/raw/commands/) — preserved command scripts and outputs, subject to documented numbering and pairing exceptions.

## Evidence principles

- Distinguish direct observations from interpretation and inference.
- Preserve commands, relevant outputs, transaction identifiers and limitations.
- Do not treat missing or null RPC results as proof of privacy without establishing a valid and synchronized test topology.
- Do not generalize local development observations to production systems.
- Do not claim an experiment is complete without the corresponding execution evidence.
