locals {
  tags = merge(var.tags, {
    Project = var.project_prefix
  })

  oidc_provider     = replace(aws_iam_openid_connect_provider.eks.url, "https://", "")
  oidc_provider_arn = aws_iam_openid_connect_provider.eks.arn
}