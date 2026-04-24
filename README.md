# 🌀 oh-my-hermes

**The definitive plugin framework for Hermes Agent**

Transform Hermes from a capable AI assistant into an *unstoppable* autonomous engineering force. Inspired by `oh-my-zsh` and the best developer tooling, `oh-my-hermes` delivers a carefully curated collection of elite skills, premium profiles, orchestration tools, and memory integrations that make Hermes feel like the world's most talented senior engineer who never sleeps.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-0.1.0-blue.svg)](https://github.com/tconley/oh-my-hermes)
![Status](https://img.shields.io/badge/status-in%20development-orange.svg)

---

## ✨ Features

- **Elite Skills**: Production-grade capabilities for coding, architecture, reviewing, refactoring, and multi-agent orchestration
- **Premium Profiles**: Context-aware personas (`ultimate-coder`, `architect`, `speedrun`, `mentor`)
- **Memory Integration**: Deep synergy with Memawi for persistent knowledge across sessions
- **MCP Servers**: Advanced tooling for file editing, GitHub, terminal orchestration, and research
- **One-Command Setup**: Beautiful installer with zero configuration
- **Self-Improving**: Skills that help evolve the framework itself
- **Completely Extensible**: Easy to add your own skills following strict quality standards

## 🚀 Quick Installation

### One-command installer (recommended)

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/tconley/oh-my-hermes/main/install.sh)"
```

### Manual install

```bash
git clone https://github.com/tconley/oh-my-hermes.git ~/.oh-my-hermes
cd ~/.oh-my-hermes
./install.sh
```

After installation, start Hermes and run:
```bash
hermes profile use ultimate-coder
```

---

## 📁 Project Structure

```
oh-my-hermes/
├── install.sh              # One-command installer
├── README.md               # This documentation
├── LICENSE
├── skills/                 # Curated Hermes skills (SKILL.md + implementation)
├── profiles/               # Ready-to-use system prompts and configurations
├── tools/                  # MCP servers, utilities, and extensions
├── docs/                   # Architecture, plans, and contribution guides
├── .gitignore
└── package.json            # For any Node-based tooling
```

## 🎯 Included in First Release

### Core Skills
- **`hermes-coder`** — Advanced TDD, systematic debugging, architecture-first development
- **`hermes-architect`** — Deep system design and trade-off analysis
- **`hermes-reviewer`** — Ruthless, constructive code review with inline suggestions
- **`multi-agent-orchestrator`** — Intelligent task decomposition and sub-agent coordination
- **`context-master`** — Automatic context optimization and compression
- **`pr-master`** — End-to-end PR lifecycle automation

### Profiles
- `ultimate-coder` — Full power mode (recommended)
- `architect` — System design and planning specialist
- `speedrun` — Maximum velocity implementation
- `mentor` — Teaching and explanatory mode

## 📖 Documentation

- [Installation & Setup](docs/installation.md)
- [Creating Skills](docs/creating-skills.md)
- [Profile Guide](docs/profiles.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Roadmap](docs/ROADMAP.md)

## 🤝 Contributing

We maintain extremely high standards. Every skill must:
1. Follow the `SKILL.md` template
2. Be thoroughly tested with Hermes
3. Include comprehensive examples
4. Demonstrate clear value over baseline Hermes

See [CONTRIBUTING.md](docs/CONTRIBUTING.md) for details.

## 🔧 Integration with Hermes Agent

`oh-my-hermes` seamlessly integrates by:
- Registering skills via Hermes' skill loader
- Loading optimized system profiles
- Providing MCP server endpoints
- Enhancing tool calling with specialized sub-agents

After installation, skills are automatically discovered when you use `hermes skill load <name>` or via profiles.

---

**Made with ❤️ for the Hermes Agent community**

*Part of the Memawi ecosystem. Built to push the boundaries of autonomous development.*

---
*Last updated: April 2026*
