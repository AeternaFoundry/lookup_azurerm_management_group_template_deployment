variable "management_group_template_deployment_lookup" {
  description = <<EOT
Map of management_group_template_deployment_lookup, attributes below
Required:
    - management_group_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    management_group_id = string
    name                = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.management_group_template_deployment_lookup : (
        can(regex("^([a-zA-Z0-9-._\\(\\)]){1,}?$", v.name))
      )
    ])
    error_message = "[from validate.TemplateDeploymentName: must match ^([a-zA-Z0-9-._\\(\\)]){1,}?$]"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

