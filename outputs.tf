output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "public_ip_address" {
  value = module.compute.public_ip_address
}

output "admin_password" {
  sensitive = true
  value     = module.compute.admin_password
}
