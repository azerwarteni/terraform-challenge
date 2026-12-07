terraform {
  required_version = ">= 1.10"

  backend "s3" {
    bucket       = "tfstate-g1cimc-azerw-2026"
    key          = "challenge/membre4/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
