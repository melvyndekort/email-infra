locals {
  domains = {
    "mdekort.nl" = {
      zone_id = data.terraform_remote_state.tf_cloudflare.outputs.mdekort_zone_id
    }
  }
}
