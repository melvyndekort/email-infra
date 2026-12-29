# Cloudflare Email Routing (addresses, catch-all, per-user rules) now lives in tf-email;
# only the state entries are dropped here, the live routing is untouched.

removed {
  from = cloudflare_email_routing_address.melvyn

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_address.karin

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_address.daan

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_address.kaya

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_address.nadia

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_catch_all.domains

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_rule.mdekort_melvyn

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_rule.mdekort_karin

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_rule.mdekort_daan

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_rule.mdekort_kaya

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_email_routing_rule.mdekort_nadia

  lifecycle {
    destroy = false
  }
}
