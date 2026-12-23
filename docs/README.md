# Docs (low risk)

## Usage
This lab has four main workflows:
- **CI Validation**: runs checks and uploads a ci-report artifact on every PR and push to main.
- **PR Gates**: required checks; plan-gate needs a filled plan and a risk level, merge-validation catches conflicts.
- **multi-agent-orchestration**: run it from the Actions tab; two jobs run in parallel and plan_merger combines them into plan.json.
- **agent-plan-apply**: run it from the Actions tab and pick a risk; low applies automatically, anything else waits for production approval.