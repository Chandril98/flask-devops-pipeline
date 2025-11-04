variable "location" {
  type = string
  default = "eastus"
}
#RG name
variable "resource_group_name" {
  type = string
  default = "devops-rg"
}
#AKS cluster name
variable "aks_name" {
  type = string
  default = "devops-aks"
}

variable "node_count" {
  type = number
  default = 1
}