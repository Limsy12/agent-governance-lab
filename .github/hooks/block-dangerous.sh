#!/usr/bin/env bash
input=$(cat)
if echo "$input" | grep -Eq 'rm -rf|sudo '; then
  echo '{"permissionDecision":"deny","permissionDecisionReason":"Blocked by policy: destructive_operation_detected"}'
fi