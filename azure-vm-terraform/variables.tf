variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-vm-tf-lab"
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
  default     = "vm-tf-web-01"
}

variable "admin_username" {
  description = "VM administrator username"
  type        = string
  default     = "azureuser"
}