terraform {
  backend "s3" {
    bucket       = "aws-landing-zone-tf-state"
    key          = "sagemaker-infrastructure.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }


}

