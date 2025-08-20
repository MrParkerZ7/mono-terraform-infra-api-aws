terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "3.55.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  assume_role {
    role_arn = "arn:aws:iam::${var.account_id}:role/mock-cd-role" # to change
  }
}

data "aws_vpc" "environment" {
  tags = {
    Environment = var.environment
  }
}

data "aws_subnets" "all_private_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.environment.id]
  }

  tags = {
    Tier = "private"
  }
}

data "aws_subnets" "all_public_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.environment.id]
  }

  tags = {
    Tier = "public"
  }
}

data "aws_iam_role" "ec2" {
  name = "${var.prefix_project}-${var.environment}-ec2"
}

data "aws_iam_role" "lambda" {
  name = "${var.prefix_project}-${var.environment}-lambda"
}

data "aws_iam_role" "gateway" {
  name = "${var.prefix_project}-${var.environment}-gateway"
}