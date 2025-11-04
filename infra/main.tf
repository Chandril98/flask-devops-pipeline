# Create a resource group to hold the AKS cluster
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# Create an AKS (Azure Kubernetes Service) cluster
resource "azurerm_kubernetes_cluster" "aks" {
  # Cluster name and location
  name                = var.aks_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = var.aks_name

  # Define the default node pool (VMs running your containers)
  default_node_pool {
    name       = "default"
    node_count = var.node_count
    vm_size    = "Standard_B2s"  # small, cost-effective VM size
  }

  # Enable system-assigned identity for AKS to interact with Azure services
  identity {
    type = "SystemAssigned"
  }

  # Define Linux node admin details (SSH key required)
  linux_profile {
    admin_username = "azureuser"
    ssh_key {
      # Reads your public key for SSH access to nodes
      key_data = file("~/.ssh/id_rsa.pub")
    }
  }

  # Enable Role-Based Access Control
  role_based_access_control_enabled = true

  # Use Azure network plugin for container networking
  network_profile {
    network_plugin = "azure"
  }
}
