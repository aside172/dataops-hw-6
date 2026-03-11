output "vm_public_ip" {
  description = "Публичный IP-адрес виртуальной машины"
  value       = yandex_compute_instance.firewatch_vm.network_interface[0].nat_ip_address
}

output "vm_private_ip" {
  description = "Приватный IP-адрес виртуальной машины"
  value       = yandex_compute_instance.firewatch_vm.network_interface[0].ip_address
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = yandex_compute_instance.firewatch_vm.name
}

output "ssh_command" {
  description = "Команда для подключения по SSH"
  value       = "ssh ${var.ssh_user}@${yandex_compute_instance.firewatch_vm.network_interface[0].nat_ip_address}"
}