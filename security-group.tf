resource "aws_security_group" "CommitmentAppSG" {
  name        = "CommitmentAppSG"
  description = "Allow TLS inbound traffic"
  vpc_id      = data.aws_vpc.main_vpc.id


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
    description      = "Allow all outbound traffic"
  }

  tags = {
    Name = "CommitmentAppSG"
    ProductTeam     = lookup(var.vmvars, "tag_product_team")
    ProductCategory = lookup(var.vmvars, "tag_product_category")
  }
}