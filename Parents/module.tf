module "rg_module" {
    source = "../Child/resource_group"
    rg_name = var.rg_name
    
  
}

module "vnet_module" {
    source = "../Child/virtual_network"
    vnet_name = var.vnet_name
    depends_on = [module.rg_module]

}

module "subnet_module" {
    source = "../Child/subnet"
    subnet_name = var.subnet_name
    depends_on = [module.vnet_module]
}

module "storage_module" {
    source = "../Child/storage_account"
    storage_name = var.storage_name
    depends_on = [module.rg_module]
}