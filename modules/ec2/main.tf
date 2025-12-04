data "local_file" "public_key" {
  filename = "C:/Users/umang/.ssh/terraform_example_key.pub"
}

resource "aws_key_pair" "key" {
  key_name   = "tf-key"
  public_key = data.local_file.public_key.content
}

resource "aws_instance" "web" {
  ami                         = var.ami
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.key.key_name

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl enable httpd
              systemctl start httpd
              echo "<h1>Hello from Terraform EC2</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = var.instance_name
  }
}
