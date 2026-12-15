resource "cloudflare_ruleset" "this" {
  count = var.enabled ? 1 : 0

  description = var.description
  kind        = var.kind
  name        = var.name
  phase       = var.phase
  rules       = var.rules
  zone_id     = var.zone_id
}

resource "cloudflare_leaked_credential_check" "this" {
  count = var.enabled && var.leaked_credentials_detection_enabled != null ? 1 : 0

  zone_id = var.zone_id
  enabled = var.leaked_credentials_detection_enabled
}
