variable "resource_group_name" {
  description = "Nazwa istniejącej grupy zasobów Azure dla projektu."
  type        = string
  nullable    = false
}

variable "storage_account_name" {
  description = "Globalnie unikalna nazwa nowego konta magazynu."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Nazwa musi mieć od 3 do 24 znaków i zawierać wyłącznie małe litery lub cyfry."
  }
}

variable "sas_validity_hours" {
  description = "Czas ważności tokenu SAS w godzinach."
  type        = number
  default     = 1

  validation {
    condition     = var.sas_validity_hours > 0 && floor(var.sas_validity_hours) == var.sas_validity_hours
    error_message = "Czas ważności musi być dodatnią liczbą całkowitą godzin."
  }
}
