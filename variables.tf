variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "size" {
  description = "Azure VM size (SKU)"
  type        = string
  default     = "Standard_B2ms"
}

variable "admin_username" {
  description = "Local administrator username"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Local administrator password"
  type        = string
  sensitive   = true
}

variable "subnet_id" {
  description = "Full resource ID of the subnet to attach the NIC to"
  type        = string
}

variable "private_ip" {
  description = "Static private IP address to assign to the NIC"
  type        = string
}

variable "tags" {
  description = "Tags applied to the VM"
  type        = map(string)
  default     = {}
}

variable "nic_tags" {
  description = "Tags applied to the NIC — defaults to var.tags if not set"
  type        = map(string)
  default     = null
}

variable "image_sku" {
  description = "Windows Server image SKU"
  type        = string
  default     = "2022-datacenter-g2"
}

variable "secure_boot_enabled" {
  description = "Enable secure boot (required for gen2 images)"
  type        = bool
  default     = true
}

variable "vtpm_enabled" {
  description = "Enable vTPM"
  type        = bool
  default     = true
}

variable "bypass_platform_safety_checks" {
  description = "Bypass platform safety checks on user schedule"
  type        = bool
  default     = true
}

variable "boot_diagnostics_storage_uri" {
  description = "Storage account URI for boot diagnostics (null to disable)"
  type        = string
  default     = null
}

variable "nic_name" {
  description = "NIC name — defaults to nic-<vm_name> if not set"
  type        = string
  default     = null
}

variable "ip_configuration_name" {
  description = "Name of the NIC ip_configuration block"
  type        = string
  default     = "ipconfig1"
}
