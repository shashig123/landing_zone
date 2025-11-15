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
  }
}