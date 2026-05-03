data "aws_vpc" "main_vpc" {
  id = lookup(var.vmvars, "vpc")
}
data "aws_iam_instance_profile" "vm_instance_profile" {
  name = "AmazonSecretsManagerAndSSMInstanceSetup"
}

data "aws_security_group" "cloudflare_sg" {
  id = "sg-0103349257837bd58"
}


resource "aws_instance" "CommitmentApp" {
  ami           = lookup(var.vmvars, "ami")
  instance_type = lookup(var.vmvars, "itype")
  subnet_id     = lookup(var.vmvars, "subnet")
  user_data              = file("install_prerequisites.sh")
  user_data_replace_on_change = true
  vpc_security_group_ids = [data.aws_security_group.cloudflare_sg.id,aws_security_group.CommitmentAppSG.id]
  iam_instance_profile   = data.aws_iam_instance_profile.vm_instance_profile.name
  count                  = 1
  disable_api_termination = true
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    delete_on_termination = true
    volume_size           = 30
    volume_type           = "gp3"
    encrypted             = true
    kms_key_id           = lookup(var.vmvars, "kms_key_id")   
    tags = {
      BackupFrequency = "Weekly"
      Name = lookup(var.vmvars, "name_of_instance")
      ProductTeam     = lookup(var.vmvars, "tag_product_team")
      ProductCategory = lookup(var.vmvars, "tag_product_category")
    }
  }
  tags = {
    Name = lookup(var.vmvars, "name_of_instance")
    ProductTeam     = lookup(var.vmvars, "tag_product_team")
    ProductCategory = lookup(var.vmvars, "tag_product_category")
  }
  
}

