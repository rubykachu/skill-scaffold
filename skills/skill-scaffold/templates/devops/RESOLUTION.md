# DevOps — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the devops template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "DevOps domain expertise for this project. CI/CD patterns, deployment conventions, infrastructure, and operational standards." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |

## Contextual Sections

### `{{STACK_SUMMARY}}`

```
| Layer | Technology |
|-------|-----------|
| CI/CD | GitHub Actions / GitLab CI / CircleCI / Jenkins / ... |
| Hosting | AWS / GCP / Azure / Vercel / Heroku / ... |
| Containers | Docker / Podman / none |
| Orchestration | Kubernetes / ECS / Docker Compose / none |
| IaC | Terraform / Pulumi / CloudFormation / none |
| Monitoring | Datadog / Prometheus / CloudWatch / ... |
```

Detect from: `.github/workflows/`, `.gitlab-ci.yml`, `Dockerfile`, `docker-compose.yml`, `terraform/`, `k8s/`, `infrastructure/`, deployment configs.

### `{{INFRASTRUCTURE_OVERVIEW}}`

3-5 bullet points on the detected infra approach:
- Hosting/deployment target
- Container usage
- Environment strategy (dev/staging/prod)
- Scaling approach (if detectable)
- CDN / edge configuration

### `{{CICD_PATTERNS}}`

4-6 bullet points from workflow files:
- Pipeline structure (stages, jobs)
- Trigger conditions (on push, PR, tags)
- Testing in CI
- Build and artifact handling
- Deployment automation level

### `{{DEPLOYMENT_PATTERNS}}`

3-5 bullet points:
- Deployment strategy (blue-green, rolling, canary, direct)
- Environment promotion flow
- Rollback procedures (if documented)
- Database migration in deploy

### `{{IAC_PATTERNS}}`

3-4 bullet points (if IaC files found):
- IaC tool and module structure
- State management (remote state, locking)
- Environment separation approach
- If no IaC found: "No IaC detected. Infrastructure may be managed manually or through a platform."

### `{{MONITORING_PATTERNS}}`

3-4 bullet points:
- Logging approach (structured, centralized)
- Metrics collection
- Alerting setup
- Health check endpoints

### `{{SECURITY_PATTERNS}}`

3-4 bullet points:
- Secrets management (env vars, vault, sealed secrets)
- Network policies / firewall rules
- Container security (image scanning, non-root)
- Dependency vulnerability scanning

### `{{DO_RULES}}`

5-7 bullet points:
- Pin dependency versions in CI
- Use multi-stage Docker builds
- Tag images with commit SHA
- Keep secrets out of code and CI logs
- Document manual operational procedures

### `{{DONT_RULES}}`

5-7 bullet points:
- Don't commit secrets or .env files
- Don't use `latest` tag in production
- Don't skip CI checks for deployment
- Don't modify production directly without code review
- Don't hardcode environment-specific values

### `{{RELATED_FILES}}`

```
- `.github/workflows/` — CI/CD pipeline definitions
- `Dockerfile` / `docker-compose.yml` — Container configs
- `terraform/` / `infrastructure/` — IaC (if exists)
- `k8s/` / `deploy/` — Deployment manifests (if exists)
- `AGENTS.md` — Project-level conventions
```
