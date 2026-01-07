variable "project" {
  type    = string
  default = "omutwar"
}

variable "region" {
  type    = string
  default = "us-east-1"
}


variable "artifact_bucket" {
  description = "S3 bucket containing packaged lambda artifacts (required in CI)"
  type        = string
  default     = ""
}

variable "artifact_key" {
  description = "S3 key for the packaged lambda artifact (e.g. lambda/ml/ml_package.zip)"
  type        = string
  default     = ""
}
