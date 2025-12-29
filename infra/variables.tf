
variable "local_ip_with_range" {
  description = "IP address you want to connect to Forgejo from with byte range."
  type = string
  sensitive = true
}

variable "region" {
  type = string
  default = "us-east-1"
}

variable "forgejo_db_instance_id" {
  type        = string 
  default     = "postgres-db"
}

variable "forgejo_db_instance_class" {
  type        = string 
  default     = "db.t3.micro"
}

variable "forgejo_db_postgres_version" {
  type        = string 
  default     = "17.6"
}

variable "forgejo_db_storage" {
  type        = number 
  default     = 20
}

variable "forgejo_db_name" {
  type        = string
  sensitive   = true
  default = "postgres"
}

variable "forgejo_db_user" {
  type        = string
  sensitive   = true
}

variable "forgejo_db_password" {
  type        = string
  sensitive   = true
}

variable "availability_zone_1" {
  description = "Primary AZ for RDS"
  type        = string
  default     = "us-east-1a"
}

variable "availability_zone_2" {
  description = "Secondary AZ for RDS"
  type        = string
  default     = "us-east-1b"
}

variable "forgejo_instance_type" {
  type        = string 
  default     = "t3.micro"
}

variable "forgejo_instance_key" {
  description = "This must be created via ClickOps or CLI before runnning terraform!"
  type        = string 
  default     = "forgejo-key"
}

variable "forgejo_ebs_size" {
  type        = number 
  default     = 30
}

variable "forgejo_backup_cron" {
  type        = string
  default     = "cron(0 10 ? * SUN *)"
}

variable "forgejo_backup_retention" {
    description = "How long to hold db + code base in vault"
    type = number
    default = 30
}
