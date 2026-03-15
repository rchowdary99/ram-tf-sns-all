
terraform {
  backend "s3" {
    key = "terraform.tfstate"
    encrypt = true
    workspace_key_prefix = "ram-tf-sns-all"
    region = "us-east-1"
  }
}