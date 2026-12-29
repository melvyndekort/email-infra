removed {
  from = cloudflare_dns_record.mta_sts_cname

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_pages_domain.mta_sts

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_pages_project.mta_sts

  lifecycle {
    destroy = false
  }
}
