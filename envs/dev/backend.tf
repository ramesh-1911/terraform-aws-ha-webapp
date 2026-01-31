terraform {
  backend "s3" {
    bucket         = "ramesh-terraform-state-ap-south-1"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
