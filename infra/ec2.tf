resource "aws_instance" "forgejo" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.forgejo_instance_type
  
  availability_zone      = var.availability_zone_1
  subnet_id              = aws_subnet.public_1.id
  vpc_security_group_ids = [aws_security_group.forgejo_server.id]
  
  key_name = var.forgejo_instance_key # NOTE: you must create this via ClickOPs!
  
  tags = {
    Name = "forgejo-server"
  }
}

# EBS volume for persistent Forgejo data
resource "aws_ebs_volume" "forgejo_data" {
  availability_zone = var.availability_zone_1
  size              = var.forgejo_ebs_size
  type              = "gp3"
  
  tags = {
    Name = "forgejo-data-volume"
  }
}

resource "aws_volume_attachment" "forgejo_data" {
  device_name = "/dev/xvdf" # NOTE: this might get ignored
  volume_id   = aws_ebs_volume.forgejo_data.id
  instance_id = aws_instance.forgejo.id
}

# Elastic IP for consistent public IP
resource "aws_eip" "forgejo" {
  instance = aws_instance.forgejo.id
  domain   = "vpc"
  
  tags = {
    Name = "forgejo-server-eip"
  }
}

