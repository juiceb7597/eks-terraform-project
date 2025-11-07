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

variable "mysql" {
  description = "The Resource name related to mysql"
  type        = string
}

variable "redis" {
  description = "The Resource name related to Redis"
  type        = string
}

variable "instance" {
  description = "The Resource name related to Instance"
  type        = string
}

variable "sg" {
  description = "The Resource name related to SG"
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

################################################################################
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

variable "mysql_subnet_id" {
  description = "Subnet ID of MySQL Subnet"
  type        = list(string)
  #default     = []
}

variable "rds_monitoring_role_arn" {
  description = "The ARN of RDS Monitoring Role"
  type        = string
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

variable "redis_multi_az" {
  description = "Specifies if the Redis instance is multi-AZ"
  type        = bool
  #default     = false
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

variable "redis_subnet_id" {
  description = "Subnet ID of Redis Subnet"
  type        = list(string)
  #default     = []
}

################################################################################
# Security Group
################################################################################

variable "db_vpc_id" {
  description = "The Id of DB VPC"
  type        = string
}

variable "shared_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}

variable "was_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC"
  type        = string
  # default     = "10.0.0.0/16"
}