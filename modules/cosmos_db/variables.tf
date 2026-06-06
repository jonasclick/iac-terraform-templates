# 


# GENERAL VARS
variable "project_abbreviation" {
  type        = string
  description = "Abbreviation of the project name (e.g. zgcn for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  description = "Specifies whether this ressource is used for dev test or prod."
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "location_abbreviation" {
  type        = string
  description = "Azure Region abbreviation (e.g. chn for Switzerland North)"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group where this resource should be created in."
}