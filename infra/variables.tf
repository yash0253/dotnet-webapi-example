
variable "resource_group_name" {
  description = "Name of our project resource group"
  type        = string
  default     = "rg-devops-learning"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}
variable "acr_name" {
  description = "Globally unique Azure Container Registry name"
  type        = string
  default     = "devopslearningacr20261223"
}
variable "vnet_name" {
  description = "Name of the Azure Virtual Network"
  type        = string
  default     = "vnet-devops-learning"
}

variable "vnet_address_space" {
  description = "Address range for the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "aks_subnet_name" {
  description = "Subnet for AKS nodes"
  type        = string
  default     = "snet-aks"
}

variable "aks_subnet_address_prefixes" {
  description = "Address range for AKS subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}
variable "key_vault_name" {
  description = "Globally unique Azure Key Vault name"
  type        = string
  default     = "kvdevopslearn20261223"
}

# Variables allow us to configure Terraform without hardcoding values throughout our infrastructure code.

# For example, if we want to change the Azure region, we can update the variable instead of changing the resource definition.