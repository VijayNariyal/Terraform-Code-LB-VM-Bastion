resource "azurerm_network_interface_backend_address_pool_association" "joda" {
    for_each = var.var_association
  network_interface_id    = data.azurerm_network_interface.nic[each.key].id
  ip_configuration_name   = each.value.ip_config_name
  backend_address_pool_id = data.azurerm_lb_backend_address_pool.backend_pool[each.key].id
}