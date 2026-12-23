# Docs (low risk)

## Usage
This lab has four main workflows:
- **CI Validation**: runs checks and uploads a ci-report artifact on every PR and push to main.
- **PR Gates**: required checks; plan-gate needs a filled plan and a risk level, merge-validation catches conflicts.
- **multi-agent-orchestration**: run it from the Actions tab; two jobs run in parallel and plan_merger combines them into plan.json.
- **agent-plan-apply**: run it from the Actions tab and pick a risk; low applies automatically, anything else waits for production approval.

## Troubleshooting
- If **CI Validation** fails, check that every `README.md` begins with an `# ` heading and inspect the `ci-report` artifact.
- If **PR Gates** fails, confirm the PR body contains `## Plan`, a non-empty numbered plan item, and `Risk: low|medium|high|critical`.
- If **multi-agent-orchestration** output is unclear, inspect the `spec`, `risk`, and merged `plan` artifacts from the Actions tab.
- For **agent-plan-apply**, low-risk plans apply automatically; other risk levels require production approval.
- If **Security Validation** fails, after a successful CI run inspect the reported secret-like string and remove or safely handle any real secret.


## Security
- **Push protection** blocks pushes that contain recognised secrets.
- **Dependabot alerts** warn when a dependency has a known vulnerability.
- **CodeQL** scans the code and workflows for security issues.