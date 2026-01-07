provider "aws" {
  region = var.region
}

resource "aws_dynamodb_table" "api_keys" {
  name         = "${var.project}-api-keys-${var.region}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "api_key"
  attribute {
    name = "api_key"
    type = "S"
  }
  tags = { Project = var.project }
}
