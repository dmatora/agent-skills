**Languages:** **English** | [Русский](i18n/README.ru.md)

# Codex Development Orchestrator

**Turn Codex from a solo coder that grades its own homework into an adversarial Architect → Builder → Auditor workflow.**

---

## Why Solo-Model Coding Breaks Down on Real Tasks

When a single AI model instance plans a change, writes the code, reviews its own diff, and commits inside one long conversation, three failure modes show up fast:

1. **Confirmation bias in self-review:** The model that just spent 2,000 tokens inventing a shortcut is the worst possible reviewer of that shortcut.
2. **Tangled multi-part diffs:** Ask for three related changes and you get one sprawling commit where unfinished refactors, edge-case bugs, and unrelated working-tree edits blur together.
3. **Messy Git commits:** Uncommitted local work gets swept into a commit by mistake, or changes get pushed before review.

**Codex Development Orchestrator** fixes this by splitting planning, implementation, and review across specialized models and fresh instances—while keeping pure copy/formatting edits instant unless full orchestration is explicitly requested.

---

## How It Works

Your main chat acts as the orchestrator (running whatever model you selected) and drives a strict four-stage loop:

```mermaid
flowchart LR
    S1["1. Sol (xhigh): Brief & Criteria"] --> L1["2. Luna (xhigh): Implement & Checks"]
    L1 --> S2["3. Fresh Sol (xhigh): Cold Full Audit"]
    S2 -->|"Actionable findings"| L1
    S2 -->|"Explicit ACCEPT"| L2["4. Luna (xhigh): Scoped Commit"]
```

1. **Technical Brief & Criteria (`Sol xhigh`):** Inspects project instructions and relevant code, then defines a concrete code-level brief and verifiable acceptance criteria (surfacing missing product decisions rather than guessing). **Strictly read-only—Sol never edits files.**
2. **Implementation (`Luna xhigh`):** Implements the brief without committing (directly if the current session is already `Luna`), and runs tests or checks when requested by the user or mandated by project instructions.
3. **Cold Full-Task Audit (Fresh `Sol xhigh`):** A **brand-new** Sol instance—with zero shared implementation context—audits the **entire task** against the original brief, acceptance criteria, and check results (not just the latest fix). Actionable findings go back to Luna, followed by another fresh Sol audit until Sol gives an explicit full `ACCEPT`.
4. **Clean Local Commit (`Luna xhigh`):** Only after explicit full `ACCEPT` does Luna commit strictly that task's changes following repository conventions—never pushing automatically and never sweeping in unrelated files.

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
