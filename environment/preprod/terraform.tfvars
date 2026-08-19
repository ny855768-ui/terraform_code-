rgs={
    rge={
        name="rg_godhan_steel_preprod-01"
        location="centralindia"
    }
}

vnets={
    vnet1={
        name="vnet_godhan_steel_preprod-01"
        resource_group_name="rg_godhan_steel_preprod-01"
        location="centralindia"
        address_space=["10.0.0.0/16"]
    }
}

subnets={
    subnet1={
        name="subnet_godhan_steel_preprod-01"
        virtual_network_name="vnet_godhan_steel_preprod-01"
        resource_group_name="rg_godhan_steel_preprod-01"
        address_prefixes=["10.0.1.0/24"]
    }
}
pips={
    pip1={
        public_ip_name="pip_godhan_steel_preprod-01"
        resource_group_name="rg_godhan_steel_preprod-01"
        location="centralindia"
        allocation_method="Static"
    }
}
vms = {

  frontend_1 = {

    nic_name        = "frontend-vm-nic-1-preprod"
    location        = "centralindia"
    rg_name         = "rg_godhan_steel_preprod-01"

    nic_subnet_name = "subnet_godhan_steel_preprod-01"
    nic_vnet_name   = "vnet_godhan_steel_preprod-01"
    public_ip_name  = "pip_godhan_steel_preprod-01"
    vm_name         = "godhan-vm-1-preprod"
    vm_size         = "Standard_B2s_v2"

    admin_username  = "devopsadmin"
    admin_password  = "ChangeMe@123456"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"

    nsg_name        = "frontend-vm-nsg-1-preprod"
  }
}
