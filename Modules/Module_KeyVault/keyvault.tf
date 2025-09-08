data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "keyvault" {
    for_each = var.var_keyvault
  name                        = each.value.kv_name
  location                    = each.value.location
  resource_group_name         = each.value.rg_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Get",
      "Set",
      "Delete",
      "List",
    ]

    storage_permissions = [
      "Get",
    ]
  }
}

resource "azurerm_key_vault_secret" "kvsecret" {
    for_each     = var.var_keyvault_secret 
  name         = each.value.secret_name
  value        = each.value.secret_value
  key_vault_id = azurerm_key_vault.keyvault[each.value.kv_name].id
}