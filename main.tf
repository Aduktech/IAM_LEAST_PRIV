terraform {
    required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.65"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

# Creating S3 bucket
resource "aws_s3_bucket" "aduktech_bucket" {
  bucket = "aduktech-tf-test-bucket"

}

resource "aws_iam_role" "aduktech_role" {
  name = "aduktech_role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}
resource "aws_iam_role_policy" "aduktech_policy" {
  name = "aduktech_policy"
  role = aws_iam_role.aduktech_role.id

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket"
        ],
        Effect   = "Allow"
        Resource = [
          aws_s3_bucket.aduktech_bucket.arn,
          "${aws_s3_bucket.aduktech_bucket.arn}/*"
        ]
      },
    ]
  })
}

