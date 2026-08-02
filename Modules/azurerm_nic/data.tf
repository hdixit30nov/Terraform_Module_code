data "azurerm_subnet" "Subnet" {
  for_each             = var.nics
  name                 = each.value.data_subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
data "azurerm_public_ip" "PublicIp" {
  for_each            = var.nics
  name                = each.value.data_pip_name
  resource_group_name = each.value.resource_group_name
}