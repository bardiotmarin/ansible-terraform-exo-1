output "container_name" {
  value = docker_container.lamp_server.name
}

output "website_url" {
  value = "http://localhost:8080"
}

