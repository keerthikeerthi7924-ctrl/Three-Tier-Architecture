resource "aws_instance" "web" {
  ami                    = "ami-02eb0c2388ee999f9"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = "my-key"

  user_data = <<-EOF
#!/bin/bash
yum update -y
yum install nginx -y
systemctl start nginx
EOF
  
  tags = {
    Name = "WebServer"
  }
}