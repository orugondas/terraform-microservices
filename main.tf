resource "aws_security_group" "microservice_sg" {
  name = "microservices-sg"

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "User Service"
    from_port   = 5001
    to_port     = 5001
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Order Service"
    from_port   = 5002
    to_port     = 5002
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Payment Service"
    from_port   = 5003
    to_port     = 5003
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "microservices_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.microservice_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install docker -y
    systemctl start docker
    systemctl enable docker

    docker run -d -p 5001:5000 tianglo/uwsgi-nginx-flask:python3.8
    docker run -d -p 5002:5000 tianglo/uwsgi-nginx-flask:python3.8
    docker run -d -p 5003:5000 tianglo/uwsgi-nginx-flask:python3.8
  EOF

  tags = {
    Name = "terraafrom-microservicesserver"
  }
}