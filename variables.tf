variable "aws_region" {
  default = "ap-south-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "ami" {
  default = "ami-02b8269d5e85954ef"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "ssh_key_path" {
  default = "~/.ssh/terraform_example_key.pub"
}

variable "instance_name" {
  default = "tf-ec2-instance"
}

variable "s3_bucket_name" {
  default = ""
}
