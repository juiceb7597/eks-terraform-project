################################################################################
# VPC
################################################################################

resource "aws_vpc" "shared" {
  cidr_block           = var.shared_vpc_cidr
  enable_dns_hostnames = true

  tags = merge(
    { "Name" = "${var.vpc}-${var.shared}-${var.pjt_name}-${var.region}" },
    var.tags
  )
}

resource "aws_vpc" "web" {
  cidr_block           = var.web_vpc_cidr
  enable_dns_hostnames = true

  tags = merge(
    { "Name" = "${var.vpc}-${var.web}-${var.pjt_name}-${var.region}" },
    var.tags
  )
}

resource "aws_vpc" "was" {
  cidr_block           = var.was_vpc_cidr
  enable_dns_hostnames = true

  tags = merge(
    { "Name" = "${var.vpc}-${var.was}-${var.pjt_name}-${var.region}" },
    var.tags
  )
}

resource "aws_vpc" "db" {
  cidr_block           = var.db_vpc_cidr
  enable_dns_hostnames = true

  tags = merge(
    { "Name" = "${var.vpc}-${var.db}-${var.pjt_name}-${var.region}" },
    var.tags
  )
}

################################################################################
# Subnets
################################################################################

resource "aws_subnet" "shared_bastion" {
  count = 2

  vpc_id            = aws_vpc.shared.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.shared_bastion_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.shared}-${var.bastion}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "shared_tgw" {
  count = 2

  vpc_id            = aws_vpc.shared.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.shared_tgw_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.shared}-${var.tgw}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "shared_nf" {
  count = 2

  vpc_id            = aws_vpc.shared.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.shared_nf_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.shared}-${var.nf}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "shared_mgmt" {
  count = 2

  vpc_id            = aws_vpc.shared.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.shared_mgmt_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.shared}-${var.mgmt}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "web_tgw" {
  count = 2

  vpc_id            = aws_vpc.web.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.web_tgw_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.web}-${var.tgw}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "web_elb" {
  count = 2

  vpc_id            = aws_vpc.web.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.web_elb_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.web}-${var.elb}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "web_private" {
  count = 2

  vpc_id            = aws_vpc.web.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.web_worker_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.web}-${var.worker}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    { "karpenter.sh/discovery" = "${var.eks}-${var.web}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_subnet" "was_tgw" {
  count = 2

  vpc_id            = aws_vpc.was.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.was_tgw_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.was}-${var.tgw}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "was_private" {
  count = 2

  vpc_id            = aws_vpc.was.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.was_worker_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.was}-${var.worker}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    { "karpenter.sh/discovery" = "${var.eks}-${var.was}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_subnet" "was_pe" {
  count = 2

  vpc_id            = aws_vpc.was.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.was_pe_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.was}-pe-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "was_elb" {
  count = 2

  vpc_id            = aws_vpc.was.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.was_elb_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.was}-${var.elb}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "db_tgw" {
  count = 2

  vpc_id            = aws_vpc.db.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.db_tgw_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.db}-${var.tgw}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "db_mysql" {
  count = 2

  vpc_id            = aws_vpc.db.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.db_mysql_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.db}-${var.mysql}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_subnet" "db_redis" {
  count = 2

  vpc_id            = aws_vpc.db.id
  availability_zone = element(var.azs, count.index)
  cidr_block        = element(var.db_redis_subnet_cidr, count.index)
  tags = merge(
    { "Name" = "${var.subnet}-${var.db}-${var.redis}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "shared_public" {
  count = 2

  vpc_id = aws_vpc.shared.id
  tags = merge(
    { "Name" = "${var.rt}-${var.shared}-${var.public}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "shared_nf" {
  count = 2

  vpc_id = aws_vpc.shared.id
  tags = merge(
    { "Name" = "${var.rt}-${var.shared}-${var.nf}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "shared_private" {
  count = 2

  vpc_id = aws_vpc.shared.id
  tags = merge(
    { "Name" = "${var.rt}-${var.shared}-${var.private}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "shared_tgw" {
  count = 2

  vpc_id = aws_vpc.shared.id
  tags = merge(
    { "Name" = "${var.rt}-${var.shared}-${var.tgw}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "web_elb" {
  count = 2

  vpc_id = aws_vpc.web.id
  tags = merge(
    { "Name" = "${var.rt}-${var.web}-${var.elb}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "web_private" {
  count = 2

  vpc_id = aws_vpc.web.id
  tags = merge(
    { "Name" = "${var.rt}-${var.web}-${var.private}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "was_elb" {
  count = 2

  vpc_id = aws_vpc.was.id
  tags = merge(
    { "Name" = "${var.rt}-${var.was}-${var.elb}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "was_private" {
  count = 2

  vpc_id = aws_vpc.was.id
  tags = merge(
    { "Name" = "${var.rt}-${var.was}-${var.private}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table" "db_private" {
  count = 2

  vpc_id = aws_vpc.db.id
  tags = merge(
    { "Name" = "${var.rt}-${var.db}-${var.private}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )
}

resource "aws_route_table_association" "shared_public" {
  count = 2

  subnet_id      = element(aws_subnet.shared_bastion[*].id, count.index)
  route_table_id = element(aws_route_table.shared_public[*].id, count.index)
}

resource "aws_route_table_association" "shared_nf" {
  count = 2

  subnet_id      = element(aws_subnet.shared_nf[*].id, count.index)
  route_table_id = element(aws_route_table.shared_nf[*].id, count.index)
}

resource "aws_route_table_association" "shared_private" {
  count = 6

  subnet_id = element(
    concat(
      aws_subnet.shared_mgmt[*].id
    ),
    count.index
  )
  route_table_id = element(
    aws_route_table.shared_private[*].id,
    count.index % 2
  )
}

resource "aws_route_table_association" "shared_tgw" {
  count = 2

  subnet_id = element(
    concat(
      aws_subnet.shared_tgw[*].id,
    ),
    count.index
  )
  route_table_id = element(
    aws_route_table.shared_tgw[*].id,
    count.index % 2
  )
}

resource "aws_route_table_association" "web_public" {
  count = 2

  subnet_id      = element(aws_subnet.web_elb[*].id, count.index)
  route_table_id = element(aws_route_table.web_elb[*].id, count.index)
}

resource "aws_route_table_association" "web_private" {
  count = 4

  subnet_id = element(
    concat(
      aws_subnet.web_tgw[*].id,
      aws_subnet.web_private[*].id
    ),
    count.index
  )
  route_table_id = element(
    aws_route_table.web_private[*].id,
    count.index % 2
  )
}

resource "aws_route_table_association" "was_elb" {
  count = 2

  subnet_id      = element(aws_subnet.was_elb[*].id, count.index)
  route_table_id = element(aws_route_table.was_elb[*].id, count.index)
}

resource "aws_route_table_association" "was_private" {
  count = 6

  subnet_id = element(
    concat(
      aws_subnet.was_pe[*].id,
      aws_subnet.was_tgw[*].id,
      aws_subnet.was_private[*].id
    ),
    count.index
  )
  route_table_id = element(
    aws_route_table.was_private[*].id,
    count.index % 2
  )
}

resource "aws_route_table_association" "db_private" {
  count = 6

  subnet_id = element(
    concat(
      aws_subnet.db_tgw[*].id,
      aws_subnet.db_mysql[*].id,
      aws_subnet.db_redis[*].id
    ),
    count.index
  )
  route_table_id = element(
    aws_route_table.db_private[*].id,
    count.index % 2
  )
}

resource "aws_route" "shared_public_igw" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_public[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  gateway_id             = aws_internet_gateway.shared.id
}

resource "aws_route" "shared_public_nf" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_public[*].id,
    count.index
  )
  destination_cidr_block = var.vpc_traffic_cidr
  vpc_endpoint_id = element([
    for status in aws_networkfirewall_firewall.nf.firewall_status[0].sync_states :
    status.attachment[0].endpoint_id
  ], count.index)
}

resource "aws_route" "shared_nf_nat" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_nf[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  nat_gateway_id         = element(aws_nat_gateway.shared[*].id, count.index)
}

resource "aws_route" "shared_nf_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_nf[*].id,
    count.index
  )
  destination_cidr_block = var.vpc_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}


resource "aws_route" "shared_tgw_nf" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_tgw[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  vpc_endpoint_id = element([
    for status in aws_networkfirewall_firewall.nf.firewall_status[0].sync_states :
    status.attachment[0].endpoint_id
  ], count.index)
}

resource "aws_route" "shared_tgw_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_tgw[*].id,
    count.index
  )
  destination_cidr_block = var.vpc_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "shared_private_nat" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_private[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  nat_gateway_id         = element(aws_nat_gateway.shared[*].id, count.index)
}

resource "aws_route" "shared_private_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.shared_private[*].id,
    count.index
  )
  destination_cidr_block = var.vpc_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "web_elb_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.web_elb[*].id,
    count.index
  )
  destination_cidr_block = var.vpc_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "web_elb_igw" {
  count = 2

  route_table_id = element(
    aws_route_table.web_elb[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  gateway_id             = aws_internet_gateway.web.id
}

resource "aws_route" "web_private_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.web_private[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "was_elb_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.was_elb[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "was_private_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.was_private[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

resource "aws_route" "db_private_tgw" {
  count = 2

  route_table_id = element(
    aws_route_table.db_private[*].id,
    count.index
  )
  destination_cidr_block = var.all_traffic_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.hub.id
  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.for_each
  ]
}

################################################################################
# Internet Gateway
################################################################################

resource "aws_internet_gateway" "shared" {
  vpc_id = aws_vpc.shared.id

  tags = merge(
    { "Name" = "${var.igw}-${var.shared}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_internet_gateway" "web" {
  vpc_id = aws_vpc.web.id

  tags = merge(
    { "Name" = "${var.igw}-${var.web}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

################################################################################
# NAT Gateway
################################################################################

resource "aws_eip" "nat" {
  count = 2

  domain = "vpc"
  tags = merge(
    { "Name" = "${var.eip}-${var.nat}${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )

  depends_on = [
    aws_internet_gateway.shared,
    aws_internet_gateway.web
  ]
}

resource "aws_nat_gateway" "shared" {
  count = 2

  allocation_id = element(aws_eip.nat[*].id, count.index)
  subnet_id     = element(aws_subnet.shared_bastion[*].id, count.index)
  tags = merge(
    { "Name" = "${var.nat}-${var.shared}-${var.pjt_name}-${var.region}-${element(var.az_ac01, count.index)}" },
    var.tags
  )

  depends_on = [
    aws_internet_gateway.shared,
    aws_internet_gateway.web
  ]
}

################################################################################
# Transit Gateway
################################################################################

resource "aws_ec2_transit_gateway" "hub" {
  default_route_table_association    = "enable"
  default_route_table_propagation    = "enable"
  auto_accept_shared_attachments     = "disable"
  multicast_support                  = "disable"
  vpn_ecmp_support                   = "enable"
  dns_support                        = "enable"
  security_group_referencing_support = "enable"

  tags = merge(
    { "Name" = "${var.tgw}-${var.hub}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_ec2_transit_gateway_vpc_attachment" "for_each" {
  for_each = local.tgw_attachments

  subnet_ids         = each.value.subnet_ids
  transit_gateway_id = aws_ec2_transit_gateway.hub.id
  vpc_id             = each.value.vpc_id

  dns_support                                     = "enable"
  ipv6_support                                    = "disable"
  appliance_mode_support                          = "disable"
  security_group_referencing_support              = "enable"
  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(
    { "Name" = "${var.tgwa}-${each.key}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_ec2_transit_gateway_route" "hub" {

  destination_cidr_block = var.all_traffic_cidr
  blackhole              = "false"

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.hub.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each["shared"].id
}


resource "aws_ec2_transit_gateway_route_table" "hub" {

  transit_gateway_id = aws_ec2_transit_gateway.hub.id

  tags = merge(
    { "Name" = "${var.tgwrt}-${var.hub}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_ec2_transit_gateway_route_table_association" "for_each" {
  for_each = aws_ec2_transit_gateway_vpc_attachment.for_each

  transit_gateway_attachment_id  = each.value.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.hub.id
}

resource "aws_ec2_transit_gateway_route_table_propagation" "for_each" {
  for_each = local.tgw_attachments

  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.for_each[each.key].id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.hub.id
}

################################################################################
# Network Firewall
################################################################################

resource "aws_networkfirewall_firewall" "nf" {

  availability_zone_change_protection = true
  delete_protection                   = var.nf_delete_protection
  enabled_analysis_types              = ["TLS_SNI", "HTTP_HOST"]
  firewall_policy_arn                 = aws_networkfirewall_firewall_policy.nf.arn
  firewall_policy_change_protection   = true
  name                                = "${var.nf}-${var.shared}-${var.pjt_name}-${var.region}-${var.first}"
  subnet_change_protection            = true
  dynamic "subnet_mapping" {
    for_each = aws_subnet.shared_nf[*].id

    content {
      subnet_id = subnet_mapping.value
    }
  }
  vpc_id = aws_vpc.shared.id

  tags = var.tags
}

resource "aws_networkfirewall_logging_configuration" "nf" {
  firewall_arn = aws_networkfirewall_firewall.nf.arn

  logging_configuration {
    dynamic "log_destination_config" {
      for_each = local.nf_log_configs

      content {
        log_destination = {
          logGroup = log_destination_config.value
        }
        log_destination_type = "CloudWatchLogs"
        log_type             = log_destination_config.key
      }
    }
  }
}

resource "aws_cloudwatch_log_group" "nf" {
  for_each = toset(local.log_types)

  name              = "/${var.aws}/${var.nf}/${var.nf}-${var.shared}-${var.pjt_name}-${var.region}-${var.first}/${each.key}"
  retention_in_days = 14
  log_group_class   = "STANDARD"
  skip_destroy      = false

  tags = var.tags
}

resource "aws_networkfirewall_firewall_policy" "nf" {
  name = "${var.nfp}-${var.shared}-${var.pjt_name}-${var.region}-${var.first}"

  firewall_policy {
    stateful_default_actions = ["aws:drop_established", "aws:alert_established"]

    stateful_engine_options {
      rule_order = "STRICT_ORDER"
    }

    stateless_default_actions          = ["aws:forward_to_sfe"]
    stateless_fragment_default_actions = ["aws:forward_to_sfe"]

    dynamic "stateful_rule_group_reference" {
      for_each = local.domain_rule_groups

      content {
        priority     = stateful_rule_group_reference.value.priority
        resource_arn = aws_networkfirewall_rule_group.domain_based[stateful_rule_group_reference.key].arn
      }
    }

    stateful_rule_group_reference {
      priority     = 1
      resource_arn = aws_networkfirewall_rule_group.pass_tls.arn
    }
    stateful_rule_group_reference {
      priority     = 2
      resource_arn = aws_networkfirewall_rule_group.ntp.arn
    }
  }

  tags = var.tags
}

resource "aws_networkfirewall_rule_group" "domain_based" {
  for_each = local.domain_rule_groups

  capacity = 20
  name     = "${var.nfr}-${each.key}-${var.pjt_name}-${var.region}-${var.first}"
  type     = "STATEFUL"

  rule_group {
    stateful_rule_options {
      rule_order = "STRICT_ORDER"
    }
    rules_source {
      rules_source_list {
        generated_rules_type = "ALLOWLIST"
        target_types         = ["HTTP_HOST", "TLS_SNI"]
        targets              = each.value.domains
      }
    }
  }

  tags = var.tags
}

resource "aws_networkfirewall_rule_group" "pass_tls" {
  capacity = 20
  name     = "${var.nfr}-pass-${var.pjt_name}-${var.region}-${var.first}"
  type     = "STATEFUL"

  rule_group {
    stateful_rule_options {
      rule_order = "STRICT_ORDER"
    }

    rules_source {
      rules_string = var.pass_tls_rule
    }
  }

  tags = var.tags
}

resource "aws_networkfirewall_rule_group" "ntp" {
  capacity = 20
  name     = "${var.nfr}-ntp-${var.pjt_name}-${var.region}-${var.first}"
  type     = "STATEFUL"

  rule_group {
    stateful_rule_options {
      rule_order = "STRICT_ORDER"
    }

    rules_source {
      rules_string = var.allow_ntp_rule
    }
  }

  tags = var.tags
}

################################################################################
# Endpoint(s)
################################################################################

resource "aws_vpc_endpoint" "this" {
  for_each = local.vpc_endpoints

  vpc_id              = aws_vpc.was.id
  service_name        = each.value.service_name
  vpc_endpoint_type   = "Interface"
  subnet_ids          = aws_subnet.was_pe[*].id
  security_group_ids  = [aws_security_group.was_pe.id]
  private_dns_enabled = false

  tags = merge(
    var.tags,
    {
      Name = "${var.pe}-${var.was}-${each.value.name_suffix}-${var.pjt_name}-${var.region}-${var.first}"
    }
  )
}

################################################################################
# Security Group
################################################################################

resource "aws_security_group" "was_pe" {
  name                   = "${var.was}-${var.sg}-${var.pe}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "WAS Private Endpoint SG"
  vpc_id                 = aws_vpc.was.id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.pe_inbound_rules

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