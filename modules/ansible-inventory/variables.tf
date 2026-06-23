variable "ansible_inventory_file" {
  description = "Path to the Ansible inventory file."
  type        = string
}

variable "k8s_master_names" {
  description = "Name of the Kubernetes master node."
  type        = list(string)
}

variable "k8s_worker_names" {
  description = "Name of the Kubernetes worker nodes."
  type        = list(string)
}

variable "k8s_master_ips" {
  description = "IP address of the Kubernetes master node."
  type        = list(string)
}

variable "k8s_worker_ips" {
  description = "IP address of the Kubernetes worker nodes."
  type        = list(string)
}

variable "elk_names" {
  description = "List of ELK droplet names"
  type        = list(string)
  default     = []
}

variable "elk_ips" {
  description = "List of ELK droplet IP addresses"
  type        = list(string)
  default     = []
}