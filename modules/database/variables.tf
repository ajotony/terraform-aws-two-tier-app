variable "project_name" {
  type = string
}

variable "subnet_1_id" {
  type = string
}

variable "subnet_2_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "allocated_storage" {
  type = number
}

variable "instance_class" {
  type = string
}

variable "db_name" {
  type = string
}

variable "username" {
  type = string
}

variable "password" {
  type      = string
  sensitive = true
}