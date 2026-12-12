variable "enterprise_slug" {
  description = "Slug of the GitHub enterprise that owns the runner groups."
  type        = string
}

variable "runner_groups" {
  description = "Enterprise runner groups to manage. A group restricted to workflows runs only its selected_workflows."
  type = list(object({
    name                       = string
    allows_public_repositories = optional(bool, false)
    restricted_to_workflows    = optional(bool, true)
    selected_workflows         = optional(list(string), [])
  }))
  default = []

  validation {
    condition     = length(var.runner_groups) == length(toset([for group in var.runner_groups : group.name]))
    error_message = "Runner group names must be unique."
  }

  validation {
    condition = alltrue([
      for group in var.runner_groups : !group.restricted_to_workflows || length(group.selected_workflows) > 0
    ])
    error_message = "Every runner group restricted to workflows must select at least one workflow."
  }
}
