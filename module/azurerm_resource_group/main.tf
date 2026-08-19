resource"azurerm_resource_group" "rgs" {
    for_each = var.rgs_groups  
  name     = each.value.name
  location = each.value.location
}