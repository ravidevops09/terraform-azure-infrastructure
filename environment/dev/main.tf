module "azurerm_resource_group" {
  source = "../../module/azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../module/azurerm_virtual_network"
  vnets      = var.vnets


}

module "azurerm_subnet" {
  depends_on = [module.azurerm_virtual_network]
  source     = "../../module/azurerm_subnet"
  subnets    = var.subnets


}

