terraform {
  backend "s3" {
    bucket  = # "s3-test-stg-an1-01"
    key     = # "terraform/terraform.tfstate"
    region  = # "ap-northeast-1"
    profile = # "test-stg"
    encrypt = # true
  }
}

module "network" {
  source = "./modules/network"

  ################################################################################
  # Common
  ################################################################################
  pjt_name = var.pjt_name
  region   = var.region
  tags     = var.tags
  azs      = var.azs
  az_ac01  = var.az_ac01
  first    = var.first

  ################################################################################
  # Resource Name
  ################################################################################
  aws     = var.aws
  shared  = var.shared
  web     = var.web
  was     = var.was
  db      = var.db
  redis   = var.redis
  mysql   = var.mysql
  worker  = var.worker
  bastion = var.bastion
  mgmt    = var.mgmt
  elb     = var.elb
  vpc     = var.vpc
  subnet  = var.subnet
  private = var.private
  public  = var.public
  nat     = var.nat
  eip     = var.eip
  igw     = var.igw
  nf      = var.nf
  rt      = var.rt
  hub     = var.hub
  tgw     = var.tgw
  tgwa    = var.tgwa
  tgwrt   = var.tgwrt
  nfp     = var.nfp
  nfr     = var.nfr
  sg      = var.sg
  pe      = var.pe
  eks     = var.eks

  ################################################################################
  # VPC
  ################################################################################
  shared_vpc_cidr = var.shared_vpc_cidr
  web_vpc_cidr    = var.web_vpc_cidr
  was_vpc_cidr    = var.was_vpc_cidr
  db_vpc_cidr     = var.db_vpc_cidr

  ################################################################################
  # Subnets
  ################################################################################
  shared_bastion_subnet_cidr = var.shared_bastion_subnet_cidr
  shared_tgw_subnet_cidr     = var.shared_tgw_subnet_cidr
  shared_nf_subnet_cidr      = var.shared_nf_subnet_cidr
  shared_mgmt_subnet_cidr    = var.shared_mgmt_subnet_cidr
  web_elb_subnet_cidr        = var.web_elb_subnet_cidr
  web_tgw_subnet_cidr        = var.web_tgw_subnet_cidr
  web_worker_subnet_cidr     = var.web_worker_subnet_cidr
  was_tgw_subnet_cidr        = var.was_tgw_subnet_cidr
  was_worker_subnet_cidr     = var.was_worker_subnet_cidr
  was_pe_subnet_cidr         = var.was_pe_subnet_cidr
  was_elb_subnet_cidr        = var.was_elb_subnet_cidr
  db_tgw_subnet_cidr         = var.db_tgw_subnet_cidr
  db_mysql_subnet_cidr       = var.db_mysql_subnet_cidr
  db_redis_subnet_cidr       = var.db_redis_subnet_cidr
  all_traffic_cidr           = var.all_traffic_cidr
  vpc_traffic_cidr           = var.vpc_traffic_cidr

  ################################################################################
  # Network Firewall
  ################################################################################
  nf_delete_protection   = var.nf_delete_protection
  domain_rule_al2023     = var.domain_rule_al2023
  domain_rule_shield     = var.domain_rule_shield
  domain_rule_acm        = var.domain_rule_acm
  domain_rule_dockerhub  = var.domain_rule_dockerhub
  domain_rule_quay       = var.domain_rule_quay
  domain_rule_iam        = var.domain_rule_iam
  pass_tls_rule          = var.pass_tls_rule
  allow_ntp_rule         = var.allow_ntp_rule
}

output "shared_vpc_id" {
  value = module.network.shared_vpc_id
}

output "db_vpc_id" {
  value = module.network.db_vpc_id
}

output "shared_bastion_subnet_zone_a_id" {
  value = module.network.shared_bastion_subnet_zone_a_id
}

output "shared_mgmt_subnet_zone_a_id" {
  value = module.network.shared_mgmt_subnet_zone_a_id
}

output "web_worker_subnet_id" {
  value = module.network.web_worker_subnet_id
}

output "was_worker_subnet_id" {
  value = module.network.was_worker_subnet_id
}

output "db_mysql_subnet_id" {
  value = module.network.db_mysql_subnet_id
}

output "db_redis_subnet_id" {
  value = module.network.db_redis_subnet_id
}

output "vpc_endpoints" {
  value = module.network.vpc_endpoints
}

module "compute" {
  source = "./modules/compute"
  ################################################################################
  # Common
  ################################################################################
  pjt_name = var.pjt_name
  region   = var.region
  tags     = var.tags
  azs      = var.azs
  az_ac01  = var.az_ac01
  first    = var.first
  second   = var.second

  ################################################################################
  # Resource Name
  ################################################################################
  aws     = var.aws
  bastion = var.bastion
  mgmt    = var.mgmt
  shared  = var.shared
  ec2     = var.ec2
  ebs     = var.ebs
  sg      = var.sg
  keypair = var.keypair
  eip     = var.eip
  web     = var.web
  was     = var.was
  eks     = var.eks
  elb     = var.elb

  ################################################################################
  # Instance
  ################################################################################
  ubuntu_release                  = var.ubuntu_release
  ubuntu_version                  = var.ubuntu_version
  shared_vpc_id                   = module.network.shared_vpc_id
  web_vpc_id                      = module.network.web_vpc_id
  was_vpc_id                      = module.network.was_vpc_id
  shared_bastion_subnet_zone_a_id = module.network.shared_bastion_subnet_zone_a_id
  shared_mgmt_subnet_zone_a_id    = module.network.shared_mgmt_subnet_zone_a_id
  bastion_profile_name            = module.iam.bastion_profile_name
  bastion_instance_type           = var.bastion_instance_type
  bastion_root_volume             = var.bastion_root_volume
  mgmt_profile_name               = module.iam.mgmt_profile_name
  mgmt_instance_type              = var.mgmt_instance_type
  mgmt_root_volume                = var.mgmt_root_volume
  mgmt_data_volumes               = var.mgmt_data_volumes

  ################################################################################
  # EKS
  ################################################################################
  admin_role_arn          = var.admin_role_arn
  cluster_role_arn        = module.iam.cluster_role_arn
  kubernetes_version      = var.kubernetes_version
  eks_deletion_protection = var.eks_deletion_protection
  web_worker_subnet_id    = module.network.web_worker_subnet_id
  was_worker_subnet_id    = module.network.was_worker_subnet_id
  mgmt_role_arn           = module.iam.mgmt_role_arn
  fargate_role_arn        = module.iam.fargate_role_arn
  vpc_traffic_cidr        = var.vpc_traffic_cidr
  adot_role_arn           = module.iam.adot_role_arn
  ebs_csi_role_arn        = module.iam.ebs_csi_role_arn
  vpc_cni_role_arn        = module.iam.vpc_cni_role_arn
  node_role_arn           = module.iam.node_role_arn

  ################################################################################
  # Security Group
  ################################################################################
  bastion_ingress_rules = var.bastion_ingress_rules
  web_vpc_cidr          = var.web_vpc_cidr
}

output "web_oidc_provider_arn" {
  value = module.compute.web_oidc_provider_arn
}

output "was_oidc_provider_arn" {
  value = module.compute.was_oidc_provider_arn
}

output "web_oidc_provider_url" {
  value = module.compute.web_oidc_provider_url
}

output "was_oidc_provider_url" {
  value = module.compute.was_oidc_provider_url
}


module "iam" {
  source = "./modules/iam"
  ################################################################################
  # Common
  ################################################################################
  tags = var.tags

  ################################################################################
  # IAM Role
  ################################################################################
  web_oidc_provider_arn = module.compute.web_oidc_provider_arn
  was_oidc_provider_arn = module.compute.was_oidc_provider_arn
  web_oidc_provider_url = module.compute.web_oidc_provider_url
  was_oidc_provider_url = module.compute.was_oidc_provider_url
}

output "bastion_profile_name" {
  value = module.iam.bastion_profile_name
}

output "mgmt_profile_name" {
  value = module.iam.mgmt_profile_name
}

output "cluster_role_arn" {
  value = module.iam.cluster_role_arn
}

output "mgmt_role_arn" {
  value = module.iam.mgmt_role_arn
}

output "node_role_arn" {
  value = module.iam.node_role_arn
}

output "rds_monitoring_role_arn" {
  value = module.iam.rds_monitoring_role_arn
}

output "fargate_role_arn" {
  value = module.iam.fargate_role_arn
}

output "adot_role_arn" {
  value = module.iam.adot_role_arn
}

output "ebs_csi_role_arn" {
  value = module.iam.ebs_csi_role_arn
}

output "vpc_cni_role_arn" {
  value = module.iam.vpc_cni_role_arn
}

module "dns" {
  source = "./modules/dns"
  ################################################################################
  # Common
  ################################################################################
  pjt_name = var.pjt_name
  region   = var.region
  tags     = var.tags
  first    = var.first

  ################################################################################
  # Resource Name
  ################################################################################
  phz = var.phz

  ################################################################################
  # Route53
  ################################################################################
  shared_vpc_id = module.network.shared_vpc_id
  web_vpc_id    = module.network.web_vpc_id
  was_vpc_id    = module.network.was_vpc_id
  vpc_endpoints = module.network.vpc_endpoints

}

module "db" {
  source = "./modules/db"
  ################################################################################
  # Common
  ################################################################################
  pjt_name = var.pjt_name
  region   = var.region
  tags     = var.tags
  first    = var.first

  ################################################################################
  # Resource Name
  ################################################################################
  aws         = var.aws
  mysql       = var.mysql
  redis       = var.redis
  sg          = var.sg
  pg          = var.pg
  subnetgroup = var.subnetgroup
  instance    = var.instance
  ################################################################################
  # MySQL
  ################################################################################
  mysql_engine_version    = var.mysql_engine_version
  mysql_instance_class    = var.mysql_instance_class
  mysql_allocated_storage = var.mysql_allocated_storage
  mysql_multi_az          = var.mysql_multi_az
  mysql_deletion_protection = var.mysql_deletion_protection
  mysql_family              = var.mysql_family
  mysql_parameters          = var.mysql_parameters
  mysql_username            = var.mysql_username
  mysql_password            = var.mysql_password
  mysql_maintenance_window  = var.mysql_maintenance_window
  mysql_subnet_id           = module.network.db_mysql_subnet_id
  rds_monitoring_role_arn   = module.iam.rds_monitoring_role_arn

  ################################################################################
  # Redis
  ################################################################################
  redis_engine_version       = var.redis_engine_version
  redis_maintenance_window   = var.redis_maintenance_window
  redis_node_type            = var.redis_node_type
  redis_num_cache_nodes      = var.redis_num_cache_nodes
  redis_parameter_group_name = var.redis_parameter_group_name
  redis_subnet_id            = module.network.db_redis_subnet_id
  redis_multi_az             = var.redis_multi_az

  ################################################################################
  # Security Group
  ################################################################################
  shared_vpc_cidr = var.shared_vpc_cidr
  was_vpc_cidr    = var.was_vpc_cidr
  db_vpc_id       = module.network.db_vpc_id

}

module "s3" {
  source = "./modules/s3"
  ################################################################################
  # Common
  ################################################################################
  pjt_name = var.pjt_name
  region   = var.region
  tags     = var.tags
  first    = var.first

  ################################################################################
  # Resource Name
  ################################################################################
  s3     = var.s3
  elb    = var.elb
  public = var.public
}

module "sqs" {
  source = "./modules/sqs"
  ################################################################################
  # Common
  ################################################################################
  tags = var.tags

}