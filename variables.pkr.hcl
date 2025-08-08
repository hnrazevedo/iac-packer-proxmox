variable "pm_iso_file" {
    type = string
}

variable "pm_iso_checksum" {
    type = string
}

variable "pm_iso_pool" {
    type = string
    default = "local:iso"
}

variable "pm_node" {
    type = string
}

variable "pm_password" {
    type = string
    default = ""
}

variable "pm_storage_format" {
    type = string
    default = "raw"
}

variable "pm_storage_pool" {
    type = string
    default = "local-lvm"
}

variable "pm_url" {
    type = string
}

variable "pm_username" {
    type = string
}

variable "pm_token" {
    type = string
    default = ""
}

variable "pm_skip_tls_verify" {
    type = bool
    default = true
}

variable "vm_id" {
    type = number
    default = 1000
}

variable "vm_mem_size" {
    type = number
    default = 4096
}

variable "vm_cpu_num" {
    type = number
    default = 4
}

variable "vm_root_disk_size" {
    type = string
    default = "50G"
}

variable "template_description" {
    type = string
}

variable "template_name" {
    type = string
}

variable "version" {
    type = string
}

variable "ssh_username" {
    type = string
}

variable "ssh_password" {
    type = string
}

variable "ssh_host" {
    type = string
}

variable "ssh_port" {
    type = number
    default = 22
}