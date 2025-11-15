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