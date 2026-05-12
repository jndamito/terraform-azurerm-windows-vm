locals {
  nic_name = var.nic_name != null ? var.nic_name : "nic-${var.vm_name}"
  nic_tags = var.nic_tags != null ? var.nic_tags : var.tags
}

resource "azurerm_network_interface" "main" {
  name                = local.nic_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = var.ip_configuration_name
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.private_ip
  }

  tags = local.nic_tags
}

resource "azurerm_windows_virtual_machine" "main" {
  name                                                   = var.vm_name
  location                                               = var.location
  resource_group_name                                    = var.resource_group_name
  size                                                   = var.size
  admin_username                                         = var.admin_username
  admin_password                                         = var.admin_password
  license_type                                           = "Windows_Server"
  secure_boot_enabled                                    = var.secure_boot_enabled
  vtpm_enabled                                           = var.vtpm_enabled
  bypass_platform_safety_checks_on_user_schedule_enabled = var.bypass_platform_safety_checks

  network_interface_ids = [azurerm_network_interface.main.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  additional_capabilities {}

  dynamic "boot_diagnostics" {
    for_each = var.boot_diagnostics_storage_uri != null ? [1] : []
    content {
      storage_account_uri = var.boot_diagnostics_storage_uri
    }
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = var.image_sku
    version   = "latest"
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [admin_password]
  }
}
