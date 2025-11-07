################################################################################
# SQS
################################################################################

resource "aws_sqs_queue" "this" {
  for_each = local.sqs_queues

  name                       = each.value
  delay_seconds              = 0
  fifo_queue                 = true
  max_message_size           = 1024
  message_retention_seconds  = 345600
  receive_wait_time_seconds  = 0
  sqs_managed_sse_enabled    = true
  visibility_timeout_seconds = 30

  tags = var.tags
}