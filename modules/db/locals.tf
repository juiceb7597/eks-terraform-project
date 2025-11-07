################################################################################
# Redis
################################################################################
locals {
  log_types = ["slow", "engine"]
}

################################################################################
# Security Group
################################################################################
locals {
  mysql_inbound_rules = {
    from_was_vpc = {
      from_port       = 3306
      to_port         = 3306
      protocol        = "tcp"
      security_groups = null
      cidr_blocks     = [var.was_vpc_cidr]
      description     = "Allow Redis access from WAS VPC"
    }
    from_shared_vpc = {
      from_port       = 3306
      to_port         = 3306
      protocol        = "tcp"
      security_groups = null
      cidr_blocks     = [var.shared_vpc_cidr]
      description     = "Allow Redis access from Shared VPC(for MGMT)"
    }
  }

  redis_inbound_rules = {
    from_was_vpc = {
      from_port       = 6379
      to_port         = 6379
      protocol        = "tcp"
      security_groups = null
      cidr_blocks     = [var.was_vpc_cidr]
      description     = "Allow Redis access from WAS VPC"
    }
    from_shared_vpc = {
      from_port       = 6379
      to_port         = 6379
      protocol        = "tcp"
      security_groups = null
      cidr_blocks     = [var.shared_vpc_cidr]
      description     = "Allow Redis access from Shared VPC(for MGMT)"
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