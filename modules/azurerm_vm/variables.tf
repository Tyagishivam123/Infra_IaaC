variable "frontend_vm" {
  type = map(object({
        name = string
        nic_name = string
        location = string
        resource_group_name = string
        size = string
        user_name =  string
        pswd_name = string
        custom_data = string
        # admin_username = string
        # admin_password = string
        os_disk = object({
            caching = string
            storage_account_type = string
        })
        source_image_reference = object({
            publisher = string
            sku = string
            offer = string
            version = string
            
        })
    }))
}
#    type = map(object({
#   name                  = string
#   location              = string
#   resource_group_name   = string
#   network_interface_ids = list(string) # [string]
#   vm_size               = string
#   nic_name = string
#   user_name = string
#   pswd_name = string

#   # Uncomment this line to delete the OS disk automatically when deleting the VM
#   # delete_os_disk_on_termination = true

#   # Uncomment this line to delete the data disks automatically when deleting the VM
#   # delete_data_disks_on_termination = true

# #  # optional block # storage_image_reference { 
# #     publisher = "Canonical"
# #     offer     = "0001-com-ubuntu-server-jammy"
# #     sku       = "22_04-lts"
# #     version   = "latest"
# #   }
#   storage_os_disk     = object({ #optional block
#     name              = string
#     caching           = string
#     create_option     = string
#     managed_disk_type = string
#   })
#   os_profile  = object ({ #optional block
#         computer_name  = string
#     admin_username = string
#     admin_password = optional(string) #optional if using ssh_keys
#     })
#   os_profile_linux_config = object({ #optional block
#     disable_password_authentication = optional(bool, false)
#   custom_data          = optional(string)
#   #  ssh_keys = optional(list(object({
#   #     path    = string
#   #     key_data = string
#   #   })), [])
#     }
#     )
# #   tags = {
# #     environment = "staging"
# #       environment = each.value.os_profile_linux_config.tags.environment
# #   }
#     # custom_data = base64encode("#cloud-config\nruncmd:\n - echo 'Hello, World!' > /var/log/cloud-init.log\n")
# })
# )
# }
# # }  description = "A map of resource groups to create"
# #   type        = map(object({
# #     name     = string
# #     location = string
# #   }))
# # }