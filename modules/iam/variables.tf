################################################################################
# Common
################################################################################

variable "tags" {
  description = "Additional information for the all resources"
  type        = map(string)
  # default     = ""
}

################################################################################
# IAM Role
################################################################################
variable "web_oidc_provider_arn" {
  description = "WEB EKS OIDC provider ARN"
  type        = string
  # default     = ""
}

variable "was_oidc_provider_arn" {
  description = "WEB EKS OIDC provider ARN"
  type        = string
  # default     = ""
}

variable "web_oidc_provider_url" {
  description = "WEB EKS OIDC provider URL"
  type        = string
  # default     = ""
}

variable "was_oidc_provider_url" {
  description = "WEB EKS OIDC provider URL"
  type        = string
  # default     = ""
}