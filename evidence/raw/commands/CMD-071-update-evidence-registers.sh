#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path("evidence/command-log.md")
p.write_text(p.read_text() + """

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
""")

p = Path("evidence/session-log.md")
p.write_text(p.read_text() + """

### Evidence preservation and closeout
Commands CMD-053 through CMD-070 updated and reviewed the Experiment 01 records, checked evidence-pair integrity, added version-control exclusions, and redacted local BLS passphrase assignments from archived outputs. Original unredacted copies are retained locally under `.local-evidence/`, which is excluded from Git. The generated `docker-compose.yaml` is also excluded because it contains local development configuration.

CMD-069 reported 61 complete script/output pairs for CMD-008 through CMD-068, zero incomplete pairs, zero Bash syntax errors, and no literal BLS passphrase in archived text outputs. CMD-070 reviewed the documentation before staging. These checks do not constitute a full secrets audit of every file; staged content must still be reviewed before commit.
""")

print("Updated command and session registers.")
PY
