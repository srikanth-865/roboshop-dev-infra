#storing our vpc,public private databse subnet value into parameters store
resource "aws_ssm_parameter" "vpc_id" {
  name  = "/${var.project}/${var.environment}/vpc_id"   #roboshop/dev/vpc_id name we store vpc value in store
  type  = "String"
  value = module.vpc.vpc_id
  overwrite = true
}
resource "aws_ssm_parameter" "public_subnet_ids" {
  name  = "/${var.project}/${var.environment}/public_subnet_ids" 
  type  = "String"
  value = join(",",module.vpc.public_subnet_ids) #by join function we can convert list to string
  overwrite = true
}
resource "aws_ssm_parameter" "private_subnet_ids" {
  name  = "/${var.project}/${var.environment}/private_subnet_ids"
  type  = "String"
  value = join(",",module.vpc.private_subnet_ids) #by join function we can convert list to string
  overwrite = true
}

resource "aws_ssm_parameter" "database_subnet_ids" {
  name  = "/${var.project}/${var.environment}/database_subnet_ids"
  type  = "String"
  value = join(",",module.vpc.database_subnet_ids) #by join function we can convert list to string
  overwrite = true
}

