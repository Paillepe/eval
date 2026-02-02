variable "project_name" {
  type    = string
  default = "tp-app"
}

variable "nginx_port" {
  type    = number
  default = 8080
}

variable "flask_port" {
  type    = number
  default = 5000
}