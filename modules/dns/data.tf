################################################################################
# Route53
################################################################################

data "aws_network_interface" "endpoint" {
  for_each = {
    for item in local.endpoint_eni_indexes : item.key => item
  }

  id = tolist(var.vpc_endpoints[each.value.endpoint_key].network_interface_ids)[each.value.idx]
}