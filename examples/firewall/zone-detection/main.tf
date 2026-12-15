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
          rules = [
            {
              # Set Log on the rule that evaluates the accumulated OWASP score.
              id     = "6179ae15870a4bb7b2d480d4843b323c"
              action = "log"
            },
          ]
        }
      }
    },
  ]
}
