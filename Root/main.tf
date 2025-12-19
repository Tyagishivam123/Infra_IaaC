module "resource_group" {
  source = "../modules/azurerm_resource_group"
  rg_v   = var.rg_v
}
module "storage_account" {
  source     = "../modules/azurerm_storage_account"
  depends_on = [module.resource_group]
  stgs       = var.stgs
}
module "vnet" {
  source     = "../modules/azurerm_vnet"
  depends_on = [module.resource_group]
  vnet       = var.vnet
}
module "subnet" {
  source     = "../modules/azurerm_subnet"
  depends_on = [module.vnet]
  subnet     = var.subnet
}
module "public_ip" {
  source     = "../modules/azurerm_public_ip"
  depends_on = [module.resource_group]
  pip        = var.pip
}
module "acr" {
  source     = "../modules/azurerm_acr"
  depends_on = [module.resource_group]
  acr        = var.acr
}
# module "aks" {
#   source     = "../modules/azurerm_aks"
#   depends_on = [module.resource_group, module.acr, module.subnet]
#   aks        = var.aks
# }
module "bastion" {
  source       = "../modules/azurerm_bastion"
  depends_on   = [module.subnet, module.public_ip]
  bastion_test = var.bastion_test
}
module "key_vault" {
  source     = "../modules/azurerm_key_vault"
  depends_on = [module.resource_group]
  kv_secrets = var.kv_secrets
}
module "db_server" {
  source     = "../modules/azurerm_db_server"
  depends_on = [module.resource_group, module.vnet, module.key_vault]
  sql_server = var.sql_server
}
module "sql_database" {
  source     = "../modules/azurerm_sql_database"
  depends_on = [module.db_server]
  db         = var.db
}
module "lb" {
  source            = "../modules/azurerm_lb"
  depends_on        = [module.resource_group, module.public_ip, module.vnet, module.subnet]
  lb_test           = var.lb_test
  health_probe_test = var.health_probe_test
  backend_pool_test = var.backend_pool_test
  lb_rule_test      = var.lb_rule_test
}
module "nic" {
  source     = "../modules/azurerm_nic"
  depends_on = [module.resource_group, module.vnet, module.subnet, module.nsg]
  nic        = var.nic
}
module "nsg" {
  source     = "../modules/azurerm_nsg"
  depends_on = [module.resource_group, module.subnet]
  nsg        = var.nsg
}
module "vm_linux" {
  source      = "../modules/azurerm_vm"
  depends_on  = [module.nic, module.nsg, module.key_vault, module.public_ip]
  frontend_vm = var.frontend_vm
}
module "log_Analytics_workspace" {
  source = "../modules/azurerm_log_aw"
  depends_on = [module.resource_group]
  lwa =var.lwa
}