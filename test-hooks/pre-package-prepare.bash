#!/usr/bin/env bash
set -euo pipefail
errors=0
assert_set() { if [[ -z "${!1:-}" ]]; then echo "FAIL: $1 should be set" >&2; errors=$((errors + 1)); fi; }
assert_set VERSION
assert_set DOCKER_TAG
assert_set DOCKER_IMAGE_NAME
assert_set PROJECT_NAME
assert_set IS_RELEASE

# Inject additional tokens for second substitution pass. Write to the
# manifests-side config dir (output), never to the user's src dir.
if [[ -n "${MANIFESTS_CONFIG_SUB_PATH:-}" ]]; then
  mkdir -p "${MANIFESTS_CONFIG_SUB_PATH}"
  echo "injected-by-hook" > "${MANIFESTS_CONFIG_SUB_PATH}/HookInjectedToken"
  echo "Injected HookInjectedToken into ${MANIFESTS_CONFIG_SUB_PATH}"
fi

if [[ "$errors" -gt 0 ]]; then echo "FAILED: $errors assertion(s) in prePackagePrepare" >&2; exit 1; fi
echo "PASSED: prePackagePrepare validation"
