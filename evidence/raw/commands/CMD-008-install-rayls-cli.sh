#!/usr/bin/env bash

printf '\n=== RAYLS CLI INSTALLATION ===\n'
mkdir -p "$HOME/.local/bin" || exit 1

curl -fL --retry 2 --connect-timeout 15 --max-time 180 \
  https://cli.rayls.com/rayls-linux-amd64 \
  -o "$HOME/.local/bin/rayls" || exit 1

chmod 0755 "$HOME/.local/bin/rayls" || exit 1

printf '\n=== BINARY IDENTIFICATION ===\n'
file "$HOME/.local/bin/rayls"

printf '\n=== LOCAL SHA256 FINGERPRINT ===\n'
sha256sum "$HOME/.local/bin/rayls"

printf '\n=== CLI VERSION ===\n'
"$HOME/.local/bin/rayls" version
