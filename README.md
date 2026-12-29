# Email Infrastructure

The remains of the old family email setup for `mdekort.nl`, kept only until the MX cutover to the
new platform in [`tf-email`](https://github.com/melvyndekort/tf-email):

- Cloudflare MX and SPF for `mdekort.nl`
- Cloudflare Email Routing (destination addresses, catch-all, per-person rules)
- The old SES domain identity, DKIM and `mail.` MAIL FROM records
- `gmail-melvyn` / `gmail-karin` SES SMTP users (Gmail "Send mail as")

DMARC/TLS-RPT collection, MTA-STS, the new SES identity's DNS and the application mail flow all live
in `tf-email`. This repo is destroyed and archived in phase two of the migration.

## Development

Terraform ~> 1.10 and an AWS login for the management account.

```bash
make plan
make apply
```

## License

See [LICENSE](LICENSE).
