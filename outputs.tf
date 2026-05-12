output "vm_id" {
  description = "Resource ID of the virtual machine"
  value       = azurerm_windows_virtual_machine.main.id
}

output "vm_name" {
  description = "Name of the virtual machine"
  value       = azurerm_windows_virtual_machine.main.name
}

output "nic_id" {
  description = "Resource ID of the network interface"
  value       = azurerm_network_interface.main.id
}

output "private_ip" {
  description = "Private IP address assigned to the NIC"
  value       = azurerm_network_interface.main.private_ip_address
}
