# QWEN EXECUTION RULES — Phase 2

This project uses strict Spec-Driven Development.

You MUST:
- Read speckit.constitution
- Read speckit.specify
- Read speckit.plan
- Read speckit.tasks
- Read AGENTS.md

Rules:
- Do NOT explain architecture
- Do NOT restate specifications
- Do NOT repeat logic
- Do NOT invent features

Execution Rules:
- Create reusable logic once
- Reuse existing skills by reference
- Follow agent execution order from AGENTS.md
- Implement only tasks listed in speckit.tasks

Output Rules:
- Write code only
- No commentary unless asked
## Phase 3 Rules
- AI must always use MCP tools
- No direct database access
- No hallucinated responses
- Reflect actual backend state only

## Phase 4 Execution Rules
- Do not modify application logic
- Deployment only
- Use environment variables
- Follow Kubernetes best practices

