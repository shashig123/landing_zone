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