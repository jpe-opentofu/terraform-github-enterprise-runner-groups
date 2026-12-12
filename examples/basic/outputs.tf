output "runner_group_ids" {
  description = "Map of enterprise runner group names to IDs."
  value       = module.runner_groups.ids
}
