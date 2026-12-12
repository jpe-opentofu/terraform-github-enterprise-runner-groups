resource "github_enterprise_actions_runner_group" "this" {
  for_each = { for group in var.runner_groups : group.name => group }

  enterprise_slug            = var.enterprise_slug
  name                       = each.key
  visibility                 = "all"
  allows_public_repositories = each.value.allows_public_repositories
  restricted_to_workflows    = each.value.restricted_to_workflows
  selected_workflows         = each.value.restricted_to_workflows ? each.value.selected_workflows : []
}
