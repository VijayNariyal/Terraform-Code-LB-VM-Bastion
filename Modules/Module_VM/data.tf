data "azurerm_key_vault" "keyvault" {
    for_each = var.var_vm
  name                = each.value.keyvault_name
  resource_group_name = each.value.rg_name
}
data "azurerm_key_vault_secret" "Username" {
  for_each = var.var_vm
  name         = each.value.secret_name_username
  key_vault_id = data.azurerm_key_vault.keyvault[each.key].id
}
data "azurerm_key_vault_secret" "Password" {
  for_each = var.var_vm
  name         = each.value.secret_name_password
  key_vault_id = data.azurerm_key_vault.keyvault[each.key].id
}
data "azurerm_network_interface" "nic" {
    for_each = var.var_vm
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}