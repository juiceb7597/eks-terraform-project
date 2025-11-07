################################################################################
# IAM Role
################################################################################

locals {
  iam_resources = {
    sqs = "test-sqs"
    s3  = "test-s3"
  }
  iam_roles = {
    bastion = aws_iam_role.bastion_role.name
    mgmt    = aws_iam_role.mgmt_role.name
  }
  instance_profiles = {
    bastion = {
      name = "BastionRoleProfile"
      role = aws_iam_role.bastion_role.name
    }
    mgmt = {
      name = "MGMTRoleProfile"
      role = aws_iam_role.mgmt_role.name
    }
    eksnode = {
      name = "EKSNodeRoleProfile"
      role = aws_iam_role.eks_node.name
    }
  }
  web_oidc_provider = replace(var.web_oidc_provider_url, "https://", "")
  was_oidc_provider = replace(var.was_oidc_provider_url, "https://", "")
  eks_cluster_policies = {
    cluster_policy          = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
    vpc_resource_controller = "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController"
  }
  eks_node_policies = {
    worker_node_policy = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
    cni_policy         = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
    ecr_read_only      = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
    ssm_policy         = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }
  adot_collector_policies = {
    cloudwatch = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
    xray       = "arn:aws:iam::aws:policy/AWSXrayWriteOnlyAccess"
  }
}