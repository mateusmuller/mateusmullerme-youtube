resource "proxmox_vm_qemu" "workers" {
  count = local.workers.count

  target_node = local.proxmox_node
    vmid        = tostring(local.workers.vmid_prefix + count.index)
  name        = format("%s-%s", local.workers.name_prefix, count.index)

  onboot = local.onboot
  clone  = local.template
  agent  = local.agent

    cores   = tostring(local.workers.cores)
  ciuser  = local.cloud_init.user
  sshkeys = local.cloud_init.ssh_public_key
  ipconfig0 = format(
    "ip=%s/24,gw=%s",
    cidrhost(local.cidr, local.workers.network_last_octect + count.index),
    cidrhost(local.cidr, 1)
  )

  network {
    bridge = local.bridge.interface
    model  = local.bridge.model
  }

    # id removido, não suportado
  scsihw = local.scsihw


  # disco cloud-init
  disk {
      backup  = tostring(local.disks.cloudinit.backup)
    #format = local.disks.cloudinit.format
    type    = local.disks.cloudinit.type
    storage = local.disks.cloudinit.storage
    slot    = local.disks.cloudinit.slot
    size    = "2G"
  }

  # disco principal
  disk {
      backup = tostring(local.disks.main.backup)
    #format  = local.disks.main.format
    type    = local.disks.main.type
    storage = local.disks.main.storage
    size    = local.workers.disk_size
      slot    = tostring(local.disks.main.slot)
    discard = local.disks.main.discard
  }

  # ...existing code...
}
