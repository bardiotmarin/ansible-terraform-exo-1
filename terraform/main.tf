terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 3.0.1"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}


resource "docker_image" "lamp" {
  name         = "lamp-stack-image:latest"
  keep_locally = true
}

resource "docker_container" "lamp_server" {
  image = docker_image.lamp.image_id
  name  = "lamp-server"

  ports {
    internal = 80
    external = 8081
  }

  # command = ["/entrypoint.sh"] # Configured in Packer image ENTRYPOINT
}

