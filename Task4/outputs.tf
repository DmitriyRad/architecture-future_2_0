output "network_name" {
  description = "Имя созданной Docker-сети."
  value       = docker_network.future20_network.name
}

output "postgres_connection" {
  description = "Подключение к PostgreSQL с локальной машины."
  value       = "postgresql://${var.postgres_user}:***@localhost:${var.postgres_external_port}/${var.postgres_db}"
}

output "redis_connection" {
  description = "Подключение к Redis с локальной машины."
  value       = "redis://localhost:${var.redis_external_port}"
}

output "minio_api_url" {
  description = "MinIO S3 API."
  value       = "http://localhost:${var.minio_api_external_port}"
}

output "minio_console_url" {
  description = "MinIO Console."
  value       = "http://localhost:${var.minio_console_external_port}"
}

output "api_gateway_url" {
  description = "API Gateway."
  value       = "http://localhost:${var.api_gateway_external_port}"
}

output "self_service_portal_url" {
  description = "Портал самообслуживания."
  value       = "http://localhost:${var.portal_external_port}"
}

output "data_catalog_url" {
  description = "Data Catalog."
  value       = "http://localhost:${var.data_catalog_external_port}"
}

output "reporting_service_url" {
  description = "Reporting Service."
  value       = "http://localhost:${var.reporting_external_port}"
}
