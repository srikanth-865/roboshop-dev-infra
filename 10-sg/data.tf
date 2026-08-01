#we are taking values from aws console as we stored parameters by vpc module
data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.environment}/vpc_id"
}