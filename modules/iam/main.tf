################################################################################
# IAM Role
################################################################################

resource "aws_iam_user" "this" {
  for_each = local.iam_resources

  name = "${each.value}-user"
  tags = var.tags
}

resource "aws_iam_group" "this" {
  for_each = local.iam_resources

  name = each.value
}

resource "aws_iam_user_group_membership" "this" {
  for_each = local.iam_resources

  user = aws_iam_user.this[each.key].name
  groups = [
    aws_iam_group.this[each.key].name
  ]
}

resource "aws_iam_group_policy_attachment" "sqs_full" {
  group      = aws_iam_group.this["sqs"].name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
}

resource "aws_iam_group_policy_attachment" "s3_full" {
  group      = aws_iam_group.this["s3"].name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

resource "aws_iam_role" "bastion_role" {
  name = "BastionRole"

  assume_role_policy = file("${path.module}/policies/ec2_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "mgmt_role" {
  name = "MGMTRole"

  assume_role_policy = file("${path.module}/policies/ec2_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "eks_cluster" {
  name = "AmazonEKSClusterRole"

  assume_role_policy = file("${path.module}/policies/eks_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "eks_node" {
  name = "AmazonEKSNodeRole"

  assume_role_policy = file("${path.module}/policies/ec2_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "rds_monitoring" {
  name = "AmazonRDSMonitoringRole"

  assume_role_policy = file("${path.module}/policies/rds_monitoring_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "pid_vpc_cni" {
  name = "AmazonVPCCNIRole"

  assume_role_policy = file("${path.module}/policies/pod_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "pid_ebs_csi" {
  name = "AmazonEBSCSIRole"

  assume_role_policy = file("${path.module}/policies/pod_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "pid_loadbalancer_controller" {
  name = "AmazonEKSLoadBalancerControllerRole"

  assume_role_policy = file("${path.module}/policies/pod_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "pid_adot_collector" {
  name = "AmazonADOTCollecotrRole"

  assume_role_policy = file("${path.module}/policies/pod_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_role" "karpenter_web" {
  name = "EKSWEBClusterKarpenterRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = var.web_oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.was_oidc_provider}:sub" = "system:serviceaccount:karpenter:karpenter"
            "${local.was_oidc_provider}:aud" = "sts.amazonaws.com"
          }
        }
        
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role" "karpenter_was" {
  name = "EKSWASClusterKarpenterRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = var.was_oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.was_oidc_provider}:sub" = "system:serviceaccount:karpenter:karpenter"
            "${local.was_oidc_provider}:aud" = "sts.amazonaws.com"
          }
        }
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role" "fargate" {
  name = "AmazonEKSFargatePodExecutionRole"

  assume_role_policy = file("${path.module}/policies/fargate_assume_role_policy.json")

  tags = var.tags
}

resource "aws_iam_policy" "eks_describe" {
  name        = "AmazonEKSDescribePolicy"
  description = "Allows describing EKS clusters"

  policy = file("${path.module}/policies/eks_describe_policy.json")

  tags = var.tags
}

resource "aws_iam_policy" "loadbalancer_controller" {
  name        = "AmazonEKSLoadBalancerControllerPolicy"
  description = "Allows Loadbalancer Controller to control AWS resources"

  policy = file("${path.module}/policies/loadbalancer_controller_policy.json")

  tags = var.tags
}

resource "aws_iam_policy" "karpenter_web" {
  name        = "AmazonEKSKarpenteWEBClusterPolicy"
  description = "Allows Karpenter to control AWS resources"

  policy = file("${path.module}/policies/karpenter_web_policy.json")

  tags = var.tags
}

resource "aws_iam_policy" "karpenter_was" {
  name        = "AmazonEKSKarpenterWASClusterPolicy"
  description = "Allows Karpenter to control AWS resources"

  policy = file("${path.module}/policies/karpenter_was_policy.json")

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "ssm" {
  for_each = local.iam_roles

  role       = each.value
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "bastion_cloudwatch" {
  role       = aws_iam_role.bastion_role.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

resource "aws_iam_role_policy_attachment" "mgmt_cloudwatch" {
  role       = aws_iam_role.bastion_role.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchFullAccessV2"
}

resource "aws_iam_role_policy_attachment" "mgmt_eks_describe" {
  role       = aws_iam_role.mgmt_role.name
  policy_arn = aws_iam_policy.eks_describe.arn
}

resource "aws_iam_role_policy_attachment" "mgmt_ecr" {
  role       = aws_iam_role.mgmt_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
}

resource "aws_iam_role_policy_attachment" "rds_monitoring" {
  role       = aws_iam_role.rds_monitoring.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}

resource "aws_iam_role_policy_attachment" "eks_cluster" {
  for_each = local.eks_cluster_policies

  role       = aws_iam_role.eks_cluster.name
  policy_arn = each.value
}

resource "aws_iam_role_policy_attachment" "eks_node" {
  for_each = local.eks_node_policies

  role       = aws_iam_role.eks_node.name
  policy_arn = each.value
}

resource "aws_iam_role_policy_attachment" "vpc_cni" {
  role       = aws_iam_role.pid_vpc_cni.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource "aws_iam_role_policy_attachment" "ebs_csi" {
  role       = aws_iam_role.pid_ebs_csi.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
}

resource "aws_iam_role_policy_attachment" "loadbalancer_controller" {
  role       = aws_iam_role.pid_loadbalancer_controller.name
  policy_arn = aws_iam_policy.loadbalancer_controller.arn
}

resource "aws_iam_role_policy_attachment" "adot_collector" {
  for_each = local.adot_collector_policies

  role       = aws_iam_role.pid_adot_collector.name
  policy_arn = each.value
}

resource "aws_iam_role_policy_attachment" "karpenter_web" {
  role       = aws_iam_role.karpenter_web.name
  policy_arn = aws_iam_policy.karpenter_web.arn
}

resource "aws_iam_role_policy_attachment" "karpenter_was" {
  role       = aws_iam_role.karpenter_was.name
  policy_arn = aws_iam_policy.karpenter_was.arn
}


resource "aws_iam_role_policy_attachment" "fargate" {
  role       = aws_iam_role.fargate.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy"
}

resource "aws_iam_instance_profile" "this" {
  for_each = local.instance_profiles

  name = each.value.name
  role = each.value.role
  tags = var.tags
}