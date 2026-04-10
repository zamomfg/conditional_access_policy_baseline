
terraform {
  required_version = "~> 1.14"

  required_providers {
    msgraph = {
      source  = "Microsoft/msgraph"
      version = "~> 0.3.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.8.0"
    }
  }
}