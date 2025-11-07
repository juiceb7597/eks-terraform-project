################################################################################
# Instance
################################################################################

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-${var.ubuntu_release}-${var.ubuntu_version}-amd64-server-*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

################################################################################
# EKS
################################################################################
data "tls_certificate" "eks_web" {
  url = aws_eks_cluster.web.identity[0].oidc[0].issuer
}

data "tls_certificate" "eks_was" {
  url = aws_eks_cluster.web.identity[0].oidc[0].issuer
}

data "aws_eks_addon_version" "latest" {
  for_each = toset([
    "amazon-cloudwatch-observability",
    "coredns",
    "kube-proxy",
    "aws-ebs-csi-driver",
    "vpc-cni",
    "eks-pod-identity-agent",
    "aws-guardduty-agent",
    "metrics-server",
    "kube-state-metrics",
    "prometheus-node-exporter"
  ])

  addon_name         = each.key
  kubernetes_version = var.kubernetes_version
  most_recent        = true
}