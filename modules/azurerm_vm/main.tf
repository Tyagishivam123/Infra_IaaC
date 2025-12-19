data "azurerm_key_vault" "kv" {
  for_each = var.frontend_vm
  name                = "vtmskevaultdecstresar"
  resource_group_name = each.value.resource_group_name
}
 data "azurerm_key_vault_secret" "sec_user" {
  for_each =  var.frontend_vm
  name         = each.value.user_name
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
 }
 data "azurerm_key_vault_secret" "sec_pswd" {
  for_each = var.frontend_vm
  name         = each.value.pswd_name
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
 }
  data "azurerm_network_interface" "nic_d" {
    for_each = var.frontend_vm
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
resource "azurerm_linux_virtual_machine" "frontend" {
    for_each = var.frontend_vm
    name     = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    size             = each.value.size
    admin_username = data.azurerm_key_vault_secret.sec_user[each.key].value #each.value.admin_username
    admin_password = data.azurerm_key_vault_secret.sec_pswd[each.key].value #each.value.admin_password
    network_interface_ids = [data.azurerm_network_interface.nic_d[each.key].id]
    disable_password_authentication = false
    custom_data = base64encode(each.value.custom_data) #(file("${path.module}/../scripts/nginx.sh")) 
    os_disk {
        caching = each.value.os_disk.caching
        storage_account_type = each.value.os_disk.storage_account_type
# caching              = lookup(each.value.os_disk, "caching", "ReadWrite")
# storage_account_type = lookup(each.value.os_disk, "storage_account_type", "Standard_LRS")
        disk_size_gb         = lookup(each.value.os_disk, "disk_size_gb", 30)   # <-- add disk size
    }
    source_image_reference {
    
        publisher = each.value.source_image_reference.publisher
        offer = each.value.source_image_reference.offer
        sku  = each.value.source_image_reference.sku
        version = each.value.source_image_reference.version
    }
}
 # custom_data = base64encode("#cloud-config\nruncmd:\n - echo 'Hello, World!' > /var/log/cloud-init.log\n")
# resource "azurerm_virtual_machine" "front" {
#     for_each = var.frontend_vm
#   name                  = each.value.name
#   location              = each.value.location
#   resource_group_name   = each.value.resource_group_name
#   network_interface_ids = [data.azurerm_network_interface.nic_d[each.key].id] #[each.value.network_interface_ids]
#   vm_size               = each.value.vm_size
#   custom_data       = base64encode(file("${path.module}/../scripts/nginx.sh"))
#  # custom_data                     = lookup(each.value, "userdata_script", null) != null ? base64encode(file("${path.module}/../../scripts/${each.value.userdata_script}")) : null
 
#     #   custom_data_raw = <<EOF
# # #cloud-config
# # runcmd:
# #   - sudo apt update -y
# #   - sudo apt install nginx -y
# #   - sudo systemctl enable nginx
# #   - sudo systemctl start nginx
# #   - echo "<h1>Nginx Running - Hard Coded!</h1>" | sudo tee /var/www/html/index.html
# # EOF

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
#   storage_os_disk {
#     name              = each.value.storage_os_disk.name
#     caching           = each.value.storage_os_disk.caching
#     create_option     = each.value.storage_os_disk.create_option
#     managed_disk_type = each.value.storage_os_disk.managed_disk_type
#   }
#   os_profile { #optional block
#     computer_name  = each.value.os_profile.computer_name
#     admin_username = data.azurerm_key_vault_secret.sec_user[each.key].value
#     admin_password = data.azurerm_key_vault_secret.sec_pswd[each.key].value 
#   }
#   os_profile_linux_config { #optional block
#     disable_password_authentication = each.value.os_profile_linux_config.disable_password_authentication
#   }
# #   tags = {
# #     environment = "staging"
# #       environment = each.value.os_profile_linux_config.tags.environment
# #   }
#    