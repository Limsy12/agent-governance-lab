$event = [Console]::In.ReadToEnd() | ConvertFrom-Json
$toolArgs = "$($event.toolArgs)"
if ($toolArgs -match 'rm -rf|Remove-Item.*-Recurse|sudo ') {
  @{ permissionDecision = "deny"; permissionDecisionReason = "Blocked by policy: destructive_operation_detected" } | ConvertTo-Json -Compress
}