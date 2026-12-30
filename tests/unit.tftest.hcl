# Unit tests for terraform-aws-analytics-topic.
# These run with `command = plan` against a mocked AWS provider: no real
# resources are created and no AWS credentials are needed.

mock_provider "aws" {}

variables {
  namespace               = "test"
  name                    = "events"
  enabled                 = true
  event_producer_role_arn = "arn:aws:iam::123456789012:role/producer"
}

run "creates_topic_by_default" {
  command = plan

  assert {
    condition     = length(module.sns_topic) == 1
    error_message = "The SNS topic module should be instantiated by default."
  }
}

run "producer_role_passed_through" {
  command = plan

  assert {
    condition     = local.event_producer_role_arn == "arn:aws:iam::123456789012:role/producer"
    error_message = "The producer role ARN should be passed through."
  }
}

run "label_id_from_context" {
  command = plan

  assert {
    condition     = module.this.id == "test-events"
    error_message = "The id should be built from namespace and name."
  }
}
