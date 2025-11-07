###############################################################################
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

variable "s3" {
  description = "The Resource name related to S3 reseources"
  type        = string
}

variable "elb" {
  description = "The Resource name related to ELB"
  type        = string
}

variable "public" {
  description = "The Resource name related to public resources"
  type        = string
}
