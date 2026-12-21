# Cloudflare Email Routing Addresses
resource "cloudflare_email_routing_address" "melvyn" {
  account_id = data.terraform_remote_state.tf_cloudflare.outputs.cloudflare_account_id
  email      = "melvyndekort@gmail.com"
}

resource "cloudflare_email_routing_address" "karin" {
  account_id = data.terraform_remote_state.tf_cloudflare.outputs.cloudflare_account_id
  email      = "karindemaertelaere84@gmail.com"
}

resource "cloudflare_email_routing_address" "daan" {
  account_id = data.terraform_remote_state.tf_cloudflare.outputs.cloudflare_account_id
  email      = "daandekort2012@gmail.com"
}

resource "cloudflare_email_routing_address" "kaya" {
  account_id = data.terraform_remote_state.tf_cloudflare.outputs.cloudflare_account_id
  email      = "kaya.biberovic@gmail.com"
}

resource "cloudflare_email_routing_address" "nadia" {
  account_id = data.terraform_remote_state.tf_cloudflare.outputs.cloudflare_account_id
  email      = "nadia.biberovic@gmail.com"
}

# Catch-all rules for all domains
resource "cloudflare_email_routing_catch_all" "domains" {
  for_each = local.routed_domains

  zone_id = each.value.zone_id
  name    = "catch all"
  enabled = true

  matchers = [{
    type = "all"
  }]

  actions = [{
    type  = "forward"
    value = [cloudflare_email_routing_address.melvyn.email]
  }]
}
