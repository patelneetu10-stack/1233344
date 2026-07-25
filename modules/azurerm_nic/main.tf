
variable "subnet_id" {}
variable "nics" {}
resource "azurerm_network_interface" "nics"{
    for_each = var.nics
name = each.value.name
location = each.value.location
resource_group_name = each.value.resource_group_name
ip_configuration {
      subnet_id                     = var.subnet_id
    name = each.value.ip_configuration.name
    private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
}
}