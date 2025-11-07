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

variable "eip" {
  description = "The Resource name related to EIP"
  type        = string
}

variable "nat" {
  description = "The Resource name related to NAT GW"
  type        = string
}

variable "igw" {
  description = "The Resource name related to IGW"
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

variable "sg" {
  description = "The Resource name related to SG"
  type        = string
}

variable "pe" {
  description = "The Resource name related to Private Endpoint"
  type        = string
}

variable "eks" {
  description = "The Resource name related to EKS"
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
# Transit Gateway
################################################################################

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