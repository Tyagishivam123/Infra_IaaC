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
    name            = string
})
    )
}

# अगर आप नया resource बना रहे हो और आपको उसका ID (या कोई और attribute) कहीं Terraform config के अंदर ही यूज़ करना है, तो आपको output block की ज़रूरत नहीं है।

# ✅ तो फिर क्या यूज़ करें?

# ➡️ Directly उस resource का reference ही use कर सकते हो!
# Terraform में हर resource का नाम और उसका attribute आपके लिए variable की तरह होता है।
variable "health_probe_test" {
    type = map(object({
  name            = string
  port            = number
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

# }  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }