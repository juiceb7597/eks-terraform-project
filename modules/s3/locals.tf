################################################################################
# S3
################################################################################

locals {
  s3_buckets = {
    app             = "${var.s3}-app-${var.pjt_name}-${var.region}-${var.first}"
    "${var.public}" = "${var.s3}-app-${var.pjt_name}-${var.public}-${var.region}-${var.first}"
    config          = "${var.s3}-config-${var.pjt_name}-${var.region}-${var.first}"
    security        = "${var.s3}-security-${var.pjt_name}-${var.region}-${var.first}"
    elb             = "${var.s3}-${var.elb}-${var.pjt_name}-${var.region}-${var.first}"
  }
}