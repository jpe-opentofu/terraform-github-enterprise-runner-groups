# GitHub Enterprise Actions Runner Groups

> [!WARNING]
> Deprecated. This module wraps a single resource type, `github_enterprise_actions_runner_group`. Declare that resource directly in
> your configuration instead, with a `moved` block from this module's address to keep state. See
> [When to write a module](https://developer.hashicorp.com/terraform/language/modules/develop).

This module manages GitHub Enterprise Actions runner groups with the `integrations/github` provider, including workflow restrictions and stable outputs
for group names and IDs.

## Usage

```hcl
module "runner_groups" {
  source = "git::https://github.com/jpe-opentofu/terraform-github-enterprise-runner-groups.git?ref=v0"

  enterprise_slug = "example-enterprise"
  runner_groups = [
    {
      name                       = "runners-public"
      allows_public_repositories = true
      restricted_to_workflows    = false
    },
    {
      name                    = "deploy"
      restricted_to_workflows = true
      selected_workflows      = ["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"]
    }
  ]
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| terraform | >= 1.6 |
| github | >= 6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| github | >= 6.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [github_enterprise_actions_runner_group.this](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/enterprise_actions_runner_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| enterprise\_slug | Slug of the GitHub enterprise that owns the runner groups. | `string` | n/a | yes |
| runner\_groups | Enterprise runner groups to manage. A group restricted to workflows runs only its selected\_workflows. | ```list(object({ name = string allows_public_repositories = optional(bool, false) restricted_to_workflows = optional(bool, true) selected_workflows = optional(list(string), []) }))``` | `[]` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| ids | Map of enterprise runner group names to IDs. |
| names | Names of the enterprise runner groups. |
<!-- END_TF_DOCS -->
