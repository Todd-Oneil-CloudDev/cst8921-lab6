# variables.tf

variable "subscription_id" {
  description = "Maps to AZURE_SUBSCRIPTION_ID env var in the Python script"
  type        = string
  default = "your subscription id"
}

variable "resource_group_name" {
  description = "Maps to AZURE_RG env var"
  type        = string
  default = "cst8921-lab6-rg"
}

variable "location" {
  description = "Maps to AZURE_LOCATION env var"
  type        = string
  default = "canadacentral"
}

variable "storage_account_name" {
  description = "Maps to STORAGE_ACCOUNT_NAME env var"
  type        = string
  default = "cst8921lab6<initials><some number>"
}