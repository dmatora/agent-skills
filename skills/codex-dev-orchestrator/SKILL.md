---
name: codex-dev-orchestrator
description: "Use for code, UI, test, spec, or workflow changes (bugs, features, refactors, multi-step work). Skip consultations and review-only requests. Bypass only for pure copy or formatting edits (typos, wording, whitespace, display_name/short_description) that leave behavior, interfaces, layout, and instructions untouched—and never when this skill is explicitly requested."
---

# Codex Development Orchestrator

Apply pure copy or formatting edits directly without Sol/Luna, unless this skill was explicitly requested. Run the full loop for all other changes, regardless of perceived simplicity.

The main orchestrator uses the model selected by the user. Delegate analysis and audit to `Sol` (`xhigh`) and implementation/fixes to `Luna` (`xhigh`) using the model IDs stored in `.env.agents` (`SOL_MODEL`, `LUNA_MODEL`). During project initialization, inspect available models and save the latest `Sol` and `Luna` IDs to `.env.agents`; read those saved values when starting a chat without re-querying the model list. If `.env.agents` lacks them or a saved model is unavailable, report a blocker rather than silently substituting another model.

Before edits or implementation delegation, verify the target project is a Git repository. If not, stop and ask whether to initialize one or use an existing repository; do not edit code or delegate implementation without Git.

Follow the `Sol → Luna → Fresh Sol` loop. Sol defines code scope and acceptance criteria; Luna implements without committing (directly if the current session is already Luna); a fresh Sol instance audits the whole task against the criteria until explicit full `ACCEPT`; only then does Luna commit locally.

For execution details and Git hygiene, follow [references/workflow.md](references/workflow.md). If a required model or delegation tool is unavailable, report the blocker; do not silently substitute models or skip fresh-Sol audit.
