locals {
  connection_strings_master = join("\n",
    formatlist(
      "%s ansible_user=root ansible_host=%s etcd_member_name=etcd%d",
      var.k8s_master_names,
      var.k8s_master_ips,
      range(1, length(var.k8s_master_names) + 1)
    )
  )

  connection_strings_worker = join("\n",
    formatlist(
      "%s ansible_user=root ansible_host=%s",
      var.k8s_worker_names,
      var.k8s_worker_ips
    )
  )

  list_master = join("\n", var.k8s_master_names)
  list_worker = join("\n", var.k8s_worker_names)
}

resource "local_file" "inventory" {
  filename = var.ansible_inventory_file
  content  = templatefile("${path.module}/templates/inventory.tpl", {
    connection_strings_master = local.connection_strings_master
    connection_strings_worker = local.connection_strings_worker
    list_master               = local.list_master
    list_worker               = local.list_worker
  })
}
