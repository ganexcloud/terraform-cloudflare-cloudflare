# Rulesets

Ruleset Engine module. Use `http_request_firewall_managed` with `skip` or `execute` rules for WAF Managed Rules.

## Leaked Credentials Detection

Use a single module instance per zone to manage Leaked Credentials Detection. If you already have a
module instance for the zone's managed rules, add the input to that instance and keep its rules.
Setting the module's `enabled` input to `false` removes both resources from its configuration.

| `leaked_credentials_detection_enabled` | Zone setting |
| --- | --- |
| Omitted or `null` | Left unmanaged |
| `true` | Managed and enabled |
| `false` | Managed and disabled |

The [Log mode example](../../../../examples/firewall/zone-detection/main.tf) enables detection and
deploys the Cloudflare Managed Ruleset and Cloudflare OWASP Core Ruleset in Log mode.
Detection populates signals in Security Analytics. Configure mitigation, such as a managed
challenge, in a separate rule that matches those signals.
[Cloudflare detection and mitigation examples](https://developers.cloudflare.com/waf/detections/leaked-credentials/terraform-examples/)

To switch off detection, keep the module enabled and apply
`leaked_credentials_detection_enabled = false`. With provider 5.26.0, omitting the input or setting
it to `null` after managing detection removes the resource from Terraform state on apply and leaves
the zone setting at its current value. To disable detection and then stop managing it, apply
`false` first.
[Provider 5.26.0 resource lifecycle](https://github.com/cloudflare/terraform-provider-cloudflare/blob/v5.26.0/internal/services/leaked_credential_check/resource.go#L173-L190)

### Move detection into the module

If the same Terraform state already manages the zone through a standalone
`cloudflare_leaked_credential_check`, remove that resource declaration, set
`leaked_credentials_detection_enabled` to the current value, and add this block in the consumer
configuration. The example assumes the standalone resource is named `zone` and the module call is
named `rulesets`. Substitute your existing addresses as needed.

```hcl
moved {
  from = cloudflare_leaked_credential_check.zone
  to   = module.rulesets.cloudflare_leaked_credential_check.this[0]
}
```

Check that the plan shows a move with zero creates and zero destroys for the detection setting.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_cloudflare"></a> [cloudflare](#requirement\_cloudflare) | >= 5.25.0, < 6.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_cloudflare"></a> [cloudflare](#provider\_cloudflare) | >= 5.25.0, < 6.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [cloudflare_leaked_credential_check.this](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/leaked_credential_check) | resource |
| [cloudflare_ruleset.this](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/ruleset) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_description"></a> [description](#input\_description) | Ruleset description. | `string` | n/a | yes |
| <a name="input_enabled"></a> [enabled](#input\_enabled) | Whether to manage resources with this module. | `bool` | `true` | no |
| <a name="input_kind"></a> [kind](#input\_kind) | Ruleset kind. | `string` | n/a | yes |
| <a name="input_leaked_credentials_detection_enabled"></a> [leaked\_credentials\_detection\_enabled](#input\_leaked\_credentials\_detection\_enabled) | Whether to enable leaked credentials detection for the zone. Null leaves the setting unmanaged. | `bool` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Ruleset name. | `string` | n/a | yes |
| <a name="input_phase"></a> [phase](#input\_phase) | Ruleset phase. | `string` | n/a | yes |
| <a name="input_rules"></a> [rules](#input\_rules) | Ruleset rule objects, in the `cloudflare_ruleset` v5 schema. Typed as `any`, as in the legacy module, so rules with different shapes (for example `execute` and `skip`) can share one list. | `any` | `[]` | no |
| <a name="input_zone_id"></a> [zone\_id](#input\_zone\_id) | Zone ID. | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
