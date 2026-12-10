#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path("evidence/command-log.md")
p.write_text(p.read_text() + """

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
""")

p = Path("evidence/session-log.md")
p.write_text(p.read_text() + """

### Final pre-staging review
CMD-071 through CMD-078 completed the evidence-register update, Git scope review, sensitive-assignment identification and redaction, and archive integrity checks. Four archived Docker command scripts were sanitized by replacing the local BLS passphrase assignment value with a placeholder. CMD-077 reported no matching literal assignment in the scanned command scripts and text outputs, complete script/output pairs for CMD-008 through CMD-076, and zero Bash syntax errors across 70 scripts. CMD-078 confirmed the register endings and Experiment 01 limitations were intact and `git diff --check` passed.

The audit is limited to its documented file scope and patterns. The repository has not yet been staged or committed; staged content still requires a final review.
""")

print("Updated command and session registers through CMD-078.")
PY
