output "droplet_ips" {
  description = "The IP addresses of the created Droplets"
  value       = concat(module.k8s_master_nodes.*.droplet_ipv4_private_addresses, module.k8s_worker_nodes.*.droplet_ipv4_private_addresses)
}