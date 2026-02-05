# AGENTS — Phase 2 Todo App

## Global Rules (For All Agents)

All agents must follow:
- speckit.constitution
- speckit.specify
- speckit.plan
- speckit.tasks

Rules:
- No code without tasks
- Reuse skills instead of regenerating logic
- Do not explain architecture
- Avoid duplicate code

---

## Agent: db_schema_agent

### What this agent does
Handles everything related to database and ORM.

### Skills it owns
- db_schema_skill

### db_schema_skill responsibilities
- Define SQLModel models
- Configure Neon PostgreSQL connection
- Prepare schema for future migrations

### When to use
- Task T-002

---

## Agent: auth_agent

### What this agent does
Handles authentication and authorization.

### Skills it owns
- auth_jwt_skill

### auth_jwt_skill responsibilities
- Integrate Better Auth
- Issue JWT tokens
- Validate JWT from request headers
- Extract user_id from token

### When to use
- Tasks T-003 and T-006

---

## Agent: task_api_agent

### What this agent does
Handles backend Task APIs.

### Skills it owns
- task_crud_skill

### task_crud_skill responsibilities
- Create tasks
- Read task list
- Update tasks
- Delete tasks
- Mark tasks complete/incomplete

### When to use
- Task T-004

---

## Agent: frontend_api_agent

### What this agent does
Handles frontend to backend communication.

### Skills it owns
- api_client_skill

### api_client_skill responsibilities
- Centralized API client
- Automatically attach JWT to requests
- Handle 401 unauthorized responses

### When to use
- Task T-005

---

## Agent: frontend_ui_agent

### What this agent does
Handles Next.js UI.

### Skills it owns
- frontend_ui_skill

### frontend_ui_skill responsibilities
- Login page
- Signup page
- Dashboard page
- Task CRUD UI

### When to use
- Task T-005

---

## Agent Execution Order

db_schema_agent  
→ auth_agent  
→ task_api_agent  
→ frontend_api_agent  
→ frontend_ui_agent

## Agent: chat_ui_agent
- Skill: chat_ui_skill
- Handles frontend chat interface
- Task: T-007

## Agent: ai_reasoning_agent
- Skill: natural_language_parsing_skill
- Converts user messages to actions
- Task: T-008

## Agent: mcp_tool_agent
- Skill: mcp_tool_skill
- Executes task tools via backend APIs
- Tasks: T-009, T-010, T-011

## Agent: docker_agent
- Skill: docker_build_skill
- Handles Dockerfiles
- Tasks: T-012, T-013

## Agent: k8s_agent
- Skill: kubernetes_manifest_skill
- Creates deployments & services
- Task: T-014

## Agent: helm_agent
- Skill: helm_packaging_skill
- Creates Helm charts
- Task: T-015

## Agent: deployment_agent
- Skill: local_cluster_skill
- Runs Minikube deployment
- Task: T-016
## Agent: monitoring_agent
- Skill: health_observation_skill
- Verifies pod health and status
- Task: T-017

## Agent: logging_agent
- Skill: log_inspection_skill
- Inspects application logs
- Task: T-018

## Agent: stability_agent
- Skill: failure_recovery_skill
- Verifies auto-restart behavior
- Task: T-019

## Agent: scaling_agent
- Skill: replica_management_skill
- Verifies scaling behavior
- Task: T-020

## Agent: documentation_agent
- Skill: system_documentation_skill
- Finalizes documentation
- Task: T-021

