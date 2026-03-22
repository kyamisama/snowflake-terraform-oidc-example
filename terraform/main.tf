terraform {
  required_version = ">= 1.9"

  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 2.14"
    }
  }
}

locals {
  is_ci = var.snowflake_token != ""
}

provider "snowflake" {
  organization_name          = var.snowflake_organization_name
  account_name               = var.snowflake_account_name
  user                       = local.is_ci ? var.snowflake_ci_user : var.snowflake_user
  role                       = var.snowflake_role

  # CI: WORKLOAD_IDENTITY (OIDC) / ローカル: JWT鍵ペア認証
  authenticator              = local.is_ci ? "WORKLOAD_IDENTITY" : "JWT"
  workload_identity_provider = local.is_ci ? "OIDC" : null
  private_key                = try(file(var.private_key_path), null)
}
