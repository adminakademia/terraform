resource "proxmox_download_file" "debian13" {
  node_name    = var.wezel
  datastore_id = "local"
  content_type = "import"
  url          = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
  file_name    = "debian-13-genericcloud-amd64.qcow2"
  overwrite    = false
}

resource "proxmox_virtual_environment_vm" "debian" {
  node_name = var.wezel
  vm_id     = 2301
  name      = "lab23-debian"

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 1024
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = proxmox_download_file.debian13.id
    interface    = "virtio0"
    size         = 10
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    datastore_id = "local-lvm"
    upgrade      = false

    ip_config {
      ipv4 {
        address = var.adres_vm
      }
    }

    user_account {
      username = "kursant"
      keys     = [trimspace(file("~/.ssh/id_ed25519.pub"))]
    }
  }

  agent {
    enabled = false
  }

  operating_system {
    type = "l26"
  }

  serial_device {}

  stop_on_destroy = true
}
