# Output cluster name after Terraform apply
output "aks_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

# Output resource group name after Terraform apply
output "resource_group" {
  value = azurerm_resource_group.rg.name
}
