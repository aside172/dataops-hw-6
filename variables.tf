variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "image_id" {
  description = "ID образа Ubuntu 22.04 LTS"
  type        = string
  default     = "fd875m9ethhftod6n2vd"  # Ubuntu 22.04 LTS
}

variable "ssh_user" {
  description = "Имя пользователя для SSH"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}



variable "yc_token" {
  description = "OAuth-токен для доступа к Yandex Cloud"
  type        = string
  sensitive   = true   # скрывает значение в логах/выводе
}