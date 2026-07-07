variable "gcp_project_id" {
  description = "ID del proyecto GCP"
  type        = string
  default     = "eva-marketing-x-agent"
}

variable "gcp_region" {
  description = "Región de GCP"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "Zona de GCP"
  type        = string
  default     = "us-central1-a"
}

variable "my_ip" {
  description = "Tu IP pública para acceso al firewall (sin /32)"
  type        = string
}

# ============================================================
# N8N
# ============================================================

variable "n8n_user" {
  description = "Usuario para acceder a n8n"
  type        = string
  default     = "admin"
}

variable "n8n_password" {
  description = "Password para acceder a n8n"
  type        = string
  sensitive   = true
}

# ============================================================
# APIs
# ============================================================

variable "claude_api_key" {
  description = "API Key de Anthropic (Claude)"
  type        = string
  sensitive   = true
}

variable "adzuna_app_id" {
  description = "App ID de Adzuna (developer.adzuna.com)"
  type        = string
}

variable "adzuna_app_key" {
  description = "App Key de Adzuna"
  type        = string
  sensitive   = true
}

variable "callmebot_api_key" {
  description = "API Key de Callmebot para WhatsApp"
  type        = string
  sensitive   = true
}

# ============================================================
# MÁQUINA
# ============================================================

variable "machine_type" {
  description = "Tipo de máquina GCP"
  type        = string
  default     = "e2-small"
}

variable "disk_size_gb" {
  description = "Tamaño del disco en GB"
  type        = number
  default     = 30
}
