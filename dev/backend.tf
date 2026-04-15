terraform {
  backend "s3" {
    bucket = "s3-for-terraform-project-dev"
    key    = "dev/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-lock-table-for-dev"
    encrypt = true
  }
}
