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