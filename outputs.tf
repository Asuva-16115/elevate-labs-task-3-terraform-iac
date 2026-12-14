output "container_id" {
  description = "ID of the created Docker container"
  value       = docker_container.web_server.id
}

output "container_name" {
  description = "Name of the deployed Docker container"
  value       = docker_container.web_server.name
}

output "application_url" {
  description = "URL to access the Nginx web server"
  value       = "http://localhost:${var.container_external_port}"
}

output "docker_image" {
  description = "Docker image used for deployment"
  value       = docker_image.nginx.name
}