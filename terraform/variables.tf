variable "region" {
  default = "eu-north-1"
}

variable "instance_type" {
  default = "t3.small"
}

variable "key_name" {
  description = "AWS Key Pair name"
}

variable "allowed_ip" {
  description = "IP allowed to SSH"
}