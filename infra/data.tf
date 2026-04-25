data "tls_certificate" "eks" {
  url = aws_eks_cluster.k8s-efs.identity[0].oidc[0].issuer
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}
