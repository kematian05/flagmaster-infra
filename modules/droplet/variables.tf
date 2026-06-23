variable "do_region" {
  description = "The DigitalOcean region to create resources in"
  type        = string
}

variable "droplet_count" {
  description = "The number of nodes to create"
  type        = number
  default     = 0
}

variable "droplet_size" {
  description = "The size of the DigitalOcean droplets"
  type        = string
}

variable "droplet_name" {
  description = "The prefix for naming the droplets"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the droplets"
  type        = map(string)
}

variable "user_data" {
  description = "The user data script to configure the droplets"
  type        = string
  default     = "null"
}

variable "ssh_key_fingerprints" {
  description = "A list of SSH key fingerprints to associate with the droplets"
  type        = list(string)
  default     = []
}

variable "droplet_image" {
  description = "The image to use for the DigitalOcean droplets"
  type        = string
}