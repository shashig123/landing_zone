 storage_accounts={
  stg1={
  name                     = "storestg1"
  resource_group_name      = "pg1"
  location                 = "centralIndia"
  account_tier             = "Standard"
  account_replication_type = "GRS"
  account_kind             = "BlobStorage"

  network_rules = {
    rule1 = {
        default_action= "Deny"
        bypass = ["AzureServices"]
        ip_rules = ["122.181.100.122"]
    }
    }
  }
  stg2={
  name                     = "storestg2"
  resource_group_name      = "pg2"
  location                 = "centralIndia"
  account_tier             = "Standard"
  account_replication_type = "GRS"
  account_kind             = "FileStorage"
  network_rules ={}
    }
  stg3={
  name                     = "storestg3"
  resource_group_name      = "pg3"
  location                 = "eastus"
  account_tier             = "Standard"
  account_replication_type = "GRS"
  network_rules = {}
    }
 }