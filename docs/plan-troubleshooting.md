# Troubleshooting section plan

## Steps
1. Update `docs/README.md` by adding a short `## Troubleshooting` section immediately after the existing `## Usage` content.
2. Keep the section as concise Markdown bullets consistent with the current documentation style. Cover the repository’s documented failure points:
   - If CI Validation fails, check that every `README.md` begins with an `# ` heading and inspect the `ci-report` artifact.
   - If PR Gates fails, confirm the PR body contains `## Plan`, a non-empty numbered plan item, and `Risk: low|medium|high|critical`.
   - If orchestration output is unclear, inspect the `spec`, `risk`, and merged `plan` artifacts from the Actions tab.
   - For `agent-plan-apply`, remember that low-risk plans apply automatically while other risk levels require production approval.
   - If Security Validation fails, inspect the reported secret-like string after a successful CI run and remove or safely handle any real secret.
3. Use the workflow names and artifact names exactly as documented in `.github/workflows/`, avoid adding operational claims not supported by the repository, and preserve the existing heading and bullet conventions.
4. Keep the implementation limited to the documentation change; do not modify workflows, source files, or other README files.

## Files to change
- `docs/README.md` — add the Troubleshooting section after `## Usage`.
- `docs/plan-troubleshooting.md` — this plan file only; no other files are in scope.

## Risk
**Risk: low** — this is a small, reversible documentation-only change with no workflow or runtime behavior changes.

## Validation
1. Review the rendered Markdown and confirm the new section is placed after Usage, remains short, and has clear bullets.
2. Verify all workflow and artifact names in the bullets against the existing workflow files, including the exact PR-gate markers and risk values.
3. Run the repository’s CI heading check (or equivalent local check) and confirm all `README.md` files still begin with `# `.
4. Confirm the diff contains only the intended addition to `docs/README.md` plus this plan file, with no changes under `.github/`, `infra/`, or `security/`.
