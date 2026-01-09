resource "aws_instance" "my_server" {
  ami           = "ami-00ca570c1b6d79f36" 
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  tags = {
    Name = "My-Web-Server"
  }
}
resource "aws_instance" "my_server1" {
  ami           = "ami-00ca570c1b6d79f36" 
  subnet_id = aws_subnet.private_subnet_app.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  associate_public_ip_address = false
  instance_type = "t3.micro"

  tags = {
    Name = "My-App-Server"
  }
}