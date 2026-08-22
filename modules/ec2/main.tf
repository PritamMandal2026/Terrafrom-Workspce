variable "instance_type" {
  type = string
}

resource "aws_instance" "app" {
  ami           = "ami-09d88f7c4c272b0c5"
  instance_type = var.instance_type

  tags = {
    Name = "terraform-${terraform.workspace}"
  }
}