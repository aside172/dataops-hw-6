terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.100"
    }
  }
  required_version = ">= 1.0"
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

# ============================================
# Сеть и подсеть
# ============================================
resource "yandex_vpc_network" "firewatch_network" {
  name = "firewatch-network"
}

resource "yandex_vpc_subnet" "firewatch_subnet" {
  name           = "firewatch-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.firewatch_network.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}

# ============================================
# Группа безопасности
# ============================================
resource "yandex_vpc_security_group" "firewatch_sg" {
  name       = "firewatch-sg"
  network_id = yandex_vpc_network.firewatch_network.id

  # SSH
  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "SSH access"
  }

  # HTTP (FastAPI)
  ingress {
    protocol       = "TCP"
    port           = 8000
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "FastAPI access"
  }

  ingress {
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "HTTP"
  }

  # Исходящий трафик
  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "Allow all outbound"
  }
}

# ============================================
# Виртуальная машина
# ============================================
resource "yandex_compute_instance" "firewatch_vm" {
  name        = "firewatch-api-server"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id  # Ubuntu 22.04 LTS
      size     = 15
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.firewatch_subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.firewatch_sg.id]
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }

  labels = {
    project     = "firewatch-ai"
    environment = "dev"
  }
}