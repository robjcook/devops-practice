terraform {
  backend "s3" {
    bucket       = "tfstate"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}