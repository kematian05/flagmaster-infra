output "droplet_names" {
  value       = digitalocean_droplet.droplet.*.name
  description = "List of names of the created droplets"
}

output "droplet_ipv4_addresses" {
  value       = digitalocean_droplet.droplet.*.ipv4_address
  description = "List of IPv4 addresses of the created droplets"
}

output "droplet_ipv4_private_addresses" {
  value       = digitalocean_droplet.droplet.*.ipv4_address_private
  description = "List of private IPv4 addresses of the created droplets"
}