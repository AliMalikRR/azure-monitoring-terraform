variable "region" {
  default     = "East US"
  type        = string
  description = "Main region for deployments, in this project"
}

variable "ssh_public_key" {
  type = string
}