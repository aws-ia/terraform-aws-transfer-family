#!/bin/bash
# Runs before static tests.
# Use this to load any configuration before static test execution.
# Example: set environment variables, install additional tools.
set -euo pipefail
echo "Executing Pre-Entrypoint Helpers"

# Repo-specific, temporary: modules/transfer-server must be an exact copy of the root module
# until a breaking release removes the duplication (see the sync-transfer-server target in the
# Makefile). Fail Static Tests when the copies differ.
drift=0
for f in main.tf outputs.tf variables.tf versions.tf; do
  if ! cmp -s "$f" "modules/transfer-server/$f"; then
    echo "::error file=modules/transfer-server/$f::differs from the root $f. Run 'make sync-transfer-server' and commit."
    drift=1
  fi
done
exit "$drift"
