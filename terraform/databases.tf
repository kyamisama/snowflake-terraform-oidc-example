resource "snowflake_database" "main" {
  name    = var.database_name
  comment = "Managed by Terraform [${var.environment}]"
}
