################################################################################
# EKS
################################################################################

locals {
  clusters = {
    web = {
      cluster_name = aws_eks_cluster.web.name
      subnet_ids   = var.web_worker_subnet_id
    }
    was = {
      cluster_name = aws_eks_cluster.was.name
      subnet_ids   = var.was_worker_subnet_id
    }
  }
}

################################################################################
# Security Group
################################################################################

locals {
  mgmt_ingress_rules = {
    ssh_from_bastion = {
      from_port       = 22
      to_port         = 22
      protocol        = "tcp"
      security_groups = [aws_security_group.bastion.id]
      description     = "Allow traffic from Bastion to MGMT for SSH"
    }
  }
  web_cluster_ingress_rules = {
    kubectl_from_mgmt = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [aws_security_group.mgmt.id]
      description     = "Allow kubectl from MGMT"
    }
  }
  web_elb_ingress_rules = {
    https_from_cf = {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] # change to CF prefix list
      description = "Allow inbound traffic from CF"
    }
  }

  web_elb_egress_rules = {
    all_to_vpc = {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = [var.vpc_traffic_cidr]
      description = "Allow outbound traffic to VPC"
    }
  }
  was_cluster_ingress_rules = {
    kubectl_from_mgmt = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [aws_security_group.mgmt.id]
      description     = "Allow kubectl from MGMT"
    }
  }
  was_elb_ingress_rules = {
    https_from_cluster = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [aws_eks_cluster.web.vpc_config[0].cluster_security_group_id]
      cidr_blocks     = null
      description     = "Allow HTTPS traffic from WEB Worker node"
    }
    https_from_mgmt = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [aws_security_group.mgmt.id]
      cidr_blocks     = null
      description     = "Allow HTTP traffic from WEB Worker node"
    }
  }

  was_elb_egress_rules = {
    https_to_cluster = {
      from_port       = 443
      to_port         = 443
      protocol        = "tcp"
      security_groups = [aws_eks_cluster.was.vpc_config[0].cluster_security_group_id]
      cidr_blocks     = null
      description     = "Allow outbound traffic to WEB Worker node"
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