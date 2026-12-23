resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }
}
resource "azurerm_container_registry" "main" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  sku           = "Basic"
  admin_enabled = false

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }
}
# Azure Virtual Network

resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  address_space = var.vnet_address_space

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }
}
data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "main" {
  name                = var.key_vault_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tenant_id = data.azurerm_client_config.current.tenant_id
  sku_name  = "standard"

  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }
}

# AKS Subnet

resource "azurerm_subnet" "aks" {
  name                 = var.aks_subnet_name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name

  address_prefixes = var.aks_subnet_address_prefixes
}
# - resource: tells Terraform to manage an Azure resource.
# - azurerm_resource_group: Azure resource type.
# - main: Terraform's local name for this resource.

# name	Unique registry name
# resource_group_name	Resource Group where ACR is created
# location	Azure region
# "sku = ""Basic"""	Entry-level registry tier
# admin_enabled = false	Disables registry admin credentials

# virtual_network_name = azurerm_virtual_network.main.name


# Terraform understands that the subnet depends on the VNet.

# It will create the VNet first and then create the subnet.

# This is called a resource dependency.

# - data.azurerm_client_config.current: reads information about the Azure identity Terraform is using.
# - tenant_id: identifies your Microsoft Entra tenant.
# - sku_name = "standard": selects the Standard Key Vault tier.
# - enable_rbac_authorization = true: uses Azure RBAC to control access to secrets.
# - soft_delete_retention_days = 7: allows recovery of deleted vault objects during the retention period.
# - purge_protection_enabled = false: keeps purge protection disabled for this disposable learning environment. For production, enable it.