**Languages:** **English** | [Русский](i18n/README.ru.md)

# Codex Development Orchestrator

**Stop paying senior-architect rates for bricklaying: `Sol` (Senior Blueprint) → `Luna` (Fast Build) → Fresh `Sol` (Full Inspection).**

---

## Why Solo-Model Coding Breaks Down

Asking one model to plan, code, and inspect everything in one long session hits the same predictable traps:

1. **Paying architect rates for bricklaying (`20×` token gap):** `Luna` tokens cost **20× less** than `Sol` (`$0.10/$0.50` vs `$2.00/$10.00` per 1M input/output; `10×` less cached). Running everything on `Sol` burns quota on routine edits; running everything on `Luna` means skipping the architect.
2. **Demolition without a blueprint:** Jumping straight into code without a senior spec invites rework, missed edge cases, and drifting interfaces.
3. **Tired-eyes review & patch-only checks:** By the end of a long coding session, tool logs and dead ends crowd out the original requirements, and fixes often get checked in isolation—like inspecting one patched wall instead of the whole apartment.
4. **Messy Git commits:** Unrelated local work gets swept into a commit, or untested edits get pushed prematurely.

**Codex Development Orchestrator** pairs senior planning and fresh-eyes full inspection with fast, low-cost coding—keeping pure copy tweaks instant unless full orchestration is requested.

---

## How It Works

Your main chat acts as the orchestrator (running whatever model you selected) and drives a strict four-stage loop:

```mermaid
flowchart TD
    S1["1. Sol (Senior, xhigh): Blueprint & Criteria"] --> L1["2. Luna (Builder, xhigh): Implement & Checks"]
    L1 --> S2["3. Fresh Sol (Senior, xhigh): Fresh-Eyes Full Audit"]
    S2 -->|"Actionable findings"| L1
    S2 -->|"Explicit ACCEPT"| L2["4. Luna (Builder, xhigh): Scoped Commit"]
```

1. **Blueprint & Criteria (`Sol` — Senior Architect, `xhigh`):** Inspects project instructions and relevant code, then defines a concrete code-level brief and verifiable acceptance criteria before any edit (surfacing missing product decisions rather than guessing). **Strictly read-only—Sol never edits files.**
2. **Implementation (`Luna` — Fast Builder, `xhigh`):** Implements the brief without committing (directly if the current session is already `Luna`), and runs tests or checks when requested by the user or mandated by project instructions.
3. **Fresh-Eyes Full Audit (Fresh `Sol` — Senior Inspector, `xhigh`):** A **brand-new** `Sol` instance—with a clean context free of implementation noise—audits the **entire task** against the original brief, acceptance criteria, and check results (not just the latest fix). Actionable findings go back to `Luna`, followed by another fresh `Sol` audit until `Sol` gives an explicit full `ACCEPT`.
4. **Clean Local Commit (`Luna` — Fast Builder, `xhigh`):** Only after explicit full `ACCEPT` does `Luna` commit strictly that task's changes following repository conventions—never pushing automatically and never sweeping in unrelated files.

---

## Built-In Guardrails

| Scenario | What the Orchestrator Does |
| :--- | :--- |
| **Pure copy or formatting tweak** (`typos, wording, whitespace, display_name / short_description` with zero behavioral, interface, layout, or instruction impact) | **Fast-path bypass (unless explicitly requested):** applies the edit directly without spinning up Sol/Luna; never bypasses on perceived simplicity alone. |
| **Consultation or review-only prompt** | **Skips orchestration:** answers or reviews directly without unnecessary workflow ceremony. |
| **Folder is not a Git repository** | **Hard stop before edits:** pauses and asks whether to initialize Git or point to an existing repo—never edits unversioned code or runs `git init` automatically. |
| **Dirty working tree with unrelated edits** | **Preserves unowned work:** inspects `git status` and diffs before editing, keeps unrelated changes intact, and verifies the index stages only this task's files before committing. |
| **Missing `.env.agents` models or unavailable delegation tool** | **Transparent blocker:** reports the constraint and asks to refresh `.env.agents` rather than silently substituting models or skipping the fresh-Sol audit. |

---

## Installation & Requirements

Ask **Codex**:

> Install the skill from `https://github.com/dmatora/agent-skills/tree/main/skills/codex-dev-orchestrator`

This installs `codex-dev-orchestrator` into `${CODEX_HOME:-~/.codex}/skills/codex-dev-orchestrator` (or clone the repo and run `./install.sh` from the [repository root](../../README.md) for a symlink).

- **Model configuration (`.env.agents`):** During project initialization, inspect available models and save the latest `Sol` and `Luna` IDs as `SOL_MODEL` and `LUNA_MODEL` in `.env.agents`. Each session reads those saved IDs at chat start (matching them to configured `xhigh` launch profiles if your runtime uses profiles).

---

## Canonical Agent Specifications

To keep context-window token usage minimal during execution, the machine-facing instructions are kept compact and separate from this guide:

- [`SKILL.md`](SKILL.md) — Activation boundaries, bypass rules, and core routing ([Russian reference translation](i18n/SKILL.ru.md)).
- [`references/workflow.md`](references/workflow.md) — Detailed rules for Git safety, `.env.agents` model lookup, and the execution loop ([Russian reference translation](i18n/workflow.ru.md)).
