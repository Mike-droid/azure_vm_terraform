resource "random_id" "random_id" {
  keepers = {
    # Genera un ID nuevo solo si cambia el grupo de recursos
    resource_group = var.resource_group_name
  }

  byte_length = 8
}

resource "azurerm_storage_account" "my_storage_account" {
  name                     = "diag${random_id.random_id.hex}"
  location                 = var.location
  resource_group_name      = var.resource_group_name
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
