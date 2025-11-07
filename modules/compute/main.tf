################################################################################
# Instance
################################################################################

resource "aws_instance" "bastion" {
  ami               = data.aws_ami.ubuntu.id
  availability_zone = var.azs[0]
  credit_specification {
    cpu_credits = "standard"
  }

  iam_instance_profile                 = var.bastion_profile_name
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = var.bastion_instance_type
  key_name                             = aws_key_pair.bastion.key_name

  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
  }

  monitoring = false
  root_block_device {
    volume_type           = var.bastion_root_volume.volume_type
    volume_size           = var.bastion_root_volume.volume_size
    iops                  = var.bastion_root_volume.iops
    throughput            = var.bastion_root_volume.throughput
    delete_on_termination = var.bastion_root_volume.delete_on_termination
    encrypted             = var.bastion_root_volume.encrypted
    tags = merge(
      { Name = "${var.ebs}-${var.bastion}-${var.pjt_name}-${var.region}-${var.first}" },
      var.tags
    )
  }

  source_dest_check = true
  subnet_id         = var.shared_bastion_subnet_zone_a_id
  tags = merge(
    { "Name" = "${var.ec2}-${var.bastion}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
  user_data              = filebase64("${path.module}/userdata/bastion.sh")
  vpc_security_group_ids = [aws_security_group.bastion.id]
}

resource "aws_instance" "mgmt" {
  ami               = data.aws_ami.ubuntu.id
  availability_zone = var.azs[0]
  credit_specification {
    cpu_credits = "standard"
  }

  iam_instance_profile                 = var.mgmt_profile_name
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = var.mgmt_instance_type
  key_name                             = aws_key_pair.bastion.key_name


  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
  }

  monitoring = false
  root_block_device {
    volume_type           = var.mgmt_root_volume.volume_type
    volume_size           = var.mgmt_root_volume.volume_size
    iops                  = var.mgmt_root_volume.iops
    throughput            = var.mgmt_root_volume.throughput
    delete_on_termination = var.mgmt_root_volume.delete_on_termination
    encrypted             = var.mgmt_root_volume.encrypted
    tags = merge(
      { Name = "${var.ebs}-${var.mgmt}-${var.pjt_name}-${var.region}-${var.first}" },
      var.tags
    )
  }

  ebs_block_device {
    device_name           = var.mgmt_data_volumes.device_name
    volume_type           = var.mgmt_data_volumes.volume_type
    volume_size           = var.mgmt_data_volumes.volume_size
    iops                  = var.mgmt_data_volumes.iops
    throughput            = var.mgmt_data_volumes.throughput
    delete_on_termination = var.mgmt_data_volumes.delete_on_termination
    encrypted             = var.mgmt_data_volumes.encrypted
    tags = merge(
      { Name = "${var.ebs}-${var.mgmt}-${var.pjt_name}-${var.region}-${var.second}" },
      var.tags
    )
  }

  source_dest_check = true
  subnet_id         = var.shared_mgmt_subnet_zone_a_id
  tags = merge(
    { "Name" = "${var.ec2}-${var.mgmt}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
  user_data              = filebase64("${path.module}/userdata/mgmt.sh")
  vpc_security_group_ids = [aws_security_group.mgmt.id]
  depends_on = [
    aws_eks_cluster.web,
    aws_eks_cluster.was
  ]
}

################################################################################
# EIP
################################################################################

resource "aws_eip" "bastion" {
  domain = "vpc"
  tags = merge(
    { "Name" = "${var.eip}-${var.bastion}${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_eip_association" "eip_assoc" {
  instance_id   = aws_instance.bastion.id
  allocation_id = aws_eip.bastion.id
}

################################################################################
# Keypair
################################################################################

resource "tls_private_key" "bastion" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "bastion" {
  key_name   = "${var.keypair}-${var.pjt_name}-${var.region}-${var.first}"
  public_key = tls_private_key.bastion.public_key_openssh

  tags = var.tags
}

resource "local_file" "private_key" {
  content         = tls_private_key.bastion.private_key_pem
  filename        = "${path.module}/${var.keypair}-${var.pjt_name}-${var.region}-${var.first}.pem"
  file_permission = "0400"
}

################################################################################
# EKS
################################################################################

resource "aws_eks_cluster" "web" {

  name                          = "${var.eks}-${var.web}-${var.pjt_name}-${var.region}-${var.first}"
  role_arn                      = var.cluster_role_arn
  version                       = var.kubernetes_version
  enabled_cluster_log_types     = ["audit", "api", "authenticator", "controllerManager", "scheduler"]
  deletion_protection           = var.eks_deletion_protection
  bootstrap_self_managed_addons = true
  force_update_version          = false

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = false
  }

  vpc_config {
    #security_group_ids      = aws_eks_cluster.web.vpc_config[0].cluster_security_group_id
    subnet_ids              = var.web_worker_subnet_id
    endpoint_private_access = "true"
    endpoint_public_access  = "false"
  }

  upgrade_policy {
    support_type = "STANDARD"
  }

  tags = var.tags

}

resource "aws_eks_cluster" "was" {

  name                          = "${var.eks}-${var.was}-${var.pjt_name}-${var.region}-${var.first}"
  role_arn                      = var.cluster_role_arn
  version                       = var.kubernetes_version
  enabled_cluster_log_types     = ["audit", "api", "authenticator", "controllerManager", "scheduler"]
  deletion_protection           = var.eks_deletion_protection
  bootstrap_self_managed_addons = true
  force_update_version          = false

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = false
  }

  vpc_config {
    #security_group_ids      = aws_eks_cluster.was.vpc_config[0].cluster_security_group_id
    subnet_ids              = var.was_worker_subnet_id
    endpoint_private_access = "true"
    endpoint_public_access  = "false"
  }

  upgrade_policy {
    support_type = "STANDARD"
  }

  tags = var.tags

}

resource "aws_iam_openid_connect_provider" "eks_web" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks_web.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.web.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "eks_was" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks_was.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.was.identity[0].oidc[0].issuer
}

resource "aws_eks_access_entry" "web_mgmt" {

  cluster_name  = aws_eks_cluster.web.id
  principal_arn = var.mgmt_role_arn
  type          = "STANDARD"

  tags = var.tags
}

resource "aws_eks_access_entry" "web_admin" {

  cluster_name  = aws_eks_cluster.web.id
  principal_arn = var.admin_role_arn
  type          = "STANDARD"

  tags = var.tags
}

resource "aws_eks_access_entry" "web_worker" {

  cluster_name  = aws_eks_cluster.web.id
  principal_arn = var.node_role_arn
  type          = "EC2_LINUX"

  tags = var.tags
}

resource "aws_eks_access_entry" "was_worker" {

  cluster_name  = aws_eks_cluster.was.id
  principal_arn = var.node_role_arn
  type          = "EC2_LINUX"

  tags = var.tags
}

resource "aws_eks_access_entry" "was_mgmt" {

  cluster_name  = aws_eks_cluster.was.id
  principal_arn = var.mgmt_role_arn
  type          = "STANDARD"

  tags = var.tags
}

resource "aws_eks_access_entry" "was_admin" {

  cluster_name  = aws_eks_cluster.was.id
  principal_arn = var.admin_role_arn
  type          = "STANDARD"

  tags = var.tags
}



resource "aws_eks_access_policy_association" "web_mgmt" {
  access_scope {
    type = "cluster"
  }

  cluster_name = aws_eks_cluster.web.id

  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = var.mgmt_role_arn

  depends_on = [
    aws_eks_access_entry.web_mgmt,
  ]
}

resource "aws_eks_access_policy_association" "web_admin" {
  access_scope {
    type = "cluster"
  }

  cluster_name = aws_eks_cluster.web.id

  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = var.admin_role_arn

  depends_on = [
    aws_eks_access_entry.web_admin,
  ]
}

resource "aws_eks_access_policy_association" "was_mgmt" {
  access_scope {
    type = "cluster"
  }

  cluster_name = aws_eks_cluster.was.id

  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = var.mgmt_role_arn

  depends_on = [
    aws_eks_access_entry.was_mgmt,
  ]
}

resource "aws_eks_access_policy_association" "was_admin" {
  access_scope {
    type = "cluster"
  }

  cluster_name = aws_eks_cluster.was.id

  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = var.admin_role_arn

  depends_on = [
    aws_eks_access_entry.was_admin,
  ]
}

resource "aws_eks_pod_identity_association" "adot_collector" {
  for_each = local.clusters

  cluster_name    = each.value.cluster_name
  namespace       = "opentelemetry-operator-system"
  service_account = "adot-collector"
  role_arn        = var.adot_role_arn

  depends_on = [aws_eks_addon.pod_identity]
}

resource "aws_eks_addon" "pod_identity" {
  for_each = local.clusters

  cluster_name  = each.value.cluster_name
  addon_name    = "eks-pod-identity-agent"
  addon_version = data.aws_eks_addon_version.latest["eks-pod-identity-agent"].version

  depends_on = [aws_instance.mgmt]
  tags       = var.tags
}

resource "aws_eks_addon" "coredns" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "coredns"
  addon_version               = data.aws_eks_addon_version.latest["coredns"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  configuration_values = jsonencode({
    autoScaling = {
      enabled     = true
      minReplicas = 2
      maxReplicas = 10
    }
  })

  depends_on = [aws_instance.mgmt]
  tags       = var.tags
}

resource "aws_eks_addon" "kube_proxy" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "kube-proxy"
  addon_version               = data.aws_eks_addon_version.latest["kube-proxy"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  depends_on = [aws_instance.mgmt]
  tags       = var.tags

}

resource "aws_eks_addon" "vpc_cni" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "vpc-cni"
  addon_version               = data.aws_eks_addon_version.latest["vpc-cni"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  configuration_values = jsonencode({
    env = {
      AWS_VPC_K8S_CNI_EXTERNALSNAT = "true"
    }
  })
  pod_identity_association {
    role_arn = var.vpc_cni_role_arn
    service_account = "aws-node"
  }

  tags = var.tags

  depends_on = [
    aws_eks_addon.pod_identity,
    aws_instance.mgmt
  ]
}

resource "aws_eks_addon" "ebs_csi" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "aws-ebs-csi-driver"
  addon_version               = data.aws_eks_addon_version.latest["aws-ebs-csi-driver"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  pod_identity_association {
    role_arn = var.ebs_csi_role_arn
    service_account = "ebs-csi-controller-sa"
  }

  tags = var.tags

  depends_on = [
    aws_eks_addon.pod_identity,
    aws_instance.mgmt
  ]
}

resource "aws_eks_addon" "cloudwatch_observability" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "amazon-cloudwatch-observability"
  addon_version               = data.aws_eks_addon_version.latest["amazon-cloudwatch-observability"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  pod_identity_association {
    role_arn = var.adot_role_arn
    service_account = "cloudwatch-agent"
  }

  tags = var.tags

  depends_on = [
    aws_eks_addon.pod_identity,
    aws_instance.mgmt
  ]
}

resource "aws_eks_addon" "metrics_server" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "metrics-server"
  addon_version               = data.aws_eks_addon_version.latest["metrics-server"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  depends_on = [aws_instance.mgmt]
  tags       = var.tags
}

resource "aws_eks_addon" "kube_state_metrics" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "kube-state-metrics"
  addon_version               = data.aws_eks_addon_version.latest["kube-state-metrics"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  depends_on = [aws_instance.mgmt]
  tags       = var.tags
}

resource "aws_eks_addon" "prometheus_node_exporter" {
  for_each = local.clusters

  cluster_name                = each.value.cluster_name
  addon_name                  = "prometheus-node-exporter"
  addon_version               = data.aws_eks_addon_version.latest["prometheus-node-exporter"].version
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  depends_on = [aws_instance.mgmt]
  tags       = var.tags
}

resource "aws_eks_fargate_profile" "by_cluster" {
  for_each = local.clusters

  cluster_name           = each.value.cluster_name
  fargate_profile_name   = "karpenter"
  pod_execution_role_arn = var.fargate_role_arn
  subnet_ids             = each.value.subnet_ids

  selector {
    namespace = "karpenter"
  }

  depends_on = [
    aws_eks_cluster.web,
    aws_eks_cluster.was
  ]

  tags = var.tags
}

################################################################################
# Security Group
################################################################################

resource "aws_security_group" "bastion" {
  name                   = "${var.shared}-${var.sg}-${var.bastion}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "Bastion SG"
  vpc_id                 = var.shared_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = var.bastion_ingress_rules

    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
      description = ingress.value.description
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
  tags = merge(
    { "Name" = "${var.shared}-${var.sg}-${var.bastion}${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_security_group" "mgmt" {
  name                   = "${var.shared}-${var.sg}-${var.mgmt}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "MGMT SG"
  vpc_id                 = var.shared_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.mgmt_ingress_rules

    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      security_groups = ingress.value.security_groups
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
  tags = merge(
    { "Name" = "${var.shared}-${var.sg}-${var.mgmt}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_security_group" "web_elb" {
  name                   = "${var.web}-${var.sg}-${var.elb}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "WEB ELB SG"
  vpc_id                 = var.web_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.web_elb_ingress_rules

    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
      description = ingress.value.description
    }
  }

  dynamic "egress" {
    for_each = local.web_elb_egress_rules

    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }
  tags = merge(
    { "Name" = "${var.web}-${var.sg}-${var.elb}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_security_group" "was_elb" {
  name                   = "${var.was}-${var.sg}-${var.elb}-${var.pjt_name}-${var.region}-${var.first}"
  description            = "WAS ELB SG"
  vpc_id                 = var.was_vpc_id
  revoke_rules_on_delete = false

  dynamic "ingress" {
    for_each = local.was_elb_ingress_rules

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
    for_each = local.was_elb_egress_rules

    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }

  tags = merge(
    { "Name" = "${var.was}-${var.sg}-${var.elb}-${var.pjt_name}-${var.region}-${var.first}" },
    var.tags
  )
}

resource "aws_security_group_rule" "web_cluster_ingress" {
  for_each = local.web_cluster_ingress_rules

  type                     = "ingress"
  from_port                = each.value.from_port
  to_port                  = each.value.to_port
  protocol                 = each.value.protocol
  source_security_group_id = each.value.security_groups[0]
  description              = each.value.description
  security_group_id        = aws_eks_cluster.web.vpc_config[0].cluster_security_group_id
}

resource "aws_security_group_rule" "was_cluster_ingress" {
  for_each = local.was_cluster_ingress_rules

  type                     = "ingress"
  from_port                = each.value.from_port
  to_port                  = each.value.to_port
  protocol                 = each.value.protocol
  source_security_group_id = each.value.security_groups[0]
  description              = each.value.description
  security_group_id        = aws_eks_cluster.was.vpc_config[0].cluster_security_group_id
}