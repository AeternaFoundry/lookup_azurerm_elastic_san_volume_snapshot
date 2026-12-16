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
        can(regex("^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.ElasticSanSnapshotName: must match ^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_snapshot_lookup : (
        !can(regex("^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.ElasticSanSnapshotName: must not match ^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.elastic_san_volume_snapshot_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.volume_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

