# mdekort.nl inbound/SPF records that change with the cutover (cutover plan §4.3, §4.4).
resource "cloudflare_dns_record" "spf" {
  for_each = local.domains

  zone_id = each.value.zone_id
  name    = "@"
  type    = "TXT"
  ttl     = var.dns_ttl
  content = "v=spf1 include:_spf.mx.cloudflare.net include:amazonses.com ~all"
}

# Simplified MX records using flattened structure
resource "cloudflare_dns_record" "mx" {
  for_each = {
    for record in local.mx_records : "${record.domain}-${record.route}" => record
  }

  zone_id  = each.value.zone_id
  name     = "@"
  type     = "MX"
  ttl      = var.dns_ttl
  content  = each.value.content
  priority = each.value.priority
}

