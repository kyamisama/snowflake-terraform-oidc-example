# --------------------------
# Snowflake接続
# --------------------------
variable "snowflake_organization_name" {
  description = "Snowflake organization name"
  type        = string
}

variable "snowflake_account_name" {
  description = "Snowflake account name"
  type        = string
}

variable "snowflake_user" {
  description = "Snowflake user for local development (JWT auth)"
  type        = string
  default     = ""
}

variable "snowflake_ci_user" {
  description = "Snowflake SERVICE user for CI (OIDC auth)"
  type        = string
  default     = "GITHUB_ACTIONS_USER"
}

variable "snowflake_role" {
  description = "Snowflake role"
  type        = string
  default     = "SYSADMIN"
}

variable "private_key_path" {
  description = "Path to Snowflake RSA private key (.p8) - ローカル開発用"
  type        = string
  default     = ""
  sensitive   = true
}

variable "snowflake_token" {
  description = "CI判定用フラグ（値自体は使用されない）"
  type        = string
  default     = ""
  sensitive   = true
}

# --------------------------
# 環境/リソース
# --------------------------
variable "environment" {
  description = "Environment name: dev, staging, prod"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod"
  }
}

variable "database_name" {
  description = "Snowflake database name"
  type        = string
}
