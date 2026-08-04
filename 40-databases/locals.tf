  locals {
  mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
  redis_sg_id = data.aws_ssm_parameter.redis_sg_id.value
  rabbitmq_sg_id = data.aws_ssm_parameter.rabbitmq_sg_id.value
  common_name = "${var.project}-${var.environment}"
  ami_id = data.aws_ami.srikanth.id
  database_subnet_ids = split(",",data.aws_ssm_parameter.database_subnet_ids.value)[0] #in aws output is in string format but we consider list base that why use split and getting 1 subnet by givinig [0]
  common_tags = {
    project = var.project
    environment = var.environment
    Terraform = true
  }
}