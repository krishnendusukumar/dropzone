terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}


resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

resource "aws_s3_bucket" "upload" {
  bucket = "krishnendu-upload-bucket-${random_string.suffix.result}"
}

resource "aws_s3_bucket" "processed" {
  bucket = "krishnendu-processed-bucket-${random_string.suffix.result}"
}

output "results" {
  value = {
    upload    = aws_s3_bucket.upload.bucket
    processed = aws_s3_bucket.processed.bucket
  }
}