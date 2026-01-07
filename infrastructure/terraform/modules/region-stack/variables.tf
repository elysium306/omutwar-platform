variable "project" {
  type    = string
  default = "omutwar"
}

variable "region" {
  type = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "container_image" {
  type    = string
  default = "nginx:stable"
}

variable "container_port" {
  type    = number
  default = 80
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "certificate_arn" {
  type    = string
  default = ""
  description = "Optional ACM certificate ARN for HTTPS listener (must be in region)"
}

variable "domain_name" {
  type    = string
  default = ""
  description = "Optional FQDN to attach to ALB listener (requires Route53 or DNS config)"
}

variable "hosted_zone_id" {
  type    = string
  default = ""
  description = "Optional Route53 hosted zone id for DNS record creation"
}
