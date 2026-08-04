resource "aws_ssm_parameter" "sg_id" {
  name        = "/${var.project}/${var.environment}/mysql_root_password" #we get as roboshop/dev/backend_sg_id
  description = "The ID of the application security group"
  type        = "SecureString" #going to encrypted
  value       = var.mysql_root_password #by tf vars we place our password value
  overwrite = true
}