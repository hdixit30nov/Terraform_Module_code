module "RG" {
    source = "../../Modules/azurerm_Resource_Group"
    RGs=var.RGs

}
module "VNET" {
    depends_on = [ module.RG ]
    source = "../../Modules/azurerm_virtual_network"
    vnets=var.vnets

}
module "subnet" {
    depends_on = [ module.VNET ]
  source = "../../Modules/azurerm_subnet"
  subnets=var.subnets
  
}
module "pip"{
    depends_on = [module.RG  ]
    source = "../../Modules/azurerm_puplic_ip"
    PIPs=var.PIPs
}
module "nics" {
    depends_on = [ module.pip,module.subnet ]
  source = "../../Modules/azurerm_nic"
  nics=var.nics
}
module "vm" {
    depends_on = [ module.nics ]
    source = "../../Modules/azurerm_virtual_machine"
    vms=var.vms
  
}