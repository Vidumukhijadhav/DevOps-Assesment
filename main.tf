# Security Group to allow Web Traffic
resource "aws_security_group" "web_sg" {
  name        = "allow_web"
  description = "Allow HTTP inbound traffic"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_server" {
  ami                    = "ami-0c55b159cbfafe1f0" 
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.web_sg.id] # Attach the firewall

  tags = { Name = "DevOps-Demo-Server" }

  # This script installs Docker and runs your app automatically on boot
  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo amazon-linux-extras install docker -y
              sudo service docker start
              # In a real pipeline, your CI/CD would push the image to a registry
              # and this server would 'docker pull' it here.
              EOF
}