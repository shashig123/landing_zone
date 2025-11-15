vm = {

  vm1 = {
    nsg_name            = "frontend-nsg"
    nic_name            = "frontend_nic"
    resource_group_name = "shashirg"
    location            = "EastUs"
    vnet_name           = "vnet1"
    subnet_name         = "frontend_subnet1"
    pip_name            = "pip-web-01"
    vm_name             = "frontendvm"
    kv_name             = "todokvshshi1"
    size                = "Standard_B1s"
    admin_username      = "shashiuser"
    admin_password      = "shashi@123"

    os_disk = {
      name                 = "pg1-vm1-osdisk"
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"

    }

  }

  vm2 = {
    nsg_name            = "backend-nsg"
    nic_name            = "backend_nic"
    resource_group_name = "shashirg"
    location            = "EastUs"
    vnet_name           = "vnet1"
    subnet_name         = "backend_subnet2"
    pip_name            = "pip-web-02"
    vm_name             = "backendvm"
    size                = "Standard_B1s"
    kv_name             = "todokvshshi1"
    admin_username      = "shashiuser"
    admin_password      = "shashi@123"

    os_disk = {
      name                 = "pg1-vm2-osdisk"
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
  }
}