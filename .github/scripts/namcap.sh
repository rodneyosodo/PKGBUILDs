#!/usr/bin/env bash
# Run namcap with a Python that can import it. namcap's launcher uses `/usr/bin/env python3`, which can resolve to a
# pyenv or otherwise separate Python that does not have the module installed.
set -euo pipefail

for py in python3 /usr/bin/python3; do
  if command -v "$py" >/dev/null 2>&1 && "$py" -m namcap --version >/dev/null 2>&1; then
    exec "$py" -m namcap "$@"
  fi
done

if command -v namcap >/dev/null 2>&1 && namcap --version >/dev/null 2>&1; then
  exec namcap "$@"
fi

echo "warning: namcap is not usable (pacman -S namcap); skipping lint" >&2
exit 0
