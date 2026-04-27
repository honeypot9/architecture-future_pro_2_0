output "instance_id" {
  description = "ID виртуальной машины"
  value       = module.vm_remote.instance_id
}

output "public_ip" {
  description = "Публичный IP"
  value       = module.vm_remote.public_ip
}

output "private_ip" {
  description = "Внутренний IP"
  value       = module.vm_remote.private_ip
}
