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

variable "phz" {
  description = "The Resource name related to Private Hosted Zones"
  type        = string
}

################################################################################
# Route53
################################################################################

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

variable "vpc_endpoints" {
  description = "VPC Endpoints"
  type        = map(any)
}