variable "primary_region" { type = string, default = "ap-southeast-2" }
variable "allowed_regions" { type = list(string), default = ["ap-southeast-2", "ap-southeast-4", "ap-southeast-6", "us-east-1"] }
variable "default_tags" { type = map(string), default = { ManagedBy = "AFT", IaC = "Terraform", BusinessUnit = "UU" } }
variable "enable_security_hub" { type = bool, default = true }
variable "enable_guardduty" { type = bool, default = true }
variable "enable_access_analyzer" { type = bool, default = true }
