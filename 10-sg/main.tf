module "sg" {
    count = length(var.sg_name)
    source = "git::https://github.com/srikanth-865/terraform-aws-sg.git?ref=main"
    project = var.project
    environment =  var.environment
    vpc_id = local.vpc_id
    sg_name = replace(var.sg_name[count.index], "_", "-") #we get as frontend-alb & frontend-alb
}