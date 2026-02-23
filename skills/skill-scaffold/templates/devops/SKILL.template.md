---
name: devops
description: "{{DESCRIPTION}}"
version: 1.0.0
created: {{DATE}}
platforms: [cursor, claude-code]
category: domain
tags: [devops, ci-cd, infrastructure, deployment]
risk: safe
---

# devops

## Purpose

Domain expertise for DevOps and infrastructure in this project. Defines CI/CD patterns, deployment conventions, infrastructure-as-code standards, and operational practices. Referenced by `@apply` (for implementation) and `@reviewer` (for review).

## When to Use

- Referenced by `@apply` when implementing infrastructure or CI/CD changes
- Referenced by `@reviewer` when reviewing DevOps-related code
- Directly invoked when user asks DevOps-specific questions

---

## Stack

{{STACK_SUMMARY}}

## Infrastructure Overview

{{INFRASTRUCTURE_OVERVIEW}}

---

## Conventions

### CI/CD Pipeline

{{CICD_PATTERNS}}

### Deployment

{{DEPLOYMENT_PATTERNS}}

### Infrastructure as Code

{{IAC_PATTERNS}}

### Monitoring & Logging

{{MONITORING_PATTERNS}}

### Security & Secrets

{{SECURITY_PATTERNS}}

---

## Coding Standards

### DO:

{{DO_RULES}}

### DO NOT:

{{DONT_RULES}}

---

## Related Files

{{RELATED_FILES}}

---

## Principles

- **YAGNI** — Don't over-engineer infrastructure beyond current needs
- **Reproducible** — Every environment is rebuildable from code
- **Least privilege** — Minimal permissions, scoped access
- **Observable** — If it runs, it must be monitored
- **Immutable** — Prefer immutable deployments, avoid config drift
