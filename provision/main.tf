locals {
  droplet_image         = "ubuntu-22-04-x64"
  droplet_size          = "s-4vcpu-8gb"
  gitlab_droplet_size   = "s-4vcpu-8gb"
  k8s_master_node_count = 1
  k8s_worker_node_count = 2
  ssh_public_key        = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKowASZzn92ln4K/szbNzjaI3lDbdY76K+kypNE/9YfL root@ubuntu-s-2vcpu-4gb-fra1-01"
}

resource "digitalocean_ssh_key" "default" {
  name       = "Default SSH Key"
  public_key = local.ssh_public_key
}

module "k8s_master_nodes" {
  source        = "../modules/droplet"
  droplet_name  = "k8s-master-node-${count.index + 1}"
  do_region     = var.do_region
  droplet_image = local.droplet_image
  droplet_size  = local.droplet_size
  count         = local.k8s_master_node_count
  tags = {
    "role" : "k8s-master"
  }
  ssh_key_fingerprints = [digitalocean_ssh_key.default.fingerprint]
}

module "k8s_worker_nodes" {
  source        = "../modules/droplet"
  droplet_name  = "k8s-worker-${count.index + 1}"
  do_region     = var.do_region
  droplet_image = local.droplet_image
  droplet_size  = local.droplet_size
  count         = local.k8s_worker_node_count
  tags = {
    "role" : "k8s-worker"
  }
  ssh_key_fingerprints = [digitalocean_ssh_key.default.fingerprint]
}

module "ansible_inventory_file" {
  source                 = "../modules/ansible-inventory"
  ansible_inventory_file = "../ansible/inventory.ini"
  k8s_master_names       = flatten(module.k8s_master_nodes.*.droplet_names)
  k8s_worker_names       = flatten(module.k8s_worker_nodes.*.droplet_names)
  k8s_master_ips         = flatten(module.k8s_master_nodes.*.droplet_ipv4_addresses)
  k8s_worker_ips         = flatten(module.k8s_worker_nodes.*.droplet_ipv4_addresses)
}