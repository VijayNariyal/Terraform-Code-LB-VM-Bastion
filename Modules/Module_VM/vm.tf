resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.var_vm
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.vm_size
  admin_username      = data.azurerm_key_vault_secret.Username[each.key].value
  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id
  ]
    disable_password_authentication = false
    admin_password = data.azurerm_key_vault_secret.Password[each.key].value
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
custom_data = base64encode(<<EOF
#!/bin/bash
exec > /var/log/startup-script.log 2>&1
echo "Starting custom-data script..."
sudo apt-get update
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx
echo "Hello from $(hostname)" | sudo tee /var/www/html/index.html
echo "Script completed."
EOF
)

  }