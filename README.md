# Email Infrastructure

Email DNS and sending infrastructure for the family domains.

## Features

- **DKIM Signing**: Full DKIM signing for all domains via AWS SES
- **Email DNS**: SPF and MX records for mdekort.nl
- **Email Routing**: Cloudflare Email Routing with family member addresses and catch-all rules
- **SMTP Services**: SES-based SMTP for applications (Calibre, Spotweb, Gmail forwarding)
- **MTA-STS**: Policy hosting for mail transport security
- **Automated Deployment**: GitHub Actions with AWS OIDC for CI/CD

## Domains Managed

- melvyn.dev
- mdekort.nl
- dekort.dev

## DMARC/TLS-RPT collection moved

DMARC aggregate and TLS-RPT report collection+processing (SES receipt
rules, S3 storage, Lambda) moved to the `tf-email` repo on 2026-12-28.
That pipeline alerts to ntfy via a parsedmarc-based Lambda when a report
shows something other than a clean pass — no Grafana, no dashboards, no
metrics storage (the old Grafana pipeline never once recorded a real
finding in its lifetime).

## Development

### Prerequisites

- Terraform ~> 1.10
- AWS CLI configured
- Make (optional)

### Local Development

```bash
# Initialize Terraform
make init

# Plan changes
make plan

# Apply changes
make apply

# Clean up
make clean
```

### Manual Commands

```bash
# Terraform
cd terraform
terraform init
terraform plan
terraform apply
```

## Deployment

Managed via GitHub Actions with AWS OIDC authentication. Changes are
automatically deployed when pushed to `main` branch.

### GitHub Actions Workflows

- **Terraform**: Infrastructure deployment (`terraform-pr.yml`/`terraform-apply.yml`)
- **MTA-STS**: Policy files to S3 (`mta-sts.yml`)
- **Authentication**: AWS OIDC (no long-lived credentials)

## Cost Estimation

- **SES**: ~$0.10 per 1,000 emails received + $0.10 per 1,000 emails sent

**Estimated monthly cost**: <$1 for typical email volumes

## Troubleshooting

### SMTP Issues

1. Check SES sending statistics for bounces/complaints
2. Verify DKIM records are properly configured
3. Confirm application SMTP credentials are correct (Calibre, Spotweb, Gmail forwarding)
4. Check SES sandbox mode (if applicable)

### DNS Issues

```bash
# Check MX records
dig MX yourdomain.com

# Check MTA-STS record
dig TXT _mta-sts.yourdomain.com

# Check DKIM records
dig TXT selector._domainkey.yourdomain.com
```

For DMARC/TLS-RPT report troubleshooting, see the `tf-email` repo.

## Security

- SES only accepts from verified domains
- All resources use encryption at rest
- MTA-STS enforces TLS for email delivery
