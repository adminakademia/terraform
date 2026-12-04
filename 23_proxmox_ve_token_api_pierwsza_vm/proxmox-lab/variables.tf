variable "proxmox_adres" {
  description = "Adres API naszego Proxmoksa"
  type        = string
}

variable "wezel" {
  description = "Nazwa węzła Proxmoksa"
  type        = string
  default     = "pve"
}

variable "adres_vm" {
  description = "Adres IP maszyny wirtualnej razem z maską"
  type        = string
}
