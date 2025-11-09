variable "region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "dev"
}



variable "product_name" {
  type    = string
  default = "AWS Landing Zone"
}

variable "standard_tags" {
  type = map(any)

  default = {
    Environment  = "dev"
    Product      = "AWS Landing Zone"
    CostCenter   = "IT"
    Owner        = "Jake Adams"
    ManagedBy    = "Terraform"
    SupportEmail = "cloud-eng@westcoast.com"
    # SupportPhone = "+1 (555) 123-4567"
    # Runbook      = "https://github.com/jake-adams-wwt/aws-landing-zone/blob/main/README.md"
    Service      = "AWS Landing Zone"
    Compliance   = "None"
    Sensitivity  = "Confidential"


  }
}