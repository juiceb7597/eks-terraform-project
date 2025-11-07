################################################################################
# Route53
################################################################################

locals {
  endpoint_dns_names = {
    ec2           = "ec2.ap-northeast-1.amazonaws.com"
    ecr_api       = "api.ecr.ap-northeast-1.amazonaws.com"
    ecr_dkr       = "dkr.ecr.ap-northeast-1.amazonaws.com"
    s3            = "s3.ap-northeast-1.amazonaws.com"
    elb           = "elasticloadbalancing.ap-northeast-1.amazonaws.com"
    xray          = "xray.ap-northeast-1.amazonaws.com"
    logs          = "logs.ap-northeast-1.amazonaws.com"
    sts           = "sts.ap-northeast-1.amazonaws.com"
    eks_auth      = "eks-auth.ap-northeast-1.amazonaws.com"
    eks           = "eks.ap-northeast-1.amazonaws.com"
    email_smtp    = "email-smtp.ap-northeast-1.amazonaws.com"
    ssm           = "ssm.ap-northeast-1.amazonaws.com"
    ssmmessages   = "ssmmessages.ap-northeast-1.amazonaws.com"
    ec2messages   = "ec2messages.ap-northeast-1.amazonaws.com"
    ssm_contacts  = "ssm-contacts.ap-northeast-1.amazonaws.com"
    ssm_incidents = "ssm-incidents.ap-northeast-1.amazonaws.com"
    sqs           = "sqs.ap-northeast-1.amazonaws.com"
    autoscaling   = "autoscaling.ap-northeast-1.amazonaws.com"
  }
  shared_web_was_vpc_endpoints = toset([
    "ecr_api",
    "ecr_dkr",
    "ec2",
    "logs",
    "s3",
    "sts",
    "ssm",
    "ssmmessages",
    "ec2messages",
    "ssm_contacts",
    "ssm_incidents"
  ])
  web_was_vpc_endpoints = toset([
    "elb",
    "xray",
    "eks_auth",
    "eks",
    "email_smtp",
    "sqs",
    "autoscaling"
  ])
  wildcard_record = toset([
    "ecr_dkr",
    "s3"
  ])
  endpoint_eni_indexes = flatten([
    for key in setunion(local.shared_web_was_vpc_endpoints, local.web_was_vpc_endpoints) : [
      for idx in range(2) : {
        key          = "${key}-${idx}"
        endpoint_key = key
        idx          = idx
      }
    ]
  ])
}