variable "hosted_zone_id" {
  description = "The Route53 hosted zone ID where records will be created"
  type        = string
}

variable "record_name" {
  description = "The DNS record name to create (e.g. api.example.com)"
  type        = string
}

variable "targets" {
  description = "List of targets to route to. Each target must include: name, dns, zone_id, region"
  type = list(object({
    name    = string
    dns     = string
    zone_id = string
    region  = string
  }))
}

variable "ttl" {
  description = "TTL for non-alias records (unused for alias records but kept for flexibility)"
  type        = number
  default     = 60
}

variable "routing_policy" {
  description = "Routing policy to use: 'latency' (default) or 'geolocation'"
  type        = string
  default     = "latency"
}

variable "evaluate_target_health" {
  description = "Whether Route53 should evaluate the health of the alias target (ALB)"
  type        = bool
  default     = true
}
