terraform {
  required_version = ">= 1.6.0"
}

# Shared-platform infrastructure entrypoint for: Dollar idea agent
# Keep this file small. Prefer shared modules from:
# /private/var/folders/79/bbxd8x_j595dbn241y9fynk00000gn/T/pytest-of-siddharthshankar/pytest-51/platform/terraform-modules

variable "project_name" {
  type    = string
  default = "dollarideaagent"
}

variable "use_shared_platform" {
  type    = bool
  default = true
}

module "frontend" {
  source       = "/private/var/folders/79/bbxd8x_j595dbn241y9fynk00000gn/T/pytest-of-siddharthshankar/pytest-51/platform/terraform-modules/vercel-static-site"
  project_name = var.project_name
}

module "api" {
  source       = "/private/var/folders/79/bbxd8x_j595dbn241y9fynk00000gn/T/pytest-of-siddharthshankar/pytest-51/platform/terraform-modules/aws-python-api"
  project_name = var.project_name
}

# Enable when this POC needs hosted Postgres.
# module "database" {
#   source       = "/private/var/folders/79/bbxd8x_j595dbn241y9fynk00000gn/T/pytest-of-siddharthshankar/pytest-51/platform/terraform-modules/neon-postgres"
#   project_name = var.project_name
# }
