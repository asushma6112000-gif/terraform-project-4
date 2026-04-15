terraform {
  backend "s3" {
    bucket = "s3-for-terraform-project-prod"
    key    = "prod/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-lock-table-for-prod"
    encrypt = true
  }
}
