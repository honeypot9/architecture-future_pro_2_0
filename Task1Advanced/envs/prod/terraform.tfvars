# Baseline parameters for prod
yandex_token   = "oauth-token"
cloud_id       = "cloud-id"
folder_id      = "folder-id"
subnet_id      = "subnet-id"
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC... your-email@example.com"

service_name = "prod"

image_family = "debian-12"
zone         = "ru-central1-c"
platform_id  = "standard-v3"

vm_profile = {
  cpu_cores     = 8
  ram_gb     = 16
  core_fraction = 100
  data_disk_gb  = 120
  disk_type     = "network-ssd"
  enable_nat    = false
  preemptible   = false
}

boot_disk_size_gb = 40
boot_disk_type    = "network-ssd"
