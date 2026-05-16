terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "future20_network" {
  name = var.network_name
}

resource "docker_volume" "postgres_data" {
  name = "${var.project_name}-postgres-data"
}

resource "docker_volume" "minio_data" {
  name = "${var.project_name}-minio-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "redis" {
  name         = "redis:7-alpine"
  keep_locally = true
}

resource "docker_image" "minio" {
  name         = "minio/minio:latest"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "postgres" {
  name  = "${var.project_name}-postgres"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]

  networks_advanced {
    name = docker_network.future20_network.name
  }

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }

  ports {
    internal = 5432
    external = var.postgres_external_port
  }

  restart = "unless-stopped"
}

resource "docker_container" "redis" {
  name  = "${var.project_name}-redis"
  image = docker_image.redis.image_id

  networks_advanced {
    name = docker_network.future20_network.name
  }

  ports {
    internal = 6379
    external = var.redis_external_port
  }

  restart = "unless-stopped"
}

resource "docker_container" "minio" {
  name  = "${var.project_name}-minio"
  image = docker_image.minio.image_id

  command = ["server", "/data", "--console-address", ":9001"]

  env = [
    "MINIO_ROOT_USER=${var.minio_root_user}",
    "MINIO_ROOT_PASSWORD=${var.minio_root_password}"
  ]

  networks_advanced {
    name = docker_network.future20_network.name
  }

  volumes {
    volume_name    = docker_volume.minio_data.name
    container_path = "/data"
  }

  ports {
    internal = 9000
    external = var.minio_api_external_port
  }

  ports {
    internal = 9001
    external = var.minio_console_external_port
  }

  restart = "unless-stopped"
}

resource "docker_container" "api_gateway" {
  name  = "${var.project_name}-api-gateway"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.future20_network.name
  }

  ports {
    internal = 80
    external = var.api_gateway_external_port
  }

  env = [
    "ROLE=api-gateway"
  ]

  restart = "unless-stopped"

  depends_on = [
    docker_container.postgres,
    docker_container.redis,
    docker_container.minio
  ]
}

resource "docker_container" "self_service_portal" {
  name  = "${var.project_name}-self-service-portal"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.future20_network.name
  }

  ports {
    internal = 80
    external = var.portal_external_port
  }

  env = [
    "ROLE=self-service-portal",
    "API_GATEWAY_URL=http://${docker_container.api_gateway.name}"
  ]

  restart = "unless-stopped"

  depends_on = [docker_container.api_gateway]
}

resource "docker_container" "data_catalog" {
  name  = "${var.project_name}-data-catalog"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.future20_network.name
  }

  ports {
    internal = 80
    external = var.data_catalog_external_port
  }

  env = [
    "ROLE=data-catalog",
    "POSTGRES_HOST=${docker_container.postgres.name}",
    "REDIS_HOST=${docker_container.redis.name}"
  ]

  restart = "unless-stopped"

  depends_on = [
    docker_container.postgres,
    docker_container.redis
  ]
}

resource "docker_container" "reporting_service" {
  name  = "${var.project_name}-reporting-service"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.future20_network.name
  }

  ports {
    internal = 80
    external = var.reporting_external_port
  }

  env = [
    "ROLE=reporting-service",
    "POSTGRES_HOST=${docker_container.postgres.name}",
    "MINIO_ENDPOINT=http://${docker_container.minio.name}:9000"
  ]

  restart = "unless-stopped"

  depends_on = [
    docker_container.postgres,
    docker_container.minio
  ]
}
