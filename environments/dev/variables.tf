# GENERAL VARS
variable "project_abbreviation" {
  type        = string
  default     = "zgcn"
  description = "Abbreviation of the project name (e.g. zgcn for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Specifies whether this ressource is used for dev test or prod."
}

variable "location" {
  type        = string
  default     = "switzerlandnorth"
  description = "Azure Region"
}

variable "location_abbreviation" {
  type        = string
  default     = "chn"
  description = "Azure Region abbreviation (e.g. chn for Switzerland North)"
}

# Resource Group Name omitted here, as it gets dynamically generated inside main.tf