# Unfortunately, the backend configuration does not currently support expressions, variables, or functions.
# link: https://terragrunt.gruntwork.io/docs/features/state-backend/#motivation
#
# So, it seems we need to manually put actual values here.
# remote_state {
#     backend = "s3"
#     config = {
#         bucket = "infra-state"
#         key = "ml-platform/terraform.tfstate"
#         region = "us-east-1"
#         encrypt = true
#         dynamodb_table = "ml-infra-locks"
#     }
# }

locals {
  # Default used globally by each resource
  default_tags = {
    Terraform = "true"
    Environment = "primary"
  }
}

# Generate an AWS provider block
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "aws" {
  region = "${local.aws_region}"

  default_tags {
    tags = ${jsonencode(local.default_tags)}
  }

  # Only these AWS Account IDs may be operated on by this template
  allowed_account_ids = ["${local.account_id}"]
}
EOF
}

terraform {
  source = "tfr:///terraform-aws-modules/vpc/aws?version=5.16.0"
}

# Configure the inputs for the module
inputs = {
  name = "my-vpc"
  cidr = "10.0.0.0/16"
}
