terraform {
  backend "s3" {
    bucket       = "devops-final-project-tf-state"
    key          = "tf-state/terraform.tfstate"
    region       = "us-west-2"
    use_lockfile = true
  }
}