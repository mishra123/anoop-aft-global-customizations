provider "aws" { region = var.primary_region }

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

locals {
  tags = merge(var.default_tags, {
    AccountId = data.aws_caller_identity.current.account_id
    Region    = data.aws_region.current.name
  })
}

resource "aws_s3_account_public_access_block" "account" {
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_guardduty_detector" "account" {
  count  = var.enable_guardduty ? 1 : 0
  enable = true
}

resource "aws_securityhub_account" "account" {
  count                    = var.enable_security_hub ? 1 : 0
  enable_default_standards = true
}

resource "aws_accessanalyzer_analyzer" "account" {
  count         = var.enable_access_analyzer ? 1 : 0
  analyzer_name = "ebos-account-zone-of-trust"
  type          = "ACCOUNT"
  tags          = local.tags
}

resource "aws_iam_account_password_policy" "human_iam_breakglass_only" {
  minimum_password_length        = 16
  require_lowercase_characters   = true
  require_numbers                = true
  require_symbols                = true
  require_uppercase_characters   = true
  allow_users_to_change_password = true
  max_password_age               = 90
  password_reuse_prevention      = 24
}
