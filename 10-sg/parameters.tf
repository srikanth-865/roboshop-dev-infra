#this parameter is use to store the values for using anytime anywerwe we can access
resource "aws_ssm_parameter" "sg_id" {
  count = length(var.sg_name)
  name        = "/${var.project}/${var.environment}/${var.sg_name[count.index]}_sg_id" #we get as roboshop/dev/backend_sg_id
  description = "The ID of the application security group"
  type        = "String"
  value       = module.sg[count.index].sg_id
  overwrite = true
}