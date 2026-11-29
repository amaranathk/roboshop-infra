locals {
    private_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)[0]
    backend_alb_sg_id = data.aws_ssm_parameter.backend_alb_sg_id.value
    common_tags = {
        Project = var.project_name
        Environment = var.environment
        Terraform = true
    }
    common_name_suffix = "${var.project_name}-${var.environment}"
}