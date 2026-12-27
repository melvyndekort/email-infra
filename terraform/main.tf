locals {
  domains = {
    "mdekort.nl" = {
      zone_id = data.terraform_remote_state.tf_cloudflare.outputs.mdekort_zone_id
      mx_priorities = {
        route1 = 37
        route2 = 47
        route3 = 2
      }
    }
  }

  # Flatten MX records for cleaner iteration
  mx_records = flatten([
    for domain, config in local.domains : [
      for route, priority in config.mx_priorities : {
        domain   = domain
        zone_id  = config.zone_id
        route    = route
        priority = priority
        content  = "${route}.mx.cloudflare.net"
      }
    ]
  ])
}

data "aws_caller_identity" "current" {}
