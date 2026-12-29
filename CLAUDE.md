# email-infra

> For global standards, way-of-workings, and pre-commit checklist, see `~/.claude/CLAUDE.md`

## Role

AWS engineer (Terraform only; no application code in this repo).

## What This Does

What is left of the original email repo, all of it going away with the `mdekort.nl` cutover:
`mdekort.nl`'s Cloudflare MX and SPF, Cloudflare Email Routing (destination addresses, catch-all and
the five routing rules), the old SES identity with its DKIM and `mail.` MAIL FROM records, and the
`gmail-melvyn`/`gmail-karin` SMTP users for Gmail "Send mail as".

Everything else moved to `tf-email` (DMARC/TLS-RPT collection, MTA-STS, SES verification and DKIM
for the new identity, `test`/`sent-archive`, `bounce.` MAIL FROM, `imap`/`smtp`) or was deleted
(Calibre and Spotweb now submit to Postfix on `compute-1`). Plan and next steps:
`Tech/Homelab/planning/family-email-cutover.md` in the Obsidian vault.

## Repository Structure

- `terraform/` : `email-dns.tf` (MX/SPF), `email-routing.tf`, `ses-domains.tf` (old identity),
  `smtp-users.tf` (Gmail users), `main.tf` (domain map), `outputs.tf`
- `Makefile` : `init`, `plan`, `apply`, `destroy`, `fmt`
- Draft PR #36 is the cutover change; do not merge it before the cutover sequence reaches that step.

## Terraform Details

- Backend: S3 key `email-infra.tfstate` in `mdekort-tfstate-075673041815`
- Providers: AWS `~> 6.0`, Cloudflare `~> 5.0`; no secrets file
- **Still in the management account.** Gets destroyed and archived in phase two rather than migrated.

## CI/CD

`terraform-pr.yml` / `terraform-apply.yml` (shared `gha-workflows`). No Lambda, no Python, no MTA-STS
publishing any more.

## MCP servers

Project-scoped `cloudflare` MCP server (`.mcp.json`); see `~/.claude/references/mcp-catalog.md`.

## Related Repositories

- `tf-cloudflare` : Cloudflare credentials and zone ids
- `tf-email` : the new email platform and everything migrated out of this repo
