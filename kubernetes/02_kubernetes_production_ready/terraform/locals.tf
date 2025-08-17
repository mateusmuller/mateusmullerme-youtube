locals {
  agent        = "1"
  cidr         = "192.168.1.0/24"
  onboot       = true
  proxmox_node = "v01"
  scsihw       = "virtio-scsi-pci"
  template     = "ubuntu-2204-cloud-init"

  bridge = {
    interface = "vmbr0"
    model     = "virtio"
  }

  disks = {
    main = {
      backup  = "1"
      format  = "raw"
      type    = "disk"
      storage = "local-lvm"
      slot    = "0"
      discard = "on"
    }
    cloudinit = {
      backup  = "1"
      format  = "raw"
      type    = "cloudinit"
      storage = "local-lvm"
      slot    = "1"
    }
  }

  serial = {
    id   = "0"
    type = "socket"
  }

  cloud_init = {
    user           = "ubuntu"
    password       = "ubuntu"
    ssh_public_key = file("${path.module}/id_rsa.pub")
  }

  masters = {
    count = "3"
    name_prefix = "k8s-master"
    vmid_prefix = "300"
    cores = "2"
    disk_size = "110G"
    memory = "2048"
    sockets = "1"
    network_last_octect = 70
    tags = "masters"
  }

  workers = {
    count = "3"
    name_prefix = "k8s-worker"
    vmid_prefix = "400"
    cores = "1"
    disk_size = "110G"
    memory = "2048"
    sockets = "1"
    network_last_octect = 50
    tags = "workers"
  }
}
}
