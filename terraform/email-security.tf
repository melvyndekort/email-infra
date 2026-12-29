removed {
  from = cloudflare_dns_record.mta_sts

  lifecycle {
    destroy = false
  }
}

# TLS-RPT records for all domains - self-hosted
resource "cloudflare_dns_record" "tls_rpt" {
  for_each = {}

  zone_id = each.value.zone_id
  name    = "_smtp._tls"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "v=TLSRPTv1; rua=mailto:tlsrpt@${split("@", var.dmarc_email)[1]};"
}
