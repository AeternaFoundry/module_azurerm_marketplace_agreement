variable "marketplace_agreements" {
  description = <<EOT
Map of marketplace_agreements, attributes below
Required:
    - offer
    - plan
    - publisher
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    offer     = string
    plan      = string
    publisher = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.marketplace_agreements : (
        length(v.offer) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.marketplace_agreements : (
        length(v.plan) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.marketplace_agreements : (
        length(v.publisher) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

