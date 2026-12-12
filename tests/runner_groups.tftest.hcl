mock_provider "github" {}

run "unrestricted_group_clears_selected_workflows" {
  command = plan

  variables {
    enterprise_slug = "example-enterprise"
    runner_groups = [{
      name                       = "runners-public"
      allows_public_repositories = true
      restricted_to_workflows    = false
      selected_workflows         = ["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"]
    }]
  }

  assert {
    condition     = length(github_enterprise_actions_runner_group.this["runners-public"].selected_workflows) == 0
    error_message = "An unrestricted runner group must plan with no selected workflows."
  }
}

run "restricted_group_keeps_selected_workflows" {
  command = plan

  variables {
    enterprise_slug = "example-enterprise"
    runner_groups = [{
      name                    = "deploy"
      restricted_to_workflows = true
      selected_workflows      = ["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"]
    }]
  }

  assert {
    condition     = github_enterprise_actions_runner_group.this["deploy"].selected_workflows == tolist(["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"])
    error_message = "A restricted runner group must retain its selected workflows."
  }
}

run "names_output_matches_input_names" {
  command = plan

  variables {
    enterprise_slug = "example-enterprise"
    runner_groups = [
      {
        name                    = "deploy"
        restricted_to_workflows = true
        selected_workflows      = ["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"]
      },
      {
        name                    = "build"
        restricted_to_workflows = true
        selected_workflows      = ["example-org/example-repo/.github/workflows/build.yml@refs/heads/main"]
      }
    ]
  }

  assert {
    condition     = toset(output.names) == toset(["deploy", "build"])
    error_message = "The names output must contain the input runner group names."
  }
}

run "duplicate_names_fail_validation" {
  command = plan

  variables {
    enterprise_slug = "example-enterprise"
    runner_groups = [
      {
        name                    = "deploy"
        restricted_to_workflows = true
        selected_workflows      = ["example-org/example-repo/.github/workflows/deploy.yml@refs/heads/main"]
      },
      {
        name                    = "deploy"
        restricted_to_workflows = true
        selected_workflows      = ["example-org/example-repo/.github/workflows/build.yml@refs/heads/main"]
      }
    ]
  }

  expect_failures = [var.runner_groups]
}

run "restricted_group_requires_selected_workflows" {
  command = plan

  variables {
    enterprise_slug = "example-enterprise"
    runner_groups = [{
      name                    = "deploy"
      restricted_to_workflows = true
      selected_workflows      = []
    }]
  }

  expect_failures = [var.runner_groups]
}
