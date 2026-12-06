# Agent skills

Project-agnostic skills for coding agents. Each skill is a directory:

- `<skill>/SKILL.md`: the skill's instructions.
- `<skill>/references/`: material the skill cites.
- `<skill>/agents/claude.md`: the Claude Code agent definition, with the
  skill's required reading (other skills' sections the agent must read before
  its first action).
- `<skill>/agents/openai.yaml`: the Codex agent entry.

Shared references used by several skills are in `references/`. Project facts
(paths, commands, decision record) live in each project's profile
(`references/project-profile.md`), never in a skill.

## Install

```sh
./install.sh
```

It links each skill into `~/.claude/skills/<skill>` and each agent definition
into `~/.claude/agents/<skill>.md`. A file already there that is not the right
link is moved aside to `<file>.bak.<timestamp>`. Run it again after adding a
skill. Set `CLAUDE_HOME` to install somewhere other than `~/.claude`.
