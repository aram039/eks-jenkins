# terraform {
#   backend "s3" {
#     bucket  = "tf-state-202201108659685447"
#     key     = "k8s-efs.tfstate"
#     region  = "us-east-1"
#     encrypt = true
#     acl     = "private"
#   }
# }