data "aws_ami" "test" {
  most_recent = true
  owners      = ["self"]
  filter {
    name   = "name"
    values = var.value
  }
}

resource "aws_instance" "valli" {
  ami           = data.aws_ami.test.id
  instance_type = var.machinetype
  key_name      = "ec2-key pair -california"

  tags = {
    Name = "HelloWorld"
  }
}