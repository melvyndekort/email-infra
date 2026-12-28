output "managed_domains" {
  description = "List of domains managed by this infrastructure"
  value       = keys(local.domains)
}

# SMTP Users
output "gmail_melvyn_user" {
  description = "Gmail Melvyn SMTP username"
  value       = aws_iam_access_key.gmail_melvyn.id
}

output "gmail_melvyn_password" {
  description = "Gmail Melvyn SMTP password"
  value       = aws_iam_access_key.gmail_melvyn.ses_smtp_password_v4
  sensitive   = true
}

output "gmail_karin_user" {
  description = "Gmail Karin SMTP username"
  value       = aws_iam_access_key.gmail_karin.id
}

output "gmail_karin_password" {
  description = "Gmail Karin SMTP password"
  value       = aws_iam_access_key.gmail_karin.ses_smtp_password_v4
  sensitive   = true
}

output "calibre_user" {
  description = "Calibre SMTP username"
  value       = aws_iam_access_key.calibre.id
}

output "calibre_password" {
  description = "Calibre SMTP password"
  value       = aws_iam_access_key.calibre.ses_smtp_password_v4
  sensitive   = true
}

output "spotweb_user" {
  description = "Spotweb SMTP username"
  value       = aws_iam_access_key.spotweb.id
}

output "spotweb_password" {
  description = "Spotweb SMTP password"
  value       = aws_iam_access_key.spotweb.ses_smtp_password_v4
  sensitive   = true
}


