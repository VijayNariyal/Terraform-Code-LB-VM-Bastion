resource "azurerm_lb" "lb" {
    for_each = var.var_lb
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  frontend_ip_configuration {
    name                 = each.value.fip_config_name
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
    for_each = var.var_lb
  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = each.value.backend_pool_name
}

resource "azurerm_lb_probe" "lb_probe" {
    for_each = var.var_lb
  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = each.value.lb_probe_name
  port            = 80
}


resource "azurerm_lb_rule" "lb_rule" {
    for_each = var.var_lb
  loadbalancer_id                = azurerm_lb.lb[each.key].id
  name                           = each.value.lb_rule_name
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = each.value.fip_config_name
  backend_address_pool_ids      = [azurerm_lb_backend_address_pool.backend_pool[each.key].id]
  probe_id                       = azurerm_lb_probe.lb_probe[each.key].id
}