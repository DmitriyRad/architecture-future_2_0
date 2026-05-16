variable "project_name" {
  description = "Имя проекта. Используется как префикс для Docker-ресурсов."
  type        = string
  default     = "future20"
}

variable "network_name" {
  description = "Имя локальной Docker-сети."
  type        = string
  default     = "future20-network"
}

variable "postgres_db" {
  description = "Имя базы данных для аналитического контура."
  type        = string
  default     = "future20_data"
}

variable "postgres_user" {
  description = "Пользователь PostgreSQL."
  type        = string
  default     = "future20"
}

variable "postgres_password" {
  description = "Пароль PostgreSQL. Для учебного стенда хранится в tfvars. Для production нужно использовать secret manager."
  type        = string
  sensitive   = true
}

variable "minio_root_user" {
  description = "Пользователь MinIO."
  type        = string
  default     = "future20admin"
}

variable "minio_root_password" {
  description = "Пароль MinIO. Для production нужно использовать secret manager."
  type        = string
  sensitive   = true
}

variable "postgres_external_port" {
  description = "Локальный порт PostgreSQL."
  type        = number
  default     = 5432
}

variable "redis_external_port" {
  description = "Локальный порт Redis."
  type        = number
  default     = 6379
}

variable "minio_api_external_port" {
  description = "Локальный порт S3 API MinIO."
  type        = number
  default     = 9000
}

variable "minio_console_external_port" {
  description = "Локальный порт консоли MinIO."
  type        = number
  default     = 9001
}

variable "api_gateway_external_port" {
  description = "Локальный порт API Gateway."
  type        = number
  default     = 8080
}

variable "portal_external_port" {
  description = "Локальный порт портала самообслуживания."
  type        = number
  default     = 8081
}

variable "data_catalog_external_port" {
  description = "Локальный порт Data Catalog."
  type        = number
  default     = 8082
}

variable "reporting_external_port" {
  description = "Локальный порт Reporting Service."
  type        = number
  default     = 8083
}
