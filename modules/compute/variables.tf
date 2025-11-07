################################################################################
# Common
################################################################################

variable "pjt_name" {
  description = "Project name to be used on all the resources as identifier"
  type        = string
  # default     = ""
}

variable "region" {
  description = "Region where the resource(s) will be managed. Defaults to the Region set in the provider configuration"
  type        = string
  # default     = ""
}

variable "tags" {
  description = "Additional information for the all resources"
  type        = map(string)
  # default     = ""
}

variable "azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  # default     = []
}


variable "az_ac01" {
  description = "A list of availability zones carninal numbers in the region"
  type        = list(string)
  # default     = []
}

variable "first" {
  description = "The Cardinal number for resource name"
  type        = string
}

variable "second" {
  description = "The Cardinal number for resource name"
  type        = string
}


################################################################################
# Resource Name
################################################################################

variable "aws" {
  description = "The prefix of Cloudwatch Log Groups"
  type        = string
}

variable "shared" {
  description = "The Resource name related to shared reseources"
  type        = string
}

variable "bastion" {
  description = "The Resource name related to bastion"
  type        = string
}

variable "mgmt" {
  description = "The Resource name related to Instance for Management"
  type        = string
}

variable "elb" {
  description = "The Resource name related to ELB"
  type        = string
}

variable "ec2" {
  description = "The Resource name related to EC2 Instance"
  type        = string
}

variable "ebs" {
  description = "The Resource name related to EBS"
  type        = string
}

variable "sg" {
  description = "The Resource name related to SG"
  type        = string
}

variable "keypair" {
  description = "The Resource name related to KeyPair"
  type        = string
}

variable "eip" {
  description = "The Resource name related to EIP"
  type        = string
}

variable "eks" {
  description = "The Resource name related to EKS"
  type        = string
}

variable "web" {
  description = "The Resource name related to WEB resources"
  type        = string
}

variable "was" {
  description = "The Resource name related to WEB resources"
  type        = string
}

################################################################################
# Instance
################################################################################

variable "ubuntu_version" {
  description = "Ubuntu version codename"
  type        = string
  #default     = "noble"
}

variable "ubuntu_release" {
  description = "Ubuntu release version"
  type        = string
  #default     = "24.04"
}

variable "bastion_instance_type" {
  description = "The type of instance to start for Bastion"
  type        = string
  #default     = "t3.micro"
}

variable "mgmt_instance_type" {
  description = "The type of instance to start for MGMT Server"
  type        = string
  #default     = "t3.micro"
}

variable "shared_vpc_id" {
  description = "The Id of Shared VPC"
  type        = string
}

variable "web_vpc_id" {
  description = "The Id of WEB VPC"
  type        = string
}

variable "was_vpc_id" {
  description = "The Id of WAS VPC"
  type        = string
}

variable "shared_bastion_subnet_zone_a_id" {
  description = "The Subnet Id of Shared VPC Bastion Subnet in Zone A"
  type        = string
}

variable "shared_mgmt_subnet_zone_a_id" {
  description = "The Subnet Id of Shared VPC Bastion Subnet in Zone A"
  type        = string
}

variable "bastion_profile_name" {
  description = "The name of bastion profile"
  type        = string
}

variable "mgmt_profile_name" {
  description = "The name of MGMT profile"
  type        = string
}

variable "bastion_root_volume" {
  description = "Bastion root volume configuration"
  type = object({
    volume_type           = string
    volume_size           = number
    iops                  = number
    throughput            = number
    delete_on_termination = bool
    encrypted             = bool
  })
}

variable "mgmt_root_volume" {
  description = "Management root volume configuration"
  type = object({
    volume_type           = string
    volume_size           = number
    iops                  = number
    throughput            = number
    delete_on_termination = bool
    encrypted             = bool
  })
}

variable "mgmt_data_volumes" {
  description = "Management additional data volumes"
  type = object({
    device_name           = string
    volume_type           = string
    volume_size           = number
    iops                  = number
    throughput            = number
    delete_on_termination = bool
    encrypted             = bool
  })
}

################################################################################
# EKS
################################################################################

variable "admin_role_arn" {
  description = "The ARN of EKS Cluster Role"
  type        = string
}

variable "cluster_role_arn" {
  description = "The ARN of EKS Cluster Role"
  type        = string
}

variable "mgmt_role_arn" {
  description = "The ARN of MGMT Role"
  type        = string
}

variable "node_role_arn" {
  description = "The ARN of EKSNode Role"
  type        = string
}

variable "fargate_role_arn" {
  description = "The ARN of Fargate Role"
  type        = string
}

variable "adot_role_arn" {
  description = "The ARN of ADOT Role"
  type        = string
}

variable "ebs_csi_role_arn" {
  description = "The ARN of EBS CSI Role"
  type        = string
}

variable "vpc_cni_role_arn" {
  description = "The ARN of VPC CNI Role"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes `<major>.<minor>` version to use for the EKS cluster (i.e.: `1.33`)"
  type        = string
  #default     = null
}

variable "eks_deletion_protection" {
  description = "Whether to enable deletion protection for the cluster. When enabled, the cluster cannot be deleted unless deletion protection is first disabled"
  type        = bool
  #default     = null
}

variable "web_worker_subnet_id" {
  description = "Subnet ID of WEB worker nodes"
  type        = list(string)
  #default     = []
}

variable "was_worker_subnet_id" {
  description = "Subnet ID of WEB worker nodes"
  type        = list(string)
  #default     = []
}

################################################################################
# Security Group
################################################################################

variable "vpc_traffic_cidr" {
  description = "VPC traffic CIDR"
  type        = string
}

variable "web_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "bastion_ingress_rules" {
  description = "Bastion security group ingress rules"
  type = map(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
    description = string
  }))
  #default = {}
}