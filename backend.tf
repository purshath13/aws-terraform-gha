terraform {
  backend "s3" {
    bucket       = "aws-infra-tfstate-687259232138-us-east-2"
    key          = "infra/dev/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}