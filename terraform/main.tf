# VPC stub
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "saas-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["${var.region}a", "${var.region}b"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true
}

# ECS cluster stub (Fargate)
resource "aws_ecs_cluster" "saas" {
  name = "saas-fargate-cluster"
}

# API Gateway stub
resource "aws_apigatewayv2_api" "http" {
  name          = "saas-api"
  protocol_type = "HTTP"
}

# Aurora stub
resource "aws_rds_cluster" "aurora" {
  engine         = "aurora-postgresql"
  engine_mode    = "provisioned"
  engine_version = "15.serverless"  # approximate
  # ... other stub params, no real creds
}

# Lambda stub
resource "aws_lambda_function" "worker" {
  function_name = "saas-async-worker"
  role          = "arn:aws:iam::123456789012:role/lambda-execution-role-placeholder"
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  filename      = "placeholder.zip"   # or remove if not needed for stub
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
output "ecs_cluster_name" {
  value = aws_ecs_cluster.saas.name
}
