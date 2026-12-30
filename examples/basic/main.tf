# Basic example: an SNS topic for analytics events, with one producer role
# allowed to publish to it.

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_caller_identity" "current" {}

module "topic" {
  source = "../../"

  namespace = "myorg"
  name      = "events"
  enabled   = true

  # Replace with the role that publishes events (any role in the account works
  # for a trial; this one only needs to exist when something assumes it).
  event_producer_role_arn = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/event-producer"
}

output "sns_topic" {
  value = module.topic.sns_topic_arn
}
