#!/usr/bin/env bash
cat > .gitignore <<'RULES'
# Local secrets and environment files
.env
.env.*
!.env.example
*.pem
*.key
*secret*
*credentials*

# Local runtime data
data/
datadir/
node-data/
*.log

# JavaScript dependencies
node_modules/

# Foundry build output
out/
cache/
broadcast/

# Local tooling
.DS_Store
RULES

printf '%s\n' "Created .gitignore."
git check-ignore -v .env .env.local node_modules/ out/ cache/
printf '\n%s\n' "Evidence archive remains unignored:"
git check-ignore evidence/raw/commands/CMD-056-compose-secret-review.txt || true
