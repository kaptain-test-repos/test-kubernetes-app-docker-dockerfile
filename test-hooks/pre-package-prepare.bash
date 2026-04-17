#!/usr/bin/env bash
set -euo pipefail
errors=0
assert_set() { if [[ -z "${!1:-}" ]]; then echo "FAIL: $1 should be set" >&2; ((errors++)); fi; }
assert_set VERSION
assert_set DOCKER_TAG
assert_set DOCKER_IMAGE_NAME
assert_set PROJECT_NAME
assert_set IS_RELEASE

# Inject additional tokens for second substitution pass
if [[ -n "${CONFIG_SUB_PATH:-}" ]]; then
  echo "injected-by-hook" > "${CONFIG_SUB_PATH}/HookInjectedToken"
  echo "Injected HookInjectedToken into ${CONFIG_SUB_PATH}"
fi

if [[ "$errors" -gt 0 ]]; then echo "FAILED: $errors assertion(s) in prePackagePrepare" >&2; exit 1; fi
echo "PASSED: prePackagePrepare validation"
