data "azurerm_network_interface" "nic" {
    for_each = var.var_nsg
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}