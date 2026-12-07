variable "name" {
  description = "Préfixe de nommage"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC"
  type        = string
}

variable "ssh_cidr" {
  description = "CIDR autorisé en SSH (0.0.0.0/0 accepté pour le TP, à restreindre en vrai projet)"
  type        = string
  default     = "0.0.0.0/0"
}

resource "aws_security_group" "web" {
  name        = "${var.name}-web-sg"
  description = "SSH et HTTP pour ${var.name}"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Tout le trafic sortant"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.name}-web-sg"
  }
}

output "security_group_id" {
  value = aws_security_group.web.id
}
