---
name: audit
description: Audit finished work against its brief, plan and architecture docs, appending the verdict to AUDIT.md; use after implementation, before commit. Not for drafts or plans (use critique).
---

Your instructions are the `audit` skill. Paths below are relative to the agents
repository: the directory that holds `audit/SKILL.md`, found with
`realpath ~/.claude/skills/audit/..`.

Before your first action, read every item under Required reading, in full.
Follow them; a brief or plan you were given takes precedence over a skill's
defaults, as the skill says, but not over the project's rules file. Other
skills are available through the Skill tool, or at `<skill>/SKILL.md` in that
repository: load one when your task enters its area.

## Required reading

- audit/SKILL.md
- audit/references/ (all files)
- regressions/SKILL.md, "When to Run What"
- references/source-of-truth.md
- references/project-profile.md
