################################################################################
# MySQL
################################################################################

resource "aws_db_instance" "mysql" {

  identifier = "${var.mysql}-${var.pjt_name}-${var.region}-${var.first}"

  engine                   = "mysql"
  engine_version           = var.mysql_engine_version
  engine_lifecycle_support = "open-source-rds-extended-support-disabled"
  instance_class           = var.mysql_instance_class
  allocated_storage        = var.mysql_allocated_storage
  storage_type             = "gp3"
  storage_encrypted        = true

  username = var.mysql_username
  password = var.mysql_password
  port     = "13306"

  vpc_security_group_ids = [aws_security_group.mysql.id]
  db_subnet_group_name   = aws_db_subnet_group.mysql.name
  parameter_group_name   = aws_db_parameter_group.mysql.name
  network_type = "IPV4"
  multi_az     = var.mysql_multi_az
  publicly_accessible = false

  allow_major_version_upgrade = true
  auto_minor_version_upgrade  = true
  apply_immediately           = true
  maintenance_window          = var.mysql_maintenance_window # "sun:19:00-sun:19:30"

  copy_tags_to_snapshot = true
  skip_final_snapshot   = true

  performance_insights_enabled          = true
  performance_insights_retention_period = 7

  backup_retention_period = 7
  backup_window = "19:00-19:30"
  max_allocated_storage   = 1000
  monitoring_interval     = 60
  monitoring_role_arn     = var.rds_monitoring_role_arn
  database_insights_mode  = "standard"

  enabled_cloudwatch_logs_exports = ["audit", "error", "general", "slowquery"]

  deletion_protection      = var.mysql_deletion_protection
  delete_automated_backups = true

  tags = var.tags
}

resource "aws_db_parameter_group" "mysql" {

  name        = "${var.pg}-${var.mysql}-${replace(var.mysql_engine_version, ".", "")}-${var.pjt_name}-${var.region}-${var.first}"
  description = "DB Instance Parameter Group"
  family      = var.mysql_family

  dynamic "parameter" {
    for_each = var.mysql_parameters

    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = var.tags

}

resource "aws_db_subnet_group" "mysql" {
  name        = "${var.subnetgroup}-${var.mysql}-${var.pjt_name}-${var.region}-${var.first}"
  description = "MySQL Subnet Group"
  subnet_ids  = var.mysql_subnet_id

  tags = var.tags
}

################################################################################
# Redis
################################################################################

resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = "${var.redis}-${var.pjt_name}-${var.region}-${var.first}"
  description          = "Redis"

  engine               = "redis"
  engine_version       = var.redis_engine_version
  node_type            = var.redis_node_type
  port                 = 6379
  parameter_group_name = var.redis_parameter_group_name

  num_cache_clusters         = var.redis_num_cache_nodes
  automatic_failover_enabled = true
  multi_az_enabled           = var.redis_multi_az

  subnet_group_name  = aws_elasticache_subnet_group.redis.name
  security_group_ids = [aws_security_group.redis.id]

  snapshot_retention_limit = 1
  snapshot_window          = "20:00-21:00"

  maintenance_window = var.redis_maintenance_window

  dynamic "log_delivery_configuration" {
    for_each = {
      slow   = "slow-log"
      engine = "engine-log"
    }

    content {
      destination      = aws_cloudwatch_log_group.redis[log_delivery_configuration.key].name
      destination_type = "cloudwatch-logs"
      log_format       = "json"
      log_type         = log_delivery_configuration.value
    }
  }

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  auto_minor_version_upgrade = true

  tags = var.tags
}

resource "aws_elasticache_subnet_group" "redis" {
  name        = "${var.subnetgroup}-${var.redis}-${var.pjt_name}-${var.region}-${var.first}"
  description = "Redis Subnet"
  subnet_ids  = var.redis_subnet_id

  tags = var.tags
}


resource "aws_cloudwatch_log_group" "redis" {
  for_each = toset(local.log_types)

  name              = "/${var.aws}/${var.redis}/${var.instance}/${var.pjt_name}-${var.region}-${var.first}/${each.key}"
  retention_in_days = 90
  log_group_class   = "STANDARD"
  skip_destroy      = false

  tags = var.tags
}

################################################################################
# Security Group
################################################################################

resource "aws_security_group" "mysql" {
  name                   = "${var.mysql}-${var.sg}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "MySQL SG"
  vpc_id                 = var.db_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.mysql_inbound_rules

    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      security_groups = ingress.value.security_groups
      cidr_blocks     = ingress.value.cidr_blocks
      description     = ingress.value.description
    }
  }

  dynamic "egress" {
    for_each = local.allow_all_egress_rule

    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }

  tags = var.tags
}

resource "aws_security_group" "redis" {
  name                   = "${var.redis}-${var.sg}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "Redis SG"
  vpc_id                 = var.db_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.redis_inbound_rules

    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      security_groups = ingress.value.security_groups
      cidr_blocks     = ingress.value.cidr_blocks
      description     = ingress.value.description
    }
  }

  dynamic "egress" {
    for_each = local.allow_all_egress_rule

    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }

  tags = var.tags
}