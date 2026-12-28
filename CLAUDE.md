# email-infra

> For global standards, way-of-workings, and pre-commit checklist, see `~/.claude/CLAUDE.md`

## Role

AWS engineer (Terraform only — no application code in this repo).

## What This Does

Email DNS and sending infrastructure for the family domains: SPF/MX for
mdekort.nl, DKIM signing, SES SMTP credentials for applications (Calibre,
Spotweb, Gmail forwarding), Cloudflare email routing, and MTA-STS policy
hosting.

DMARC/TLS-RPT report collection and processing now lives in `tf-email`
(migrated 2026-12-28 — it has its own SES identity, receipt rules, S3
prefix, and a parsedmarc-based Lambda; no Grafana).

## Repository Structure

- `mta-sts/` — MTA-STS policy files (deployed to S3 via separate workflow)
- `terraform/` — SES SMTP users, email DNS, email routing, MTA-STS
- `Makefile` — `init`, `plan`, `apply`, `decrypt`, `encrypt`

## Terraform Details

- Backend: S3 key `email-infra.tfstate` in `mdekort-tfstate-075673041815`
- Providers: AWS `~> 6.0`, Cloudflare `~> 5.0`, Archive `~> 2.0`
- Secrets: KMS context `target=email-infra`
- **Still in the management account.** Priority 2 subaccount migration
  candidate — see `~/.claude/references/subaccount-migration.md`.

## CI/CD

Two workflows: `terraform-pr.yml`/`terraform-apply.yml` (infra),
`mta-sts.yml` (MTA-STS policy to S3).

## MCP servers

This repo has a project-scoped `cloudflare` MCP server (`.mcp.json`) — see
`~/.claude/references/mcp-catalog.md`. The `grafana` MCP server was removed
along with the Grafana dashboard/alerting it served.

## Related Repositories

- `~/src/melvyndekort/tf-cloudflare` — Provides Cloudflare API tokens and email for DNS management
- `~/src/melvyndekort/tf-aws` — SES configuration and account info
- `~/src/melvyndekort/tf-email` — DMARC/TLS-RPT report collection and processing (migrated here)
