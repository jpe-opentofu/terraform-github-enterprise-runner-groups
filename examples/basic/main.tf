provider "github" {
  owner = var.owner
}

module "runner_groups" {
  source = "../../"

  enterprise_slug = var.enterprise_slug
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
