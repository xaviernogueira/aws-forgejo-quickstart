# KMS key for encryption
resource "aws_kms_key" "backup" {
  description             = "KMS key for Forgejo backups"
  deletion_window_in_days = var.forgejo_backup_retention
  enable_key_rotation     = true
}

resource "aws_kms_alias" "backup" {
  name          = "alias/forgejo-backup"
  target_key_id = aws_kms_key.backup.key_id
}

# backup vault
resource "aws_backup_vault" "forgejo" {
  name        = "forgejo-backup-vault"
  kms_key_arn = aws_kms_key.backup.arn

  tags = {
    Name = "forgejo-backup-vault"
  }
}

resource "aws_backup_plan" "forgejo_stack" {
  name = "forgejo-complete-backup-plan"

  rule {
    rule_name         = "backup"
    target_vault_name = aws_backup_vault.forgejo.name
    schedule          = var.forgejo_backup_cron
    
    lifecycle {
      delete_after = var.forgejo_backup_retention
    }
    
    recovery_point_tags = {
      System = "Forgejo"
    }
  }

  tags = {
    Name = "forgejo-backup-plan"
  }
}

# this uses the same schedule to backup both the EVS and postgres
resource "aws_backup_selection" "forgejo_stack" {
  name         = "forgejo-complete-stack"
  plan_id      = aws_backup_plan.forgejo_stack.id
  iam_role_arn = aws_iam_role.backup.arn

  resources = [
    aws_ebs_volume.forgejo_data.arn,
    aws_db_instance.postgres.arn
  ]
}
