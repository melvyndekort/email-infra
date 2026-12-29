# mdekort.nl's inbound MX and SPF records now live in tf-email (still pointing at
# Cloudflare Email Routing); only the state entries are dropped here.
removed {
  from = cloudflare_dns_record.spf

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_dns_record.mx

  lifecycle {
    destroy = false
  }
}
