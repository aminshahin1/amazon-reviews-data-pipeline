terraform {
  backend "s3" {
    bucket         = "capstone-amazon-tfstate-aminshahin1-20260304-01" # created in bootstrap
    key            = "amazon-infra/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "capstone-amazon-lock-table" # created in bootstrap
    encrypt        = true
  }
}
