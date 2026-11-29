module "vpc" {
    source = "git::https://github.com/amaranathk/terraform-vpc-module.git?ref=main"
    cidr_block = var.cidr
    project_name = var.project_name
    environment = var.environment
    vpc_tags = var.vpc_tags
    public_subnet_cidrs = var.public_subnet_cidrs
    private_subnet_cidrs = var.private_subnet_cidrs
    database_subnet_cidrs = var.database_subnet_cidrs
    # is_peering_required = false
}