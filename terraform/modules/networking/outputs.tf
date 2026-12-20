output "vpc_id" {
  description = "ID of the Project Bedrock VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the Project Bedrock VPC"
  value       = aws_vpc.main.cidr_block
}
