terraform {
  required_version = ">= 1.6.0, < 2.0.0" # provider bpg/proxmox wymaga Terraform 1.6 lub nowszego

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.120.0"
    }
  }
}
