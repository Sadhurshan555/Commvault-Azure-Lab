terraform {
  required_version = ">=1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

############################
# Resource Group
############################

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

############################
# Network
############################

resource "azurerm_virtual_network" "vnet" {

  name                = "vnet-commvault"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  address_space = [
    "10.10.0.0/16"
  ]
}

resource "azurerm_subnet" "servers" {

  name                 = "server-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name

  address_prefixes = [
    "10.10.1.0/24"
  ]
}

############################
# Network Security Group
############################

resource "azurerm_network_security_group" "servers" {

  name                = "nsg-servers"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

############################
# RDP
############################

resource "azurerm_network_security_rule" "rdp" {

  name                        = "Allow-RDP"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"

  source_port_range           = "*"
  destination_port_range      = "3389"

  source_address_prefix       = "*"
  destination_address_prefix  = "*"

  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.servers.name
}

############################
# SSH
############################

resource "azurerm_network_security_rule" "ssh" {

  name                        = "Allow-SSH"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"

  source_port_range           = "*"
  destination_port_range      = "22"

  source_address_prefix       = "*"
  destination_address_prefix  = "*"

  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.servers.name
}

############################
# HTTPS
############################

resource "azurerm_network_security_rule" "https" {

  name                        = "Allow-HTTPS"
  priority                    = 120
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"

  source_port_range           = "*"
  destination_port_range      = "443"

  source_address_prefix       = "*"
  destination_address_prefix  = "*"

  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.servers.name
}

############################
# WinRM
############################

resource "azurerm_network_security_rule" "winrm" {

  name                        = "Allow-WinRM"
  priority                    = 130
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"

  source_port_range      = "*"
  destination_port_ranges = [
    "5985",
    "5986"
  ]

  source_address_prefix      = "*"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.servers.name
}

############################
# Public IPs
############################

resource "azurerm_public_ip" "commserve" {

  name                = "pip-commserve"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"
  sku               = "Standard"
}

resource "azurerm_public_ip" "mediaagent" {

  name                = "pip-mediaagent"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"
  sku               = "Standard"
}

resource "azurerm_public_ip" "windowsclient" {

  name                = "pip-winclient"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"
  sku               = "Standard"
}

resource "azurerm_public_ip" "ubuntuclient" {

  name                = "pip-ubuntu"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"
  sku               = "Standard"
}

############################
# Network Interfaces
############################

resource "azurerm_network_interface" "commserve" {

  name                = "nic-commserve"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name                          = "internal"

    subnet_id                     = azurerm_subnet.servers.id

    private_ip_address_allocation = "Static"

    private_ip_address            = "10.10.1.10"

    public_ip_address_id          = azurerm_public_ip.commserve.id
  }
}

resource "azurerm_network_interface" "mediaagent" {

  name                = "nic-mediaagent"

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name = "internal"

    subnet_id = azurerm_subnet.servers.id

    private_ip_address_allocation = "Static"

    private_ip_address = "10.10.1.20"

    public_ip_address_id = azurerm_public_ip.mediaagent.id

  }

}

resource "azurerm_network_interface" "windowsclient" {

  name = "nic-winclient"

  location = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name = "internal"

    subnet_id = azurerm_subnet.servers.id

    private_ip_address_allocation = "Static"

    private_ip_address = "10.10.1.30"

    public_ip_address_id = azurerm_public_ip.windowsclient.id

  }

}

resource "azurerm_network_interface" "ubuntu" {

  name = "nic-ubuntu"

  location = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name = "internal"

    subnet_id = azurerm_subnet.servers.id

    private_ip_address_allocation = "Static"

    private_ip_address = "10.10.1.40"

    public_ip_address_id = azurerm_public_ip.ubuntuclient.id

  }

}

############################
# NSG Associations
############################

resource "azurerm_subnet_network_security_group_association" "servers" {
  subnet_id                 = azurerm_subnet.servers.id
  network_security_group_id = azurerm_network_security_group.servers.id
}

############################
# Storage Account
############################

resource "azurerm_storage_account" "diag" {

  name                     = "commvaultdiag${random_integer.rand.result}"

  resource_group_name      = azurerm_resource_group.rg.name

  location                 = azurerm_resource_group.rg.location

  account_tier             = "Standard"

  account_replication_type = "LRS"

}

resource "random_integer" "rand" {

  min = 10000

  max = 99999

}

############################
# Managed Disk
############################

resource "azurerm_managed_disk" "librarydisk" {

  name                 = "MediaAgentLibrary"

  location             = azurerm_resource_group.rg.location

  resource_group_name  = azurerm_resource_group.rg.name

  storage_account_type = "Standard_LRS"

  create_option        = "Empty"

  disk_size_gb         = 128

}

############################
# CommServe VM
############################

resource "azurerm_windows_virtual_machine" "commserve" {

  name                = "CommServe"

  resource_group_name = azurerm_resource_group.rg.name

  location            = azurerm_resource_group.rg.location

  size                = "Standard_B2s"

  admin_username      = var.admin_username

  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.commserve.id
  ]

  os_disk {

    caching              = "ReadWrite"

    storage_account_type = "StandardSSD_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"

    offer     = "WindowsServer"

    sku       = "2022-datacenter-azure-edition"

    version   = "latest"

  }

  boot_diagnostics {
    storage_account_uri = azurerm_storage_account.diag.primary_blob_endpoint
  }

}

############################
# MediaAgent VM
############################

resource "azurerm_windows_virtual_machine" "mediaagent" {

  name                = "MediaAgent"

  resource_group_name = azurerm_resource_group.rg.name

  location            = azurerm_resource_group.rg.location

  size                = "Standard_B2s"

  admin_username      = var.admin_username

  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.mediaagent.id
  ]

  os_disk {

    caching              = "ReadWrite"

    storage_account_type = "StandardSSD_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"

    offer     = "WindowsServer"

    sku       = "2022-datacenter-azure-edition"

    version   = "latest"

  }

  boot_diagnostics {
    storage_account_uri = azurerm_storage_account.diag.primary_blob_endpoint
  }

}

############################
# Attach Disk
############################

resource "azurerm_virtual_machine_data_disk_attachment" "mediaagentdisk" {

  managed_disk_id = azurerm_managed_disk.librarydisk.id

  virtual_machine_id = azurerm_windows_virtual_machine.mediaagent.id

  lun = 0

  caching = "ReadWrite"

}

############################
# Windows Client
############################

resource "azurerm_windows_virtual_machine" "client" {

  name = "WindowsClient"

  resource_group_name = azurerm_resource_group.rg.name

  location = azurerm_resource_group.rg.location

  size = "Standard_B1ms"

  admin_username = var.admin_username

  admin_password = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.windowsclient.id
  ]

  os_disk {

    caching = "ReadWrite"

    storage_account_type = "StandardSSD_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"

    offer = "WindowsServer"

    sku = "2022-datacenter-azure-edition"

    version = "latest"

  }

  boot_diagnostics {

    storage_account_uri = azurerm_storage_account.diag.primary_blob_endpoint

  }

}

############################
# Ubuntu Client
############################

resource "azurerm_linux_virtual_machine" "ubuntu" {

  name = "UbuntuClient"

  resource_group_name = azurerm_resource_group.rg.name

  location = azurerm_resource_group.rg.location

  size = "Standard_B1ms"

  admin_username = var.admin_username

  disable_password_authentication = false

  admin_password = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.ubuntu.id
  ]

  os_disk {

    caching = "ReadWrite"

    storage_account_type = "StandardSSD_LRS"

  }

  source_image_reference {

    publisher = "Canonical"

    offer = "ubuntu-24_04-lts"

    sku = "server"

    version = "latest"

  }

  boot_diagnostics {

    storage_account_uri = azurerm_storage_account.diag.primary_blob_endpoint

  }

}

############################
# Outputs
############################

output "commserve_ip" {
  value = azurerm_public_ip.commserve.ip_address
}

output "mediaagent_ip" {
  value = azurerm_public_ip.mediaagent.ip_address
}

output "windows_client_ip" {
  value = azurerm_public_ip.windowsclient.ip_address
}

output "ubuntu_client_ip" {
  value = azurerm_public_ip.ubuntuclient.ip_address
}
