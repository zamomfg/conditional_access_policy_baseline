
variable "display_name" {
  type = string
}

variable "is_viewing_before_acceptance_required" {
  type    = bool
  default = true
}

variable "is_per_device_acceptance_required" {
  type    = bool
  default = false
}

variable "terms_expiration" {
  type = object({
    frequency     = string # ISO 8601 duration format. Like P365D
    startDateTime = string # ISO 8601 datetime format. Like 2026-02-26T00:00:00Z
  })
  default = null

  description = "The frequency uses ISO 8601 format like 'P365D' and startDateTime also uses ISO 8601 format like 2026-02-26T00:00:00Z"
}

variable "user_reaccept_required_frequency" {
  type    = string
  default = null

  description = "Time duration in ISO 8601 format, like 'P365D'"
}

variable "files" {
  type = list(object({
    file_path = string
    language  = string
    isDefault = bool
  }))

  validation {
    condition     = length(var.files) > 0
    error_message = "files must contain at least one file."
  }
}
