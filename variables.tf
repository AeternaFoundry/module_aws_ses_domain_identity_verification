variable "ses_domain_identity_verifications" {
  description = <<EOT
Map of ses_domain_identity_verifications, attributes below
Required:
    - domain
Optional:
    - region
    - timeouts (block):
        - create (optional)
EOT

  type = map(object({
    domain = string
    region = optional(string)
    timeouts = optional(object({
      create = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

