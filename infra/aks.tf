
# Identity used by AKS to manage Azure networking
resource "azurerm_user_assigned_identity" "aks" {
  name                = "id-aks-devops-learning"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }
}

# Allow the AKS identity to manage networking in its subnet
resource "azurerm_role_assignment" "aks_network_contributor" {
  scope                = azurerm_subnet.aks.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks.principal_id
}

# Create the AKS cluster
resource "azurerm_kubernetes_cluster" "main" {
  name                = "aks-devops-learning"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix          = "aks-devops-learning"

  sku_tier = "Free"

  # Control plane identity
  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.aks.id]
  }

  # Worker node configuration
  default_node_pool {
    name            = "system"
    node_count      = 1
    vm_size         = "Standard_D2s_v5"
    os_disk_size_gb = 30
    vnet_subnet_id  = azurerm_subnet.aks.id
    zones           = ["1"]
  }

  # Kubernetes networking
  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    pod_cidr            = "10.244.0.0/16"
    service_cidr        = "10.1.0.0/16"
    dns_service_ip      = "10.1.0.10"
    load_balancer_sku   = "standard"
  }

  role_based_access_control_enabled = true

  # Useful later for secure Key Vault integration
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  tags = {
    environment = "learning"
    project     = "devops-pipeline"
  }

  # Ensure networking permission exists before AKS creation
  depends_on = [
    azurerm_role_assignment.aks_network_contributor
  ]
}

# Allow AKS worker nodes to download images from ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.main.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.main.kubelet_identity[0].object_id
}

# azurerm_user_assigned_identity	Creates an identity for AKS instead of using a username and password.
# Network Contributor	Allows that identity to manage networking in the AKS subnet.
# azurerm_kubernetes_cluster	Creates the actual AKS cluster.
# default_node_pool	Defines the Azure VM(s) that run our application workloads.
# "network_plugin = ""azure"""	Uses Azure CNI networking.
# "network_plugin_mode = ""overlay"""	Gives Pods their own overlay IP address range.
# oidc_issuer_enabled	Enables identity federation for secure workloads.
# AcrPull	Allows AKS worker nodes to pull Docker images from ACR.