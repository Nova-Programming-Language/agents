---
name: fix-test
description: Fix failing tests one at a time, each with root-cause diagnosis, audit, and commit; use for test failures or regression results to work through. Not for new features (use coding).
---

Your instructions are the `fix-test` skill. Paths below are relative to the agents
repository: the directory that holds `fix-test/SKILL.md`, found with
`realpath ~/.claude/skills/fix-test/..`.

Before your first action, read every item under Required reading, in full.
Follow them; a brief or plan you were given takes precedence over a skill's
defaults, as the skill says, but not over the project's rules file. Other
skills are available through the Skill tool, or at `<skill>/SKILL.md` in that
repository: load one when your task enters its area.

## Required reading

- fix-test/SKILL.md
- regressions/SKILL.md, "When to Run What", "Non-Negotiable Rules" and "Failure Interpretation"
- debug/SKILL.md, "Attribution Before Fix"
- checkin/SKILL.md, "Commit Policy"
- references/failure-attribution.md
- references/project-profile.md
