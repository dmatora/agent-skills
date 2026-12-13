**Languages:** **English** | [Русский](i18n/README.ru.md)

# Agent Skills

**Stop letting one AI model grade its own homework.**

A focused engineering orchestration skill for **Codex**—splitting planning, implementation, and cold verification across specialized models and fresh instances without manual copy-paste.

---

## Why This Exists

When a single AI coding agent plans a change, writes the code, reviews its own diff, and commits inside one context window, predictable failure modes show up fast:

1. **Confirmation bias in self-review:** The model instance that just spent 2,000 tokens inventing a shortcut is the worst possible reviewer of that shortcut.
2. **Tangled commits and partial audits:** Asking for multi-part work or incremental fixes leads to sprawling commits or audits that check only the latest patch instead of the whole task.
3. **Messy Git commits:** Uncommitted local work gets swept into a task commit by mistake, or changes get pushed before review.

---

## The Skill: [Codex Development Orchestrator](skills/codex-dev-orchestrator/README.md)

Turn Codex from a solo coder into a disciplined engineering loop where **the model instance that writes the code never signs off on its own work**.

```mermaid
flowchart LR
    S1["1. Sol (xhigh): Brief & Criteria"] --> L1["2. Luna (xhigh): Implement & Checks"]
    L1 --> S2["3. Fresh Sol (xhigh): Cold Full Audit"]
    S2 -->|"Actionable findings"| L1
    S2 -->|"Explicit ACCEPT"| L2["4. Luna (xhigh): Scoped Commit"]
```

- **Separation of powers:** `Sol` (`xhigh`) inspects the repo and writes a code-level technical brief and acceptance criteria without editing files. `Luna` (`xhigh`) implements without committing (directly if the session is already `Luna`) and runs requested or mandatory project checks. A **brand-new `Sol` (`xhigh`) instance**—with zero shared implementation context—audits the **entire task** against the original brief and criteria until explicit full `ACCEPT`. Only then does `Luna` commit locally.
- **Zero-ceremony fast path (unless explicitly requested):** Pure copy or formatting edits (`typos, wording, whitespace, display_name/short_description` that leave behavior, interfaces, layout, and instructions untouched) bypass orchestration unless `codex-dev-orchestrator` was explicitly requested.
- **Git-first safety:** Verifies Git tracking before any edit, preserves unrelated uncommitted changes, stages strictly this task's files, and never pushes automatically.
- **Project model config (`.env.agents`):** Resolves the latest `Sol` and `Luna` model IDs into `.env.agents` (`SOL_MODEL`, `LUNA_MODEL`) during project initialization and reads them at chat start without hardcoding model versions.

**[Read the Orchestrator guide →](skills/codex-dev-orchestrator/README.md)** ([На русском](skills/codex-dev-orchestrator/i18n/README.ru.md))

---

## 30-Second Installation

```bash
git clone https://github.com/dmatora/agent-skills.git ~/Developer/agent-skills
cd ~/Developer/agent-skills
./install.sh
```

What `./install.sh` sets up (non-destructively):

- Symlinks every skill in `skills/` into **Codex** (`${CODEX_HOME:-~/.codex}/skills/`).
- **Never overwrites existing files or custom configs**—existing paths are left untouched and reported.

Pull updates anytime with `git pull`—everything is symlinked.

---

## Design Principles

- **Adversarial verification over self-approval.** Separating Architect, Builder, and Auditor roles ensures assumptions are tested against the full task and real code by a fresh instance.
- **Git-guarded mutations.** Orchestrated implementations require Git tracking, keep dirty working trees intact, and commit only after explicit full `ACCEPT`.
- **Rich docs for humans, surgical prompts for agents.** Tutorials live in `README.md`. Every `SKILL.md` stays compact (~15–20 lines) so your agent spends its context window on your codebase, not prompt bloat.
