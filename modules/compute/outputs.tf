output "web_oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.eks_web.arn
}

output "was_oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.eks_was.arn
}

output "web_oidc_provider_url" {
  value = aws_iam_openid_connect_provider.eks_web.url
}

output "was_oidc_provider_url" {
  value = aws_iam_openid_connect_provider.eks_was.url
}