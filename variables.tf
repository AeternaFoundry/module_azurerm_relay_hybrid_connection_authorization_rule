variable "relay_hybrid_connection_authorization_rules" {
  description = <<EOT
Map of relay_hybrid_connection_authorization_rules, attributes below
Required:
    - hybrid_connection_name
    - name
    - namespace_name
    - resource_group_name
Optional:
    - listen
    - manage
    - send
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    hybrid_connection_name = string
    name                   = string
    namespace_name         = string
    resource_group_name    = string
    listen                 = optional(bool)
    manage                 = optional(bool)
    send                   = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.relay_hybrid_connection_authorization_rules : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.relay_hybrid_connection_authorization_rules : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.relay_hybrid_connection_authorization_rules : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.relay_hybrid_connection_authorization_rules : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

