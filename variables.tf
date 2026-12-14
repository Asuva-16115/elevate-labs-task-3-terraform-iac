variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-iac-container"
}

variable "container_image" {
  description = "Docker image used for the container"
  type        = string
  default     = "nginx:alpine"
}

variable "container_internal_port" {
  description = "Internal port exposed by the container"
  type        = number
  default     = 80
}

variable "container_external_port" {
  description = "External port mapped to the container"
  type        = number
  default     = 8080
}