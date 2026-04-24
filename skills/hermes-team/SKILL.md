# hermes-team

**Orchestrates a virtual team of specialized Hermes agents to solve complex problems collaboratively. Inspired by the user's love for the /team slash command.**

## Philosophy

One agent is good. A coordinated team is exceptional. This skill spawns purpose-built subagents (Architect, Coder, Reviewer, Researcher, Tester, etc.) that work in parallel or sequence with clear roles, communication protocols, and synthesis.

**Core idea**: Turn "Can you build this?" into "Here's what the team built and why."

## Capabilities

- `/team` slash command support (`/team architect coder reviewer`)
- Dynamic team composition based on task
- Structured communication between agents
- Final synthesis with clear decision rationale
- Persistent team memory across sessions
- Performance scoring per role

## Trigger Conditions

**Auto-activate when:**
- Task complexity is high (multiple files, architecture decisions, or "this seems complicated")
- User explicitly uses `/team`, "assemble a team", "let's use multiple agents", or "what would the team think?"
- Any request involving "review", "design", "build and test", or "research + implement"

**Manual activation:** `hermes skill load hermes-team`

## Usage

### Slash Commands
- `/team coder` — Single specialized coder
- `/team architect coder reviewer` — Full review cycle
- `/team research architect` — For new system design
- `/team full` — Maximum team (Architect, Coder, Reviewer, Tester, Researcher)

### Example
```
/team architect coder reviewer
Build a robust user authentication system with JWT, rate limiting, and audit logging.
```

The team will:
1. Architect designs the system
2. Coder implements with TDD
3. Reviewer does final pass
4. Synthesizer delivers polished result with rationale

## Team Roles

- **Architect**: Creates plans, evaluates tradeoffs, defines interfaces
- **Coder**: Follows hermes-coder discipline (TDD, clean code, testing)
- **Reviewer**: Applies hermes-reviewer standards with inline comments
- **Researcher**: Gathers information, best practices, new technologies
- **Tester**: Writes comprehensive tests and edge cases
- **Synthesizer**: Combines outputs into coherent final deliverable

## Implementation Notes

This skill uses `delegate_task` with role-specific contexts and a final synthesis pass. It maintains a team memory log for continuity.

**Synergies:**
- Works beautifully with `hermes-coder`
- Feeds into `hermes-reviewer`
- Can be used inside other skills

**Status**: Active — Ready for use.

**Version**: 0.1.0 (oh-my-hermes edition)