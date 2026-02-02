############################################
# Docker provider
############################################
provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

############################################
# Docker network
############################################
resource "docker_network" "app_network" {
  name = "${var.project_name}-net"
}

############################################
# Flask image (build local)
############################################
resource "docker_image" "flask_app" {
  name = "tp-app:latest"

  build {
    context = "${path.module}/../../app"
  }
}

############################################
# Génération de l'inventory Ansible
############################################
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"

  content = <<-EOT
# ======================================================
# Inventory Ansible généré automatiquement par Terraform
# ======================================================

# Environnement        : dev
# Réseau Docker        : ${docker_network.app_network.name}
# Image applicative    : tp-app:latest
# Port applicatif      : ${var.flask_port}
# Port HTTP (NGINX)    : ${var.nginx_port}
# URL Application      : http://localhost:${var.nginx_port}

[local]
localhost ansible_connection=local

[all:vars]
APP_ENV=dev
APP_IMAGE=tp-app:latest
DOCKER_NETWORK=${docker_network.app_network.name}
APP_PORT=${var.flask_port}
NGINX_PORT=${var.nginx_port}
EOT
}