variable "owner" {
  description = "GitHub owner used to configure the provider."
  type        = string
}

variable "enterprise_slug" {
  description = "Slug of the GitHub enterprise that owns the runner groups."
  type        = string
}
