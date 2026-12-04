output "wezly" {
  value = data.proxmox_virtual_environment_nodes.wezly.names
}

output "polaczenie_ssh" {
  value = "ssh kursant@${split("/", var.adres_vm)[0]}"
}

output "adresy_z_agenta" {
  value = proxmox_virtual_environment_vm.debian.ipv4_addresses
}
