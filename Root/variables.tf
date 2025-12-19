variable "rg_v" {
  type = map(object({
    name     = string
    location = string
  }))
}
variable "stgs" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
#   account_kind              = optional(string,"StorageV2")  - optional argument with default value
    tags = object({
      environment = string
    })
  }))
}
variable "acr" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku                 = string
    admin_enabled       = bool
  }))
}
variable "aks" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
variable "vnet" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
    })
  )
}
variable "subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
    })
  )
}
variable "pip" {
  type = map(object({
    name                    = string
    resource_group_name     = string
    location                = string
    allocation_method       = string
    sku                     = string
    idle_timeout_in_minutes = string
  }))
}
variable "nic" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_name = string
       pip_name = string
    vnet_name          = string

    ip_configuration = object({
      ipconfig_name                 = string
      # subnet_id                     = string
      private_ip_address_allocation = string
      # public_ip_address_id          = each.value.ip_configuration.public_ip_add = 
    })
    }
    )
  )
}
variable "frontend_vm" {
  type = map(object({
    name                = string
    nic_name            = string
    location            = string
    resource_group_name = string
    size                = string
    user_name           = string
    pswd_name           = string
    custom_data         = string
    # admin_username = string
    # admin_password = string
    os_disk = object({
      caching              = string
      storage_account_type = string
    })
    source_image_reference = object({
      publisher = string
      sku       = string
      offer     = string
      version   = string

    })
  }))
}
#     environment = "staging"
#       environment = each.value.os_profile_linux_config.tags.environment
#   }
# custom_data = base64encode("#cloud-config\nruncmd:\n - echo 'Hello, World!' > /var/log/cloud-init.log\n")
variable "kv_secrets" {
  type = map(object({
    name                        = string
    location                    = string
    resource_group_name         = string
    enabled_for_disk_encryption = bool
    soft_delete_retention_days  = number
    purge_protection_enabled    = bool
    db_user_name                = string
    db_user_value               = string
    db_pwd_name                 = string
    db_pwd_value                = string
    user_name                   = string
    user_value                  = string
    pwd_name                    = string
    pwd_value                   = string
    sku_name                    = string
    access_policy = object({
      key_permissions     = list(string)
      secret_permissions  = list(string)
      storage_permissions = list(string)
      }
    )
    })
  )
}
variable "db" {
    type = map(object({
  name         = string
  server_name  = string
  resource_group_name = string
  collation    = string
  license_type = string
  max_size_gb  = string
  sku_name     = string
  enclave_type = string
  tags = object({
    environment = string
  })
     }))
}
variable "sql_server" {
    type = map(object({
    name                = string
    location            = string
     key_vault_name      = string
      server_firewall     = string
    resource_group_name = string
    version             = string
    db_user_name = string
    db_password = string
    minimum_tls_version = number
    tags = object({
        environment = string
        costcenter  = string
      })
    })
    )
}
variable "nsg" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_name         = string
    vnet_name           = string
  }))
}
variable "bastion_test" {
    type = map(object({
        bastion_name                = string
        location            = string
        resource_group_name = string
        vnet_name = string
        pip_location = string
        bas_pip_name  = string
        pip_resource_group_name = string
        allocation_method       = string
  sku                     = string
  idle_timeout_in_minutes = string
        bas_subnet_name = string
        ip_configuration = object({
            name                 = string
        })
        })
        )
}
  
variable "lb_test" {
   type = map(object({
  name                = string
  location            = string
  lb_ipname          = string
  resource_group_name = string
  allocation_method       = string
  sku                     = string
  idle_timeout_in_minutes = number
  frontend_ip_configuration = object({
    config_name                 = string
  })
  })
   )
}
variable "backend_pool_test" {
  type = map(object({
    name = string
    })
  )
}
variable "health_probe_test" {
  type = map(object({
    name = string
    port = number
    })
  )
}
variable "lb_rule_test" {
  type = map(object({
    name                           = string
    protocol                       = string
    frontend_port                  = number
    backend_port                   = number
    })
  )
}
variable "lwa" {
        type = map(object({
    name  = string
    resource_group_name = string
    location = string
    sku = string
    retention_in_days = number
    }))
    }
# variable "rg_new" {
# 	description = "Map of resource groups to create and their locations."
# 	type = map(object({
# 		name     = string
# 		location = string
#         managed_by = optional(string)
#         tags       = optional(object({
#             environment = string
#         }))
#  #       terraform  = "import azurerm_resource_group.example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/group1"
# 	}))
# }