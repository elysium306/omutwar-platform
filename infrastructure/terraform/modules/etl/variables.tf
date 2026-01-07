variable "project" {
  description = "Project name"
  type        = string
  default     = "omutwar"
}

variable "region" {
  description = "AWS region to deploy ETL resources"
  type        = string
  default     = "us-east-1"
}

variable "artifact_bucket" {
  description = "S3 bucket containing packaged lambda artifacts (required in CI)"
  type        = string
  default     = ""
}

variable "artifact_key" {
  description = "S3 key for the packaged lambda artifact (e.g. lambda/etl/etl_package.zip)"
  type        = string
  default     = ""
}

variable "raw_bucket_name" {
  description = "S3 bucket name for raw data"
  type        = string
  default     = "${var.project}-etl-raw-${var.region}"
}

variable "processed_bucket_name" {
  description = "S3 bucket name for processed data"
  type        = string
  default     = "${var.project}-etl-processed-${var.region}"
}
