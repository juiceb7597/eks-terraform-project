################################################################################
# Route53
################################################################################

resource "aws_route53_zone" "shared_web_was" {
  for_each = local.shared_web_was_vpc_endpoints

  name = local.endpoint_dns_names[each.key]

  vpc {
    vpc_id = var.shared_vpc_id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.phz}-${each.key}-${var.pjt_name}-${var.region}-${var.first}"
    }
  )
}

resource "aws_route53_zone" "web_was" {
  for_each = local.web_was_vpc_endpoints

  name = local.endpoint_dns_names[each.key]

  vpc {
    vpc_id = var.web_vpc_id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.phz}-${each.key}-${var.pjt_name}-${var.region}-${var.first}"
    }
  )
}

resource "aws_route53_zone" "eks_auth_api" {
  name = "eks-auth.ap-northeast-1.api.aws"

  vpc {
    vpc_id = var.web_vpc_id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.phz}-eks-auth-api-${var.pjt_name}-${var.region}-${var.first}"
    }
  )
}

resource "aws_route53_zone_association" "shared_to_web" {
  for_each = local.shared_web_was_vpc_endpoints

  zone_id = aws_route53_zone.shared_web_was[each.key].zone_id
  vpc_id  = var.web_vpc_id
}

resource "aws_route53_zone_association" "shared_to_was" {
  for_each = local.shared_web_was_vpc_endpoints

  zone_id = aws_route53_zone.shared_web_was[each.key].zone_id
  vpc_id  = var.was_vpc_id
}

resource "aws_route53_zone_association" "web_to_was" {
  for_each = local.web_was_vpc_endpoints

  zone_id = aws_route53_zone.web_was[each.key].zone_id
  vpc_id  = var.was_vpc_id
}

resource "aws_route53_zone_association" "eks_auth_was" {
  zone_id = aws_route53_zone.eks_auth_api.zone_id
  vpc_id  = var.was_vpc_id
}

resource "aws_route53_record" "three_vpc" {
  for_each = local.shared_web_was_vpc_endpoints

  zone_id = aws_route53_zone.shared_web_was[each.key].zone_id
  name    = local.endpoint_dns_names[each.key]
  type    = "A"
  ttl     = 300

  records = [
    data.aws_network_interface.endpoint["${each.key}-0"].private_ip,
    data.aws_network_interface.endpoint["${each.key}-1"].private_ip
  ]
}

resource "aws_route53_record" "two_vpc" {
  for_each = local.web_was_vpc_endpoints

  zone_id = aws_route53_zone.web_was[each.key].zone_id
  name    = local.endpoint_dns_names[each.key]
  type    = "A"
  ttl     = 300

  records = [
    data.aws_network_interface.endpoint["${each.key}-0"].private_ip,
    data.aws_network_interface.endpoint["${each.key}-1"].private_ip
  ]
}

resource "aws_route53_record" "three_vpc_wildcard_ecr_dkr" {
  zone_id = aws_route53_zone.shared_web_was["ecr_dkr"].zone_id
  name    = "*.dkr.ecr.ap-northeast-1.amazonaws.com"
  type    = "A"
  ttl     = 300

  records = [
    data.aws_network_interface.endpoint["ecr_dkr-0"].private_ip,
    data.aws_network_interface.endpoint["ecr_dkr-1"].private_ip
  ]
}

resource "aws_route53_record" "three_vpc_wildcard_s3" {
  zone_id = aws_route53_zone.shared_web_was["s3"].zone_id
  name    = "*.s3.ap-northeast-1.amazonaws.com"
  type    = "A"
  ttl     = 300

  records = [
    data.aws_network_interface.endpoint["s3-0"].private_ip,
    data.aws_network_interface.endpoint["s3-1"].private_ip
  ]
}

resource "aws_route53_record" "eks_auth_api" {
  zone_id = aws_route53_zone.eks_auth_api.zone_id
  name    = "eks-auth.ap-northeast-1.api.aws"
  type    = "A"
  ttl     = 300

  records = [
    data.aws_network_interface.endpoint["eks_auth-0"].private_ip,
    data.aws_network_interface.endpoint["eks_auth-1"].private_ip
  ]
}