module "resource_group" {
    source = "../../modules/azurerm_resource_group"
    rgs = var.resource_group
}


module "storage_account"{
    source = "../../modules/azurerm_storage_account"
    depends_on = [module.resource_group]
    stgs = var.storage_account

}

module "virtual_network"{
    depends_on = [module.resource_group]
    source = "../../modules/azurerm_virtual_network"
    vnets = var.virtual_network
}

module "subnet" {
    source = "../../modules/azurerm_subnet"
    depends_on = [ module.storage_account, module.virtual_network ]
    subnets = var.subnets
}
module "nics"{
    source = "../../modules/azurerm_nic"
    depends_on = [module.resource_group, module.virtual_network, module.subnet]
    nics = var.nics
       subnet_id = module.subnet.subnets["sub3"].id


}

module "public_ip" {
    source = "../../modules/azurerm_public_ip"
    ips =  var.ips
}

module "bastion_host"{
    source = "../../modules/aurerm_bastion"
    bastion = var.bastions

    subnet_id            = module.subnet.subnets["sub1"].id
public_ip_address_id = module.public_ip.public_ip["ip1"].id

}