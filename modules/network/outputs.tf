################################################################################
# VPC
################################################################################

output "shared_vpc_id" {
  description = "Shared VPC ID"
  value       = aws_vpc.shared.id
}

output "web_vpc_id" {
  description = "Shared VPC ID"
  value       = aws_vpc.web.id
}

output "was_vpc_id" {
  description = "Shared VPC ID"
  value       = aws_vpc.was.id
}

output "db_vpc_id" {
  description = "DB VPC ID"
  value       = aws_vpc.db.id
}

################################################################################
# Subnets
################################################################################

output "shared_bastion_subnet_zone_a_id" {
  description = "Shared Bastion subnet in AZ-A"
  value       = aws_subnet.shared_bastion[0].id
}

output "shared_mgmt_subnet_zone_a_id" {
  description = "Shared Management subnet in AZ-A"
  value       = aws_subnet.shared_mgmt[0].id
}

output "web_worker_subnet_id" {
  description = "IDs of WEB private subnet"
  value       = aws_subnet.web_private[*].id
}

output "was_worker_subnet_id" {
  description = "IDs of WAS private subnet"
  value       = aws_subnet.was_private[*].id
}

output "db_mysql_subnet_id" {
  description = "IDs of DB MySQL subnet"
  value       = aws_subnet.db_mysql[*].id
}

output "db_redis_subnet_id" {
  description = "IDs of DB Redis subnet"
  value       = aws_subnet.db_redis[*].id
}

################################################################################
# Private Endpoint
################################################################################
output "vpc_endpoints" {
  value       = aws_vpc_endpoint.this
  description = "VPC Endpoints"
}