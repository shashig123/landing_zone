rgs = {
  rg1 = {
    name       = "shashirg"
    location   = "EastUs"
    managed_by = "pg1 ka malik"
    tags = {
      business_unit = "dimmy"
      cost_center   = "2345"
    }
  }
}
#=========================================
vnets = {
  vnet1 = {
    name                = "vnet1"
    location            = "EastUs"
    resource_group_name = "shashirg"
    address_space       = ["10.0.0.0/16"]
    tags                = {}
    # value map me pass kr rahe hai
    sub_nets = {
      s1 = {
        name             = "frontend_subnet1"
        address_prefixes = ["10.0.1.0/24"]
      }
      s2 = {
        name             = "backend_subnet2"
        address_prefixes = ["10.0.2.0/24"]
      }
    }
    # value list me pass kr rahe hai
    # sub_nets = [
    # {
    # name = "frotend_subnet1"
    # address_prefixes = ["10.0.1.0/24"]
    # }
    # ,
    # {
    # name = "backend_subnet1"
    # address_prefixes = ["10.0.2.0/24"]
    # }

    # ]

  }
}
#=========================================
public_ips = {
  pip1 = {
    name                = "pip-web-01"
    resource_group_name = "shashirg"
    location            = "EastUs"
    allocation_method   = "Static"
    sku                 = "Standard"
    zones               = ["1", "2"]
    domain_name_label   = "mypiplabel"
    ip_version          = "IPv4"
    tags = {
      app = "frontend"
      env = "dev"
    }
  }
  pip2 = {
    name                = "pip-web-02"
    resource_group_name = "shashirg"
    location            = "EastUs"
    allocation_method   = "Static"
    sku                 = "Standard"
    # zones               = ["1", "2"]
    domain_name_label = "mypiplabel2"
    tags = {
      app = "backendend"
      env = "staging"
    }
  }
}
# =========================NIC
nic = {
  nic1 = {
    nic_name            = "frontend-nic"
    location            = "EastUs"
    resource_group_name = "shashirg"
    vnet_name           = "vnet1"
    subnet_name         = "frontend_subnet1"
    pip_name            = "pip-web-01"
    
   
  }
  nic2 = {
    nic_name            = "backend-nic"
    location            = "EastUs"
    resource_group_name = "shashirg"
    vnet_name           = "vnet1"
    subnet_name         = "backend_subnet2"
    pip_name            = "pip-web-02"

  }

}
# ===========================NSG
nsg = {
  nsg1 = {
    name                = "frontend-nsg"
    location            = "EastUs"
    resource_group_name = "shashirg"
    security_rule = [
      {
        name                       = "allow-ssh"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
  nsg2 = {
    name                = "backend-nsg"
    location            = "EastUs"
    resource_group_name = "shashirg"
    security_rule = [
      {
        name                       = "allow-ssh"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}
#=======================================VM code with nic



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
#=========================KV code
kv = {
  key_vault = {
    name                        = "todokvshshi1"
    location                    = "EastUs"
    resource_group_name         = "shashirg"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false

    sku_name = "standard"

  }
}

# ===========================Msql_Server
msql_server = {
  sql = {

    name                         = "todo-sqlserver"
    resource_group_name          = "shashirg"
    location                     = "EastUs"
    version                      = "12.0"
    administrator_login          = "adminuser"
    administrator_login_password = "Shashi@1234"

    tags = {
      environment = "production"
    }
  }

}
# ======================================== mssql-database

database = {
  sql_database = {
    name         = "backend-database"
    collation    = "SQL_Latin1_General_CP1_CI_AS"
    license_type = "LicenseIncluded"

  }
}
# ================================

