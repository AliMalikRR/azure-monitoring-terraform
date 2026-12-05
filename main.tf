// Resource group
resource "azurerm_resource_group" "rg_monitoring" {
  name     = "rg-Monitoring-Prod"
  location = var.region
}

// Storage account for remote state
resource "azurerm_storage_account" "tfstate" {
  name                = "sttfstateamalik001"
  resource_group_name = azurerm_resource_group.rg_monitoring.name
  location            = var.region

  account_tier             = "Standard"
  account_replication_type = "LRS"

  account_kind = "StorageV2"

  public_network_access_enabled = true

  min_tls_version = "TLS1_2"
}

// Blob container
resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.tfstate.id
  container_access_type = "private"
}

// Resource group for compute
resource "azurerm_resource_group" "rg_compute" {
  name     = "rg-Compute"
  location = var.region
}

// Resource group for compute
resource "azurerm_resource_group" "rg_networking" {
  name     = "rg-Networking"
  location = var.region
}

// VNet
resource "azurerm_virtual_network" "monitoring" {
  name                = "vnet-monitoring-prod"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg_networking.name

  address_space = [
    "10.0.0.0/16"
  ]
}

// Subnet
resource "azurerm_subnet" "workloads" {
  name                 = "snet-workloads-prod"
  resource_group_name  = azurerm_resource_group.rg_networking.name
  virtual_network_name = azurerm_virtual_network.monitoring.name

  address_prefixes = [
    "10.0.1.0/24"
  ]
}

// Public IP for NIC
resource "azurerm_public_ip" "ip_linux_vm" {
  name                = "pip-linuxvm-prod"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg_networking.name

  allocation_method = "Static"
  sku               = "Standard"
}

// NIC and assositation of public ip
resource "azurerm_network_interface" "linuxvm" {
  name                = "nic-linuxvm-prod"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg_networking.name

  ip_configuration {
    name                          = "primary"
    subnet_id                     = azurerm_subnet.workloads.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.ip_linux_vm.id
  }
}

// NSG
resource "azurerm_network_security_group" "linuxvm" {
  name                = "nsg-linuxvm-prod"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg_networking.name
}

// NSG rule allowing port 22 for SSH traffic
resource "azurerm_network_security_rule" "ssh" {
  name      = "Allow-SSH"
  priority  = 100
  direction = "Inbound"
  access    = "Allow"
  protocol  = "Tcp"

  source_port_range      = "*"
  destination_port_range = "22"

  source_address_prefix      = "*"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.rg_networking.name
  network_security_group_name = azurerm_network_security_group.linuxvm.name
}

// Attach NSG to the NIC
resource "azurerm_network_interface_security_group_association" "linuxvm" {
  network_interface_id      = azurerm_network_interface.linuxvm.id
  network_security_group_id = azurerm_network_security_group.linuxvm.id
}

// Linux VM
resource "azurerm_linux_virtual_machine" "linuxvm" {

  name                = "vm-monitoring-01"
  location            = var.region
  resource_group_name = azurerm_resource_group.rg_networking.name

  size = "Standard_D2as_v4"

  admin_username = "azureadmin"

  network_interface_ids = [
    azurerm_network_interface.linuxvm.id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = "azureadmin"
    public_key = file("${pathexpand("~/.ssh/id_rsa.pub")}")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  tags = {
    Project     = "Monitoring"
    Environment = "Production"
  }
}