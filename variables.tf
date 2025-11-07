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

variable "web" {
  description = "The Resource name related to web"
  type        = string
}

variable "was" {
  description = "The Resource name related to was"
  type        = string
}

variable "db" {
  description = "The Resource name related to db"
  type        = string
}

variable "redis" {
  description = "The Resource name related to redis"
  type        = string
}

variable "mysql" {
  description = "The Resource name related to mysql"
  type        = string
}

variable "worker" {
  description = "The Resource name related to worker node"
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

variable "vpc" {
  description = "The Resource name related to vpc"
  type        = string
}

variable "subnet" {
  description = "The Resource name related to subnet"
  type        = string
}

variable "private" {
  description = "The Resource name related to private resources"
  type        = string
}

variable "public" {
  description = "The Resource name related to public resources"
  type        = string
}

variable "nf" {
  description = "The Resource name related to NF"
  type        = string
}

variable "rt" {
  description = "The Resource name related to routing tables"
  type        = string
}

variable "tgw" {
  description = "The Resource name related to TGW"
  type        = string
}

variable "igw" {
  description = "The Resource name related to IGW"
  type        = string
}

variable "eip" {
  description = "The Resource name related to EIP"
  type        = string
}

variable "nat" {
  description = "The Resource name related to NAT GW"
  type        = string
}

variable "hub" {
  description = "The Resource name related to main TGW"
  type        = string
}

variable "tgwa" {
  description = "The Resource name related to TGW attachment"
  type        = string
}

variable "tgwrt" {
  description = "The Resource name related to TGW routing tables"
  type        = string
}

variable "nfp" {
  description = "The Resource name related to NF Policy"
  type        = string
}

variable "nfr" {
  description = "The Resource name related to NF Rule Group"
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

variable "keypair" {
  description = "The Resource name related to KeyPair"
  type        = string
}

variable "sg" {
  description = "The Resource name related to SG"
  type        = string
}

variable "eks" {
  description = "The Resource name related to EKS"
  type        = string
}

variable "phz" {
  description = "The Resource name related to Private Hosted Zones"
  type        = string
}

variable "pe" {
  description = "The Resource name related to Private Endpoint"
  type        = string
}

variable "instance" {
  description = "The Resource name related to Instance"
  type        = string
}

variable "pg" {
  description = "The Resource name related to DB Parameter Group resources"
  type        = string
}

variable "subnetgroup" {
  description = "The Resource name related to DB Subnet Group resources"
  type        = string
}

variable "s3" {
  description = "The Resource name related to S3 reseources"
  type        = string
}

################################################################################
# VPC
################################################################################

variable "shared_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "web_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "was_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "db_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "all_traffic_cidr" {
  description = "All traffic CIDR"
  type        = string
}

variable "vpc_traffic_cidr" {
  description = "VPC traffic CIDR"
  type        = string
}

################################################################################
# Shared VPC Subnets
################################################################################

variable "shared_bastion_subnet_cidr" {
  description = "The IPv4 CIDR block for the Bastion Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "shared_tgw_subnet_cidr" {
  description = "The IPv4 CIDR block for the TGW Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "shared_nf_subnet_cidr" {
  description = "The IPv4 CIDR block for the NF Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "shared_mgmt_subnet_cidr" {
  description = "The IPv4 CIDR block for the MGMT Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

################################################################################
# WEB VPC Subnets
################################################################################

variable "web_elb_subnet_cidr" {
  description = "The IPv4 CIDR block for the ELB Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "web_tgw_subnet_cidr" {
  description = "The IPv4 CIDR block for the TGW Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "web_worker_subnet_cidr" {
  description = "The IPv4 CIDR block for the worker node Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

################################################################################
# WAS VPC Subnets
################################################################################

variable "was_tgw_subnet_cidr" {
  description = "The IPv4 CIDR block for the TGW Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "was_worker_subnet_cidr" {
  description = "The IPv4 CIDR block for the worker node Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "was_pe_subnet_cidr" {
  description = "The IPv4 CIDR block for the private endpoint Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "was_elb_subnet_cidr" {
  description = "The IPv4 CIDR block for the ELB Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

################################################################################
# DB VPC Subnets
################################################################################

variable "db_tgw_subnet_cidr" {
  description = "The IPv4 CIDR block for the TGW Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "db_mysql_subnet_cidr" {
  description = "The IPv4 CIDR block for the MySQL Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "db_redis_subnet_cidr" {
  description = "The IPv4 CIDR block for the Redis Subnets"
  type        = list(string)
  # default = ["10.0.1.0/24", "10.0.2.0/24"]
}

################################################################################
# Network Firewall
################################################################################

variable "domain_rule_al2023" {
  description = "Allowed URL for al2023"
  type        = list(string)
}

variable "domain_rule_shield" {
  description = "Allowed URL for shield"
  type        = list(string)
}

variable "domain_rule_acm" {
  description = "Allowed URL for acm"
  type        = list(string)
}

variable "domain_rule_dockerhub" {
  description = "Allowed URL for dockerhub"
  type        = list(string)
}

variable "domain_rule_quay" {
  description = "Allowed URL for quay"
  type        = list(string)
}

variable "domain_rule_iam" {
  description = "Allowed URL for IAM API"
  type        = list(string)
}

variable "nf_delete_protection" {
  description = "A boolean flag indicating whether it is possible to delete the firewall. Defaults to `true`"
  type        = bool
}

variable "pass_tls_rule" {
  description = "TLS pass rule"
  type        = string
}

variable "allow_ntp_rule" {
  description = "NTP pass rule"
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

#############################################################
# MySQL
################################################################################

variable "mysql_engine_version" {
  description = "The engine version to use"
  type        = string
  #default     = null
}

variable "mysql_instance_class" {
  description = "The instance type of the RDS instance"
  type        = string
  #default     = null
}

variable "mysql_allocated_storage" {
  description = "The allocated storage in gigabytes"
  type        = number
  #default     = null
}

variable "mysql_multi_az" {
  description = "Specifies if the RDS instance is multi-AZ"
  type        = bool
  #default     = false
}

/*
variable "mysql_iops" {
  description = "The amount of provisioned IOPS. Setting this implies a storage_type of 'io1' or `gp3`. See `notes` for limitations regarding this variable for `gp3`"
  type        = number
  #default     = null
}

variable "mysql_storage_throughput" {
  description = "Storage throughput value for the DB instance. This setting applies only to the `gp3` storage type. See `notes` for limitations regarding this variable for `gp3`"
  type        = number
  #default     = null
}
*/

variable "mysql_deletion_protection" {
  description = "The database can't be deleted when this value is set to true."
  type        = bool
  #default     = false
}

variable "mysql_family" {
  description = "The family of the DB parameter group"
  type        = string
  #default     = null
}

variable "mysql_parameters" {
  description = "MySQL database parameters"
  type = list(object({
    name         = string
    value        = string
    apply_method = string
  }))
}

variable "mysql_username" {
  description = "Username for the master DB user"
  type        = string
  #default     = null
}

variable "mysql_password" {
  description = "Password for the master DB user. Note that this may show up in logs, and it will be stored in the state file"
  type        = string
  #default     = null
}

variable "mysql_maintenance_window" {
  description = "The window to perform maintenance in. Syntax: 'ddd:hh24:mi-ddd:hh24:mi'. Eg: 'Mon:00:00-Mon:03:00'"
  type        = string
  #default     = null
}

################################################################################
# Redis
################################################################################

variable "redis_engine_version" {
  description = "Version number of the cache engine to be used. If not set, defaults to the latest version"
  type        = string
  #default     = null
}

variable "redis_maintenance_window" {
  description = "Specifies the weekly time range for when maintenance on the cache cluster is performed. The format is `ddd:hh24:mi-ddd:hh24:mi` (24H Clock UTC)"
  type        = string
  #default     = null
}


variable "redis_node_type" {
  description = "The instance class used. For Memcached, changing this value will re-create the resource"
  type        = string
  #default     = null
}

variable "redis_num_cache_nodes" {
  description = "The initial number of cache nodes that the cache cluster will have. For Redis, this value must be 1. For Memcached, this value must be between 1 and 40. If this number is reduced on subsequent runs, the highest numbered nodes will be removed"
  type        = number
  #default     = 1
}

variable "redis_parameter_group_name" {
  description = "The name of the parameter group. If `create_parameter_group` is `true`, this is the name assigned to the parameter group created. Otherwise, this is the name of an existing parameter group"
  type        = string
  #default     = null
}

variable "redis_multi_az" {
  description = "Specifies if the RDS instance is multi-AZ"
  type        = bool
  #default     = false
}

################################################################################
# Security Group
################################################################################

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