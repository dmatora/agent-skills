**Languages:** **English** | [Русский](i18n/README.ru.md)

# Agent Skills

**Stop paying senior-architect rates for bricklaying.**

**[Codex Development Orchestrator](skills/codex-dev-orchestrator/README.md)** delivers higher-quality code at a fraction of the cost by splitting every task into **Senior Blueprint (`Sol`) → Fast Build (`Luna`) → Fresh Senior Inspection (`Sol`)**.

---

## Why This Feels Obvious Once You Try It

1. **You don't hire the lead architect to lay bricks (`20×` cheaper coding tokens):**
   `Luna` tokens cost **20× less** than `Sol` (`$0.10/$0.50` vs `$2.00/$10.00` per 1M input/output; `10×` less cached). Instead of burning expensive frontier reasoning on reading files, boilerplate edits, and fix loops, you pay senior rates only for the blueprint and final inspection.
2. **Blueprints before demolition (`Sol` plans before a single line changes):**
   Telling a builder *"just remodel the kitchen"* invites rework. Having the senior architect measure the room and lock in a clear checklist before anyone picks up a hammer catches costly mistakes before code is written.
3. **Fresh eyes in the morning, not tired eyes after a 12-hour shift (clean audit context):**
   After hours of trial and error, one long chat gets tunnel vision—clogged with logs, dead ends, and half-remembered edits. A **brand-new `Sol` instance** walks in fresh with only the blueprint and the finished work, spotting flaws a tired builder stops seeing.
4. **Inspect the whole apartment, not just the patched wall (full-task audit):**
   If a worker fixes a scratch and you only inspect that spot, you miss the paint spilled on the floor. After any fix, the fresh inspector checks the **entire task** against every original requirement until everything passes at once.

---

## How the Loop Works

```mermaid
flowchart TD
    S1["1. Sol (Senior): Blueprint & Checklist"] --> L1["2. Luna (Builder): Implement & Checks"]
    L1 --> S2["3. Fresh Sol (Senior): Fresh-Eyes Full Inspection"]
    S2 -->|"Findings"| L1
    S2 -->|"Explicit ACCEPT"| L2["4. Luna (Builder): Clean Local Commit"]
```

- **Configurable models via `.env.agents`:** Saves `SOL_MODEL` and `LUNA_MODEL` once per project—swap models anytime without rewriting prompts.
- **Zero-ceremony fast path:** Pure copy and typo tweaks run directly unless full orchestration is explicitly requested.
- **Git-first safety:** Requires a Git repository, preserves unrelated uncommitted work, and never pushes automatically.

**[Read the full Orchestrator guide →](skills/codex-dev-orchestrator/README.md)** ([На русском](skills/codex-dev-orchestrator/i18n/README.ru.md))

---

## Install in Codex

Ask **Codex**:

> Install the skill from `https://github.com/dmatora/agent-skills/tree/main/skills/codex-dev-orchestrator`

Codex's built-in `skill-installer` installs it into `${CODEX_HOME:-~/.codex}/skills/codex-dev-orchestrator`. *(Prefer a symlinked clone for `git pull` updates? Clone the repo and run `./install.sh`.)*
