variable "elastic_san_volume_snapshot_lookup" {
  description = <<EOT
Map of elastic_san_volume_snapshot_lookup, attributes below
Required:
    - name
    - volume_group_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name            = string
    volume_group_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_snapshot_lookup : (
        (!can(regex("[_-][_-]", v.name)))
      )
    ])
    error_message = "all of: must have hyphens and underscores be surrounded by alphanumeric character (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_snapshot_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.volume_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

