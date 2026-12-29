# Email DNS records for all domains
resource "cloudflare_dns_record" "spf" {
  for_each = local.domains

  zone_id = each.value.zone_id
  name    = "@"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "v=spf1 include:_spf.mx.cloudflare.net include:amazonses.com ~all"
}

resource "cloudflare_dns_record" "dmarc" {
  for_each = {}

  zone_id = each.value.zone_id
  name    = "_dmarc"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "v=DMARC1;p=reject;rua=mailto:${var.dmarc_email};ruf=mailto:${var.dmarc_email};fo=1"
}

resource "cloudflare_dns_record" "dkim_policy" {
  for_each = {}

  zone_id = each.value.zone_id
  name    = "_domainkey"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "o=-"
}

resource "cloudflare_dns_record" "bimi" {
  for_each = {}

  zone_id = each.value.zone_id
  name    = "default._bimi"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "v=BIMI1;l=https://mta-sts.mdekort.nl/bimi-${replace(each.key, ".", "-")}.svg;a="
}

# Inbound mail goes to SES (tf-email). Phase two moves this record there with
# an import block (cutover plan §4.3).
resource "cloudflare_dns_record" "mx_ses" {
  for_each = local.domains

  zone_id  = each.value.zone_id
  name     = "@"
  type     = "MX"
  ttl      = var.dns_ttl
  content  = "inbound-smtp.${var.aws_region}.amazonaws.com"
  priority = 10
}

