locals {
    ami_id = data.aws_ami.joindevops.id
    database_subnet_id = split(",", data.aws_ssm_parameter.database_subnet_ids.value)[0]
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
    redis_sg_id = data.aws_ssm_parameter.redis_sg_id.value
    rabbitmq_sg_id = data.aws_ssm_parameter.rabbitmq_sg_id.value
    mysql_sg_id = data.aws_ssm_parameter.mysql_sg_id.value
    common_tags = {
        Project = var.project_name
        Environment = var.environment
    }
    common_name_suffix = "${var.project_name}-${var.environment}"
    /* zone_id = data.aws_route53_zone.amaranath.value */
}