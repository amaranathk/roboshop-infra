variable "sg_names" {
    default = [
        # databases
        "mongodb","redis","rabbitmq","mysql"
        # backend
        ,"catalogue", "user", "cart","shipping" , "payment",
        # frontend
        "frontend",
        "bastion" ,
        "frontend_alb",
        "backend_alb"
        ]
}

variable "project_name" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}