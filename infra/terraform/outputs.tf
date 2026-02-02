# TODO: outputs utiles
# output "url" { value = "http://localhost:8080" }

output "app_container_name" {
  description = "Nom du conteneur Flask"
  value       = "${var.project_name}-flask" #docker_container.flask_app.name
}

output "nginx_container_name" {
  description = "Nom du conteneur NGINX"
  value       = "${var.project_name}-nginx" # docker_container.nginx.name
}

output "app_url" {
  description = "URL d'accès à l'application via NGINX"
  value       = "http://localhost:${var.nginx_port}"
}

output "docker_network_name" {
  description = "Nom du réseau Docker"
  value       = docker_network.app_network.name
}