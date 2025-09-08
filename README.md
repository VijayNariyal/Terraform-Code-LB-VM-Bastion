# Terraform Azure Infrastructure Deployment

This Terraform configuration defines and deploys a modular Azure infrastructure. Each module is responsible for a specific set of resources and follows best practices for separation of concerns and reusability.

## 🔧 Modules and Resources

### 1. **Resource Group (`module.rg`)**
- Creates a single resource group:  
  - `azurerm_resource_group.rg["rg1"]`

### 2. **Virtual Network (`module.vnet`)**
- Creates a virtual network and subnets:  
  - `azurerm_virtual_network.vnet["vnet1"]`
  - `azurerm_subnet.subnet["subnet1"]`, `["subnet2"]`, `["subnet3"]`

### 3. **Public IPs (`module.pip`)**
- Creates public IPs:  
  - `azurerm_public_ip.pip["pip2"]`

### 4. **Bastion Host (`module.bastion`)**
- Deploys Azure Bastion for secure VM access:  
  - `azurerm_bastion_host.bastion["bastion1"]`
  - Uses:
    - `data.azurerm_public_ip.pip["bastion1"]`
    - `data.azurerm_subnet.subnet["bastion1"]`

### 5. **Key Vault (`module.keyvault`)**
- Creates a Key Vault and stores secrets:  
  - `azurerm_key_vault.keyvault["kv1"]`
  - `azurerm_key_vault_secret.kvsecret["secret1"]`, `["secret2"]`
  - Authenticated using:
    - `data.azurerm_client_config.current`

### 6. **Load Balancer (`module.lb`)**
- Sets up a load balancer with rules and health probes:  
  - `azurerm_lb.lb["lb1"]`
  - `azurerm_lb_backend_address_pool.backend_pool["lb1"]`
  - `azurerm_lb_probe.lb_probe["lb1"]`
  - `azurerm_lb_rule.lb_rule["lb1"]`
  - Uses:
    - `data.azurerm_public_ip.pip["lb1"]`

### 7. **Network Interfaces (`module.nic`)**
- Creates network interfaces for VMs:  
  - `azurerm_network_interface.nic["nic1"]`, `["nic2"]`
  - Uses:
    - `data.azurerm_subnet.subnet["nic1"]`, `["nic2"]`

### 8. **Network Security Groups (`module.nsg`)**
- Deploys NSGs and associates them to NICs:  
  - `azurerm_network_security_group.nsg["nsg1"]`, `["nsg2"]`
  - `azurerm_network_interface_security_group_association.nsg_association["nsg1"]`, `["nsg2"]`
  - Uses:
    - `data.azurerm_network_interface.nic["nsg1"]`, `["nsg2"]`

### 9. **LB to NSG Association (`module.lb_to_nsg_association`)**
- Associates VMs with backend pools of the load balancer:
  - `azurerm_network_interface_backend_address_pool_association.joda["backend_vm_association"]`
  - `azurerm_network_interface_backend_address_pool_association.joda["frontend_vm_association"]`
  - Uses:
    - `data.azurerm_lb.*`
    - `data.azurerm_lb_backend_address_pool.*`
    - `data.azurerm_network_interface.*`

### 10. **Virtual Machines (`module.vm`)**
- Deploys Linux virtual machines:
  - `azurerm_linux_virtual_machine.vm["vm1"]`, `["vm2"]`
  - Retrieves credentials from Key Vault:
    - `data.azurerm_key_vault.keyvault["vm1"]`, `["vm2"]`
    - `data.azurerm_key_vault_secret.Username["vm1"]`, `["vm2"]`
    - `data.azurerm_key_vault_secret.Password["vm1"]`, `["vm2"]`
  - Attaches NICs:
    - `data.azurerm_network_interface.nic["vm1"]`, `["vm2"]`

---

## 🔗 Resource Interdependencies

- **VMs** depend on:
  - **NICs** (from `module.nic`)
  - **Secrets** (from `module.keyvault`)
  - **NSG Associations** (via `module.nsg`)
- **Load Balancer** connects to **NICs** through **backend address pool associations** in `module.lb_to_nsg_association`
- **Bastion** and **VMs** both rely on shared **subnets** and **public IPs**
- **Key Vault** is used centrally to securely store VM credentials

---

## 📌 Notes

- Sensitive data such as `.tfstate`, `.tfvars`, and Key Vault secrets should not be committed.
- Modular structure ensures components can be reused or replaced independently.

---

## 📁 Terraform State

This setup assumes you're using remote state (e.g., in Azure Storage) to keep the environment consistent across team members.

---

