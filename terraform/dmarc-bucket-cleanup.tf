resource "aws_s3_bucket" "dmarc_reports" {
  bucket        = "melvyndekort-dmarc-reports"
  force_destroy = true
}
