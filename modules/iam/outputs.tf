output "bastion_profile_name" {
  description = "Bastion instance profile name"
  value       = aws_iam_instance_profile.this["bastion"].name
}

output "mgmt_profile_name" {
  description = "MGMT instance profile name"
  value       = aws_iam_instance_profile.this["mgmt"].name
}

output "cluster_role_arn" {
  description = "The ARN of EKS Cluster Role"
  value       = aws_iam_role.eks_cluster.arn
}

output "mgmt_role_arn" {
  description = "The ARN of MGMT Role"
  value       = aws_iam_role.mgmt_role.arn
}

output "node_role_arn" {
  description = "The ARN of EKSNode Role"
  value       = aws_iam_role.eks_node.arn
}

output "rds_monitoring_role_arn" {
  description = "The ARN of RDS Monitoring Role"
  value       = aws_iam_role.rds_monitoring.arn
}

output "fargate_role_arn" {
  description = "The ARN of Fargate Role"
  value       = aws_iam_role.fargate.arn
}

output "adot_role_arn" {
  description = "The ARN of ADOT Role"
  value       = aws_iam_role.pid_adot_collector.arn
}

output "ebs_csi_role_arn" {
  description = "The ARN of EBS CSI Role"
  value       = aws_iam_role.pid_ebs_csi.arn
}

output "vpc_cni_role_arn" {
  description = "The ARN of VPC CNI Role"
  value       = aws_iam_role.pid_vpc_cni.arn
}

output "loadbalancer_controller_role_arn" {
  description = "The ARN of LoadBalancer Controller Role"
  value       = aws_iam_role.pid_loadbalancer_controller.arn
}
