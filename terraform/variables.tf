variable "aws_region" {
  description = "AWS region for resources"
  type        = string
}

variable "dmarc_email" {
  description = "Email address for DMARC reports (referenced by email-dns.tf/email-security.tf's inactive for_each={} records)"
  type        = string
}

variable "dns_ttl" {
  description = "TTL for DNS records"
  type        = number
}

variable "mta_sts_policy_id" {
  description = "MTA-STS policy ID for version tracking"
  type        = string
}
