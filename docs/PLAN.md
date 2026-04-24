# oh-my-hermes — Plan

**Vision**: Make Hermes Agent *ridiculously* powerful — the ultimate autonomous coding and development agent.

Inspired by `oh-my-zsh`, `oh-my-posh`, and `oh-my-claudecode`. A curated, high-quality collection of skills, profiles, MCP servers, templates, and extensions specifically designed to supercharge Hermes.

## Core Philosophy
- **Quality over quantity** — Every skill must be excellent, well-documented, and follow Hermes conventions.
- **Developer experience first** — Make Hermes feel like a world-class senior engineer who never sleeps.
- **Composability** — Skills and profiles should work beautifully together.
- **Self-improving** — The plugin itself should help improve Hermes over time.

## Proposed Structure

### 1. Core Plugin (`oh-my-hermes`)
- Auto-installer script
- Profile manager (`hermes profile use oh-my-hermes`)
- Skill hub (curated list of best skills)
- Configuration presets

### 2. Elite Skills (Phase 1)

**Coding Mastery Skills:**
- `hermes-coder`: Advanced TDD, systematic debugging, architecture-first development
- `hermes-architect`: System design, trade-off analysis, scalability planning
- `hermes-reviewer`: Ruthless code review with inline comments (like github-code-review skill but enhanced)
- `hermes-refactor`: Large-scale refactoring with safety guarantees

**Orchestration Skills:**
- `multi-agent-orchestrator`: Smart task decomposition and parallel subagent management
- `hermes-memory`: Deep integration with Memawi (or similar) for persistent developer knowledge
- `context-master`: Automatic context optimization and compression strategies

**Workflow Skills:**
- `pr-master`: End-to-end PR workflow (plan → implement → test → review → merge)
- `hermes-cli`: Enhanced CLI commands and productivity tools
- `autonomous-mode`: "Set it and forget it" long-running autonomous development

### 3. MCP Servers & Tools
- Advanced file editing MCP server (with vision + planning)
- GitHub integration MCP (issues, PRs, reviews)
- Terminal orchestration server
- Browser automation suite for research

### 4. Profiles
- `ultimate-coder`: Full oh-my-hermes experience
- `architect`: System design focused
- `speedrun`: Maximum velocity development mode
- `mentor`: Teaching/explaining mode

## Phase 1 Goals (Next 2-3 sessions)

1. **Solidify the vision** — Finalize the list of skills and architecture
2. **Create the installer** — One-command setup (`curl -fsSL https://... | bash`)
3. **Build the first 3 skills**:
   - `hermes-coder`
   - `multi-agent-orchestrator`
   - `hermes-reviewer`
4. **Create beautiful documentation + examples**
5. **Publish to GitHub** with proper branding

## Technical Approach
- All skills follow Hermes `SKILL.md` format
- Heavy use of `subagent-driven-development` during creation
- Versioned, tested, and documented
- Compatible with both CLI and gateway (Discord, etc.)

---

**Next Step:** Let's refine this plan together. Which parts excite you most? What should we prioritize for the first release?

Once we're aligned, I'll start building the installer + first skills using parallel agents where possible.

**Let's make dreams come true.** 🚀

*Created: April 23, 2026*