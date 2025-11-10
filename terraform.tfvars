################################################################################
# Common
################################################################################

pjt_name = #"test-stg"
region   = #"an1"
azs      = #["ap-northeast-1a", "ap-northeast-1c"]
az_ac01  = #["a-01", "c-01"]
tags     = #{ Env = "stg", Project = "test" }
first    = #"01"
second   = #"02"

################################################################################
# Resource Name
################################################################################

aws         = "aws"
shared      = "shared"
web         = "web"
was         = "was"
db          = "db"
redis       = "redis"
mysql       = "mysql"
worker      = "worker"
bastion     = "bastion"
mgmt        = "mgmt"
elb         = "elb"
vpc         = "vpc"
subnet      = "subnet"
eip         = "eip"
nat         = "nat"
igw         = "igw"
private     = "private"
public      = "public"
nf          = "nf"
rt          = "rt"
hub         = "hub"
tgw         = "tgw"
tgwa        = "tgwa"
tgwrt       = "tgwrt"
nfp         = "nfp"
nfr         = "nfr"
ec2         = "ec2"
ebs         = "ebs"
sg          = "sg"
keypair     = "keypair"
eks         = "eks"
phz         = "phz"
pe          = "pe"
pg          = "pg"
subnetgroup = "subnetgroup"
instance    = "instance"
s3          = "s3"

################################################################################
# Network - VPC
################################################################################

shared_vpc_cidr = #"10.100.0.0/16"
web_vpc_cidr    = #"10.110.0.0/16"
was_vpc_cidr    = #"10.120.0.0/16"
db_vpc_cidr     = #"10.130.0.0/16"

################################################################################
# Network - Subnets
################################################################################

shared_bastion_subnet_cidr = #["10.100.0.0/24", "10.100.10.0/24"]
shared_tgw_subnet_cidr     = #["10.100.101.0/28", "10.100.102.0/28"]
shared_nf_subnet_cidr      = #["10.100.105.0/28", "10.100.106.0/28"]
shared_mgmt_subnet_cidr    = #["10.100.110.0/24", "10.100.120.0/24"]
web_elb_subnet_cidr        = #["10.110.0.0/27", "10.110.10.0/27"]
web_tgw_subnet_cidr        = #["10.110.101.0/28", "10.110.102.0/28"]
web_worker_subnet_cidr     = #["10.110.110.0/23", "10.110.120.0/23"]
was_tgw_subnet_cidr        = #["10.120.101.0/28", "10.120.102.0/28"]
was_worker_subnet_cidr     = #["10.120.110.0/23", "10.120.120.0/23"]
was_pe_subnet_cidr         = #["10.120.130.0/26", "10.120.140.0/26"]
was_elb_subnet_cidr        = #["10.120.150.0/27", "10.120.160.0/27"]
db_tgw_subnet_cidr         = #["10.130.101.0/28", "10.130.102.0/28"]
db_mysql_subnet_cidr       = #["10.130.110.0/24", "10.130.120.0/24"]
db_redis_subnet_cidr       = #["10.130.130.0/24", "10.130.140.0/24"]
all_traffic_cidr           = #"0.0.0.0/0"
vpc_traffic_cidr           = #"10.0.0.0/8"

################################################################################
# Network - Network Firewall
################################################################################

nf_delete_protection   = #"true"
domain_rule_al2023     = #["al2023-repos-ap-northeast-1-de612dc2.s3.dualstack.ap-northeast-1.amazonaws.com"]
domain_rule_shield     = #[".shield.us-east-1.amazonaws.com"]
domain_rule_acm        = #[".acm.ap-northeast-1.amazonaws.com"]
domain_rule_dockerhub  = #[".docker.io"]
domain_rule_quay       = #[".quay.io"]
domain_rule_iam        = #[".iam.amazonaws.com"]
pass_tls_rule          = #"pass tls any any -> any any (msg:\"Passing all TLS traffic and logging as alert\"; alert; sid:100001; rev:1;)"
allow_ntp_rule         = #"pass udp any any -> any 123 (msg:\"allow ntp\"; sid:104; rev:1;)"


################################################################################
# Compute - Instance
################################################################################
bastion_instance_type = #"m7a.medium"
mgmt_instance_type    = #"c7i.large"
ubuntu_release        = #"noble"
ubuntu_version        = #"24.04"

bastion_root_volume = {
  volume_type           = #"gp3"
  volume_size           = # 20
  iops                  = # 3000
  throughput            = # 125
  delete_on_termination = # true
  encrypted             = # true
}

mgmt_root_volume = {
  volume_type           = #"gp3"
  volume_size           = # 50
  iops                  = # 3000
  throughput            = # 125
  delete_on_termination = # true
  encrypted             = # true
}

mgmt_data_volumes = {
  device_name           = # "/dev/sdb"
  volume_type           = # "gp3"
  volume_size           = # 100
  iops                  = # 3000
  throughput            = # 125
  delete_on_termination = # true
  encrypted             = # true
}

################################################################################
# Compute - EKS
################################################################################
admin_role_arn          = #"arn:aws:iam::ACCOUNT_NUMBER:role/aws-reserved/sso.amazonaws.com/AWSReservedSSO_AdministratorAccess_1111222233334444"
kubernetes_version      = #"1.34"
eks_deletion_protection = #true

################################################################################
# Compute - Security Group
################################################################################

bastion_ingress_rules = {
  # ssh_access_a = {
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   cidr_blocks = ["123.123.123.123/32"]
  #   description = "Allow SSH access from A"
  # }
  # ssh_access_b = {
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   cidr_blocks = ["123.123.123.123/32"]
  #   description = "Allow SSH access from B"
  # }
  # ssh_access_c = {
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   cidr_blocks = ["123.123.123.123/32"]
  #   description = "Allow SSH access from C"
  # }
  # ssh_access_d = {
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   cidr_blocks = ["123.123.123.123/32"]
  #   description = "Allow SSH access from D"
  # }
}

################################################################################
# DB - MySQL
################################################################################
mysql_engine_version      = # "8.4.6"
mysql_instance_class      = # "db.m5.xlarge"
mysql_allocated_storage   = # 100
mysql_multi_az            = # false
mysql_deletion_protection = # false
mysql_family              = # "mysql8.4"
mysql_username            = # "test-username"
mysql_password            = # "test-password"
mysql_maintenance_window  = # "sun:16:00-sun:16:30"

mysql_parameters = [
  # { name = "character_set_client", value = "utf8mb4", apply_method = "immediate" },
  # { name = "character_set_connection", value = "utf8mb4", apply_method = "immediate" },
  # { name = "character_set_database", value = "utf8mb4", apply_method = "immediate" }
]

################################################################################
# DB - Redis
################################################################################
redis_engine_version       = # "7.1"
redis_maintenance_window   = # "sun:19:00-sun:20:00"
redis_node_type            = # "cache.t4g.medium"
redis_num_cache_nodes      = # "2"
redis_parameter_group_name = # "default.redis7"
redis_multi_az             = # false