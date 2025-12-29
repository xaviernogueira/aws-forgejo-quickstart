resource "aws_security_group" "forgejo_server" {
  name        = "forgejo-server-sg"
  description = "Security group for Forgejo server"
  vpc_id      = aws_vpc.main.id
  
  # Forgejo FE only from your machine only (port 3000)
  ingress {
    description = "HTTP from anywhere"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = [var.local_ip_with_range]
  }
  
  # SSH + Git SSH server managment from your machine only
  ingress {
    description = "Git SSH from anywhere"
    from_port   = 222
    to_port     = 222
    protocol    = "tcp"
    cidr_blocks = [var.local_ip_with_range]
  }
  
  ingress {
    description = "SSH management"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.local_ip_with_range]
  }
  
  # Outbound traffic is unrestricted for RDS and image download
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  tags = {
    Name = "forgejo-server-sg"
  }
}

resource "aws_security_group" "rds" {
  name        = "rds-postgres-sg"
  description = "Security group for RDS PostgreSQL"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "PostgreSQL from laptop"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [var.local_ip_with_range]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-postgres-sg"
  }
}

resource "aws_security_group_rule" "rds_from_forgejo" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.forgejo_server.id
  security_group_id        = aws_security_group.rds.id
  description              = "PostgreSQL from Forgejo server"
}


