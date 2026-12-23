
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# Understand the difference
# - required_providers tells Terraform which provider plugin to download.
# - provider "azurerm" configures how Terraform interacts with Azure.
# - features {} is required by the AzureRM provider.

# - terraform: Terraform configuration.
# - required_providers: tells Terraform which provider to download.
# - azurerm: Azure Resource Manager provider.
# - hashicorp/azurerm: official provider source.
# - version = "~> 4.0": use a compatible AzureRM 4.x version.
# - features {}: required AzureRM provider configuration.