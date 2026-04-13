terraform {
  required_providers {
    snowflake = {
      source  = "snowflakedb/snowflake"
      version = "~> 0.100.0"
    }
  }
}

locals {
  project_prefix           = var.project_prefix
  effective_database_name  = var.database_name != "" ? var.database_name : "${local.project_prefix}_db"
  effective_schema_name    = var.schema_name   != "" ? var.schema_name   : "${local.project_prefix}_schema"
}

resource "snowflake_database" "this" {
  name    = local.effective_database_name
  comment = var.database_comment
}

resource "snowflake_schema" "this" {
  database            = snowflake_database.this.name
  name                = "CAPSTONE_AMAZON_SCHEMA"
  comment             = "Capstone : amazon RAW Schema"
  is_transient        = false
  with_managed_access = false
}
