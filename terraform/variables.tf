variable "yc_token" {
  type      = string
  sensitive = true
}

variable "yc_cloud_id" {
  type = string
}

variable "yc_folder_id" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "ssh_key_path" {
  type    = string
  default = "~/.ssh/id_rsa.pub"
}
