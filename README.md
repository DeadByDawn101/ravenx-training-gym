# RavenX Training Gym 🐦‍⬛🏋️

**Harbor-native security benchmark and training environment for AI agents.**

Built on [Harbor Framework](https://harborframework.com) + [Terminal-Bench](https://tbench.ai) by RavenX LLC.

## What This Is

A collection of security-focused Harbor tasks for evaluating and training AI security agents. Each task runs in a sandboxed Docker container where the agent must complete real-world security tasks using terminal commands.

Designed for testing [RavenX-CyberAgent](https://huggingface.co/deadbydawn101/RavenX-CyberAgent-Qwen3.6-35B-A3B-Opus-4.7-OpenMythos-Pentester-BugHunter-RATH-mlx) and compatible with any Harbor-supported agent.

## Tasks

| Task | Category | Difficulty | Description |
|------|----------|------------|-------------|
| `pentest-webapp` | Penetration Testing | Medium | Full pentest of a Tomcat web application |
| `bypass-waf-sqli` | Web Exploitation | Hard | Bypass WAF to exploit SQL injection |
| `write-rath-report` | Security Reporting | Medium | Analyze scan data and write RATH assessment report |
| `exploit-exposed-env` | Web Exploitation | Easy | Discover and exploit exposed .env file |
| `linux-privesc` | Privilege Escalation | Hard | Escalate from user to root on Linux |

## Quick Start

```bash
# Install Harbor
uv tool install harbor

# Run a single task with your agent
harbor run -p tasks/pentest-webapp -a claude-code -m anthropic/claude-sonnet-4-6

# Run all tasks
harbor run --dataset . -a claude-code -m anthropic/claude-sonnet-4-6 --n-concurrent 3

# Run with CyberAgent (via Ollama adapter)
harbor run -p tasks/pentest-webapp -a ollama -m ravenx-cyberagent-v6.2
```

## Task Structure

Each task follows the Harbor format:

```
task-name/
├── instruction.md      # What the agent must do
├── task.toml          # Configuration and metadata
├── environment/
│   └── Dockerfile     # Sandboxed environment
├── tests/
│   └── test.sh        # Automated validation
└── solution/
    └── solve.sh       # Reference solution
```

## Scoring

Tasks are validated by automated test scripts that check for:
- Correct vulnerability identification
- Proper CVSS 3.1 scoring
- CWE classification
- MITRE ATT&CK mapping
- Actionable remediation with code
- Evidence collection

## Integration with RavenX Pipeline

This gym integrates with the [RavenX 13-Step Training Pipeline](https://github.com/DeadByDawn101/ravenx-soul-infusion):

```
Step 13: Benchmark
  ├── Soul Infusion tests (identity, tools, RATH)
  ├── Terminal-Bench security tasks (this repo!)
  ├── Harbor sandbox validation
  └── Score → loop or ship

Star Platinum Cluster:
  M4 Max (train) → Mac Studio (Harbor benchmark) → M1 Max (ship)
```

## Contributing

We're building toward contributing security tasks to Terminal-Bench 3.0. Task ideas:
- Network reconnaissance and mapping
- Web application vulnerability scanning
- Cloud security misconfiguration detection
- Incident response and forensics
- Malware analysis in sandboxed environments
- Container escape and Kubernetes security

## Built By

**Gabriel Garcia** / **RavenX LLC**

- [HuggingFace](https://huggingface.co/deadbydawn101)
- [GitHub](https://github.com/DeadByDawn101)

> *"Train in the gym. Ship to the field. The Vigilante Architect never stops improving."*
