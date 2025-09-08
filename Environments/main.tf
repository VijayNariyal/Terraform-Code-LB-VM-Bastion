module "rg" {
  source = "../Modules/Module_RG"
  var_rg = var.rg
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../Modules/Module_VNET"
  var_vnet   = var.vnet
  var_subnet = var.subnet
}

module "nic" {
  depends_on = [module.vnet]
  source     = "../Modules/Module_NIC"
  var_nic    = var.nic
}

module "nsg" {
  depends_on = [module.rg, module.nic]
  source     = "../Modules/Module_NSG"
  var_nsg    = var.nsg
}

module "keyvault" {
  depends_on          = [module.rg]
  source              = "../Modules/Module_KeyVault"
  var_keyvault        = var.keyvault
  var_keyvault_secret = var.keyvault_secret
}

module "vm" {
  depends_on = [module.nic, module.keyvault, module.nsg, module.rg]
#  depends_on = [module.nic, module.nsg, module.rg]
  source     = "../Modules/Module_VM"
  var_vm     = var.vm
}

module "pip" {
  depends_on = [module.rg]
  source     = "../Modules/Module_PIP"
  var_pip    = var.pip
}
module "bastion" {
  depends_on = [module.pip, module.vnet, module.rg]
  source     = "../Modules/Module_BastionHost"
  var_bastion = var.bastion
}

module "lb" {
  depends_on = [module.pip, module.rg]
  source     = "../Modules/Module_LoadBalancer"
  var_lb     = var.lb
}

module "lb_to_nsg_association" {
  depends_on = [module.lb, module.nic, module.nsg, module.rg]
  source     = "../Modules/Module_LB-to-NSG-Association"
  var_association = var.lb_to_nsg_association
}