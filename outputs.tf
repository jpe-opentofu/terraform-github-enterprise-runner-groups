output "names" {
  description = "Names of the enterprise runner groups."
  value       = keys(github_enterprise_actions_runner_group.this)
}

output "ids" {
  description = "Map of enterprise runner group names to IDs."
  value       = { for name, group in github_enterprise_actions_runner_group.this : name => group.id }
}
