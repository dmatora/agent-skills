# Workflow reference

The main dialogue uses the model selected by the user. Delegate analysis and audit to `Sol` (`xhigh`) and implementation/fixes to `Luna` (`xhigh`) via `SOL_MODEL` and `LUNA_MODEL` read from `.env.agents` at chat start (saved during project initialization; if missing or unavailable, report a blocker and refresh `.env.agents` instead of substituting silently). If your delegation tool uses launch profiles/settings, match the saved model to its configured profile (`xhigh`) without changing the model.

## Git safety

- **Require Git:** Before edits or implementation delegation, verify the target project is a Git repository. If not, pause and ask whether to initialize one or use an existing repository; do not work without Git or run `git init` automatically.
- **Preserve dirty working trees:** Inspect `git status` and relevant diffs before editing. Preserve unrelated uncommitted changes—never discard, overwrite, or commit them with this task. If overlapping uncommitted edits make the baseline unsafe, stop and ask the user how to proceed.
- **Stage cleanly:** Immediately before committing, verify the index contains only this task's changes.

## Execution loop

1. **Technical brief (`Sol`):** Inspect relevant project instructions and code, then define a concrete code-level brief and verifiable acceptance criteria (surfacing any missing product decisions rather than guessing). `Sol` never edits files.
2. **Implementation (`Luna`):** Implement the brief without committing (directly if the current session is already `Luna`). Run tests and checks only when requested by the user or mandated by project instructions, with stricter user or environment rules taking precedence.
3. **Cold full-task audit (fresh `Sol`):** A brand-new `Sol` instance—with no shared implementation context—audits the entire task against the original brief, all acceptance criteria, and check results, not just the latest fix. Pass actionable findings back to `Luna` and repeat with a fresh `Sol` audit after fixes until `Sol` gives an explicit full `ACCEPT`.
4. **Scoped commit (`Luna`):** Only after explicit full `ACCEPT`, commit strictly this task's changes following repository conventions. Never include unrelated changes and never push automatically.
