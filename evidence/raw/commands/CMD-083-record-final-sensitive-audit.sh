#!/usr/bin/env bash
python3 - <<'PY'
from pathlib import Path

p = Path("evidence/command-log.md")
p.write_text(p.read_text() + """

### Final sensitive-pattern audit
- CMD-080 reviewed the working-tree candidates and ignored local files. Its scan identified two literal-token references in CMD-075's inspection script.
- CMD-081 rewrote CMD-075 to construct the search token from separate string fragments.
- CMD-082 verified CMD-075 syntax, found zero matching literal assignments in the scanned command archive scripts and text outputs, and reported zero syntax errors across 75 archived shell scripts.

The CMD-080 through CMD-082 checks are limited to their documented command archive scope and matching pattern. They do not constitute a comprehensive repository-wide secrets audit.
""")

p = Path("evidence/session-log.md")
p.write_text(p.read_text() + """

### Final sensitive-pattern audit
CMD-080 through CMD-082 completed the final command-archive review. CMD-075 was rewritten to avoid embedding the complete sensitive assignment token. CMD-082 reported zero matches for the scanned assignment pattern and zero Bash syntax errors across 75 archived scripts. This remains a scoped check, not a comprehensive repository-wide secrets audit. Staging and commit review remain outstanding.
""")

print("Updated evidence registers through CMD-082.")
PY
