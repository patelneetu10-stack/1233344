resource_group = {
    rg1 = {
        name = "rg-23"
        location = "west us"
        managed_by = "terraform"
        tags = {
            environment = "dev"
        }  
}  
}

storage_account = {
        sa1 = {
            name = "stg23"
            resource_group_name = "rg-23"
            location = "west us"
            account_tier = "Standard"
            account_replication_type = "LRS"
        }
    }
  virtual_network = {
        vnet1 = {
            name = "vnet23"
            resource_group_name = "rg-23"
            location = "Central India"
            address_space = ["10.0.0.0/16"]
        }
    }

subnets = {
        sub1 = {
            name = "AzureBastionSubnet"
            resource_group_name = "rg-23"
            virtual_network_name = "vnet23"
            address_prefixes = ["10.0.1.0/24"]

        }
        sub2 = {
            name = "loadbalancer"
            resource_group_name = "rg-23"
            virtual_network_name = "vnet23"
            address_prefixes = ["10.0.2.0/24"]
        }
        sub3 = {
            name = "forntend"
            resource_group_name = "rg-23"
            virtual_network_name = "vnet23"
            address_prefixes = ["10.0.3.0/24"]
        }
        sub4 = {
            name = "backend"
            resource_group_name = "rg-23"
            virtual_network_name = "vnet23"
            address_prefixes = ["10.0.4.0/24"]
        }
    }
nics = {

        nics1 = {
  name                = "nic"
  location            = "westus"
  resource_group_name = "rg-23"

  ip_configuration = {
    name                          = "nic1"
    
    private_ip_address_allocation = "Dynamic"
  }
}
}
ips = {
        ip1 = {
            name = "ip-config1"
            resource_group_name = "rg-23"
            location = "westus"
            allocation_method = "Static"
            tags={
                environment = "prod"
            }
        }
        ip2 = {
            name = "ip-config1"
            resource_group_name = "rg-23"
            location = "westus"
            allocation_method = "Static"
            tags={
                environment = "prod"
            }
        }
    }

    bastions = {
        
        bastion1 = {
            name = "bastion"
            location = "westus"
            resource_group_name = "rg-23"
            ip_configuration = {
                name = "bastion-ip"
            }
        }
    }
    