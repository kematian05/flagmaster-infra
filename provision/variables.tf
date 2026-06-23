variable "aws_region" {
  type        = string
  default     = "us-west-2"
  description = "AWS region to deploy resources in"
}

variable "do_region" {
  type        = string
  default     = "fra1"
  description = "DigitalOcean region to deploy resources in"
}