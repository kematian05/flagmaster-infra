resource "digitalocean_droplet" "droplet" {
  name   = var.droplet_name
  region = var.do_region
  image  = var.droplet_image
  size   = var.droplet_size
  tags = [for tag_key, tag_value in var.tags : "${tag_key}:${tag_value}"]
  user_data = var.user_data
  ssh_keys = [for key in var.ssh_key_fingerprints : key]
}