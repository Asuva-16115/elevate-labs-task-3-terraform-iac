# Pull the Docker image
resource "docker_image" "nginx" {
  name         = var.container_image
  keep_locally = true
}

# Create the Docker container
resource "docker_container" "web_server" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = var.container_internal_port
    external = var.container_external_port
  }

  restart = "unless-stopped"

  labels {
    label = "managed-by"
    value = "terraform"
  }

  labels {
    label = "project"
    value = "devops-internship-task-3"
  }
}