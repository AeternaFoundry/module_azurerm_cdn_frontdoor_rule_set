variable "cdn_frontdoor_rule_sets" {
  description = <<EOT
Map of cdn_frontdoor_rule_sets, attributes below
Required:
    - cdn_frontdoor_profile_id
    - name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    cdn_frontdoor_profile_id = string
    name                     = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_rule_sets : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cdn_frontdoor_profile_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

