
variable "id" {
  type = string

  validation {
    condition     = can(regex("^c([1-9]|[1-9][0-9])$", var.id))
    error_message = "id must be in the range c1 to c99."
  }
}

variable "display_name" {
  type = string
}

variable "description" {
  type = string
}

variable "is_available" {
  type = bool
}
