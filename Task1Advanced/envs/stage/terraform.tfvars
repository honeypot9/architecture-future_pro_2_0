# Baseline parameters for stage
yandex_token   = "oauth-token"
cloud_id       = "cloud-id"
folder_id      = "folder-id"
subnet_id      = "subnet-id"
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC... your-email@example.com"

service_name = "stage"

image_family = "debian-12"
zone         = "ru-central1-b"
platform_id  = "standard-v2"

vm_profile = {
  cpu_cores     = 4
  ram_gb     = 8
  core_fraction = 100
  data_disk_gb  = 60
  disk_type     = "network-ssd"
  enable_nat    = true
  preemptible   = false
}

boot_disk_size_gb = 30
boot_disk_type    = "network-ssd"
