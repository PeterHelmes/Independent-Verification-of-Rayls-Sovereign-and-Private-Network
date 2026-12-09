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
