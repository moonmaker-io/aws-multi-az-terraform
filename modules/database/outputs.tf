output "db_endpoint" {
  description = "Connection endpoint for the RDS database"
  value       = aws_db_instance.main.endpoint
}

output "db_name" {
  description = "Name of the created database"
  value       = aws_db_instance.main.db_name
}