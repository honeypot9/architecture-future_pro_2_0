# Baseline parameters for dev
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC... your-email@example.com"

service_name = "dev"

image_family = "debian-12"
zone         = "ru-central1-a"
platform_id  = "standard-v2"

vm_profile = {
  cpu_cores     = 2
  ram_gb     = 4
  core_fraction = 20
  data_disk_gb  = 30
  disk_type     = "network-hdd"
  enable_nat    = true
  preemptible   = true
}

boot_disk_size_gb = 20
boot_disk_type    = "network-ssd"
