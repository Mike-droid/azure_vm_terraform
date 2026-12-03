resource "random_pet" "prefix" {
  prefix = var.prefix
  length = 1
}

resource "azurerm_resource_group" "rg" {
  location = var.resource_group_location
  name     = "${random_pet.prefix.id}-rg"
}

module "network" {
  source = "./modules/network"

  name_prefix         = random_pet.prefix.id
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

module "storage" {
  source = "./modules/storage"

  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

module "compute" {
  source = "./modules/compute"

  vm_name              = "${var.prefix}-vm"
  name_prefix          = random_pet.prefix.id
  location             = azurerm_resource_group.rg.location
  resource_group_name  = azurerm_resource_group.rg.name
  network_interface_id = module.network.network_interface_id
  storage_account_uri  = module.storage.primary_blob_endpoint
}
