
################################################################################
# Transit Gateway
################################################################################

locals {
  tgw_attachments = {
    shared = {
      subnet_ids = aws_subnet.shared_tgw[*].id
      vpc_id     = aws_vpc.shared.id
    }
    web = {
      subnet_ids = aws_subnet.web_tgw[*].id
      vpc_id     = aws_vpc.web.id
    }
    was = {
      subnet_ids = aws_subnet.was_tgw[*].id
      vpc_id     = aws_vpc.was.id
    }
    db = {
      subnet_ids = aws_subnet.db_tgw[*].id
      vpc_id     = aws_vpc.db.id
    }
  }

  tgw_route_associations = {
    shared = {
      attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each["shared"].id
      route_table_id = aws_ec2_transit_gateway_route_table.hub.id
    }
    web = {
      attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each["web"].id
      route_table_id = aws_ec2_transit_gateway_route_table.hub.id
    }
    was = {
      attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each["was"].id
      route_table_id = aws_ec2_transit_gateway_route_table.hub.id
    }
    db = {
      attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each["db"].id
      route_table_id = aws_ec2_transit_gateway_route_table.hub.id
    }
  }
}


################################################################################
# Network Firewall
################################################################################

locals {
  nf_log_configs = {
    ALERT = aws_cloudwatch_log_group.nf["alert"].name
    FLOW  = aws_cloudwatch_log_group.nf["flow"].name
    TLS   = aws_cloudwatch_log_group.nf["tls"].name
  }
  log_types = ["alert", "flow", "tls"]
  domain_rule_groups = {
    al2023 = {
      domains  = var.domain_rule_al2023
      priority = 3
    }
    shield = {
      domains  = var.domain_rule_shield
      priority = 4
    }
    acm = {
      domains  = var.domain_rule_acm
      priority = 5
    }
    dockerhub = {
      domains  = var.domain_rule_dockerhub
      priority = 6
    }
    quay = {
      domains  = var.domain_rule_quay
      priority = 7
    }
    iam = {
      domains  = var.domain_rule_iam
      priority = 8
    }
  }
}


################################################################################
# Endpoint(s)
################################################################################

locals {
  vpc_endpoints = {
    ec2 = {
      service_name = "com.amazonaws.ap-northeast-1.ec2"
      name_suffix  = "ec2"
    }
    ecr_api = {
      service_name = "com.amazonaws.ap-northeast-1.ecr.api"
      name_suffix  = "ecr-api"
    }
    ecr_dkr = {
      service_name = "com.amazonaws.ap-northeast-1.ecr.dkr"
      name_suffix  = "ecr-dkr"
    }
    s3 = {
      service_name = "com.amazonaws.ap-northeast-1.s3"
      name_suffix  = "s3"
    }
    elb = {
      service_name = "com.amazonaws.ap-northeast-1.elasticloadbalancing"
      name_suffix  = "elb"
    }
    xray = {
      service_name = "com.amazonaws.ap-northeast-1.xray"
      name_suffix  = "xray"
    }
    logs = {
      service_name = "com.amazonaws.ap-northeast-1.logs"
      name_suffix  = "logs"
    }
    sts = {
      service_name = "com.amazonaws.ap-northeast-1.sts"
      name_suffix  = "sts"
    }
    eks_auth = {
      service_name = "com.amazonaws.ap-northeast-1.eks-auth"
      name_suffix  = "eks-auth"
    }
    eks = {
      service_name = "com.amazonaws.ap-northeast-1.eks"
      name_suffix  = "eks"
    }
    email_smtp = {
      service_name = "com.amazonaws.ap-northeast-1.email-smtp"
      name_suffix  = "smtp"
    }
    ssm = {
      service_name = "com.amazonaws.ap-northeast-1.ssm"
      name_suffix  = "ssm"
    }
    ssmmessages = {
      service_name = "com.amazonaws.ap-northeast-1.ssmmessages"
      name_suffix  = "ssmmessages"
    }
    ec2messages = {
      service_name = "com.amazonaws.ap-northeast-1.ec2messages"
      name_suffix  = "ec2messages"
    }
    ssm_contacts = {
      service_name = "com.amazonaws.ap-northeast-1.ssm-contacts"
      name_suffix  = "ssm-contacts"
    }
    ssm_incidents = {
      service_name = "com.amazonaws.ap-northeast-1.ssm-incidents"
      name_suffix  = "ssm-incidents"
    }
    sqs = {
      service_name = "com.amazonaws.ap-northeast-1.sqs"
      name_suffix  = "sqs"
    }
    autoscaling = {
      service_name = "com.amazonaws.ap-northeast-1.autoscaling"
      name_suffix  = "autoscaling"
    }
  }
}

################################################################################
# Security Group
################################################################################

locals {
  pe_inbound_rules = {
    ses_2465 = {
      from_port       = 2465
      to_port         = 2465
      protocol        = "tcp"
      cidr_blocks     = [var.was_vpc_cidr]
      security_groups = null
      description     = "Allows WAS VPC Traffic for SES"
    }
    https_was = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      cidr_blocks     = [var.was_vpc_cidr]
      security_groups = null
      description     = "Allows WAS VPC Traffic"
    }
    https_shared = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      cidr_blocks     = [var.shared_vpc_cidr]
      security_groups = null
      description     = "Allows Shared VPC Traffic"
    }
    https_web = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      cidr_blocks     = [var.web_vpc_cidr]
      security_groups = null
      description     = "Allows WEB VPC Traffic"
    }
    ses_587 = {
      from_port       = 587
      to_port         = 587
      protocol        = "tcp"
      cidr_blocks     = [var.was_vpc_cidr]
      security_groups = null
      description     = "Allows WAS VPC Traffic for SES"
    }
    smtps_465 = {
      from_port       = 465
      to_port         = 465
      protocol        = "tcp"
      cidr_blocks     = [var.was_vpc_cidr]
      security_groups = null
      description     = "Allows WAS VPC Traffic for SES"
    }
    ses_2587 = {
      from_port       = 2587
      to_port         = 2587
      protocol        = "tcp"
      cidr_blocks     = [var.was_vpc_cidr]
      security_groups = null
      description     = "Allows WAS VPC Traffic for SES"
    }
  }
  allow_all_egress_rule = {
    allow_all = {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow all outbound traffic"
    }
  }
}