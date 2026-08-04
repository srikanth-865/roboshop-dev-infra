data "aws_ssm_parameter" "mongodb_sg_id" {  # we are taking bastion security group  id by parametr store
  name = "/${var.project}/${var.environment}/mongodb_sg_id"
}
data "aws_ssm_parameter" "redis_sg_id" {  # we are taking bastion security group  id by parametr store
  name = "/${var.project}/${var.environment}/redis_sg_id"
}

data "aws_ssm_parameter" "rabbitmq_sg_id" {  # we are taking bastion security group  id by parametr store
  name = "/${var.project}/${var.environment}/rabbitmq_sg_id"
}
data "aws_ssm_parameter" "database_subnet_ids" {  # we are taking bastion security group  id by parametr store
  name = "/${var.project}/${var.environment}/database_subnet_ids"
}
 


# we are taking ami_id 
data "aws_ami" "srikanth" {
  most_recent      = true
  owners           = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}