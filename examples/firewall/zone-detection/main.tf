module "rulesets" {
  source = "../../../modules/firewall/modules/rulesets"

  description                          = "Cloudflare managed rules in Log mode"
  kind                                 = "zone"
  name                                 = "Managed rules"
  phase                                = "http_request_firewall_managed"
  zone_id                              = var.zone_id
  leaked_credentials_detection_enabled = true

  rules = [
    {
      ref        = "execute_cloudflare_managed_ruleset"
      action     = "execute"
      expression = "true"
      action_parameters = {
        id = "efb7b8c949ac4650a09736fc376e9aee"
        overrides = {
          action = "log"
        }
      }
    },
    {
      ref        = "execute_cloudflare_owasp_core_ruleset"
      action     = "execute"
      expression = "true"
      action_parameters = {
        id = "4814384a9e5d4991b9815dcfc25d2f1f"
        overrides = {
          # Keep PL1 by disabling every higher paranoia level.
          categories = [
            {
              category = "paranoia-level-2"
              enabled  = false
            },
            {
              category = "paranoia-level-3"
              enabled  = false
            },
            {
              category = "paranoia-level-4"
              enabled  = false
            },
          ]
          rules = [
            {
              # Apply Log at the accumulated OWASP score threshold.
              id              = "6179ae15870a4bb7b2d480d4843b323c"
              action          = "log"
              score_threshold = 40
            },
          ]
        }
      }
    },
  ]
}
