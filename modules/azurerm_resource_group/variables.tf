variable "rg_v" {
  type = map(object({
    name     = string
    location = string
  }))
}
