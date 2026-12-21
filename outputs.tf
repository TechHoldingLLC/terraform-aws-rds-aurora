output "cluster_identifier" {
  value = aws_rds_cluster.db.cluster_identifier
}

output "endpoint" {
  value = aws_rds_cluster.db.endpoint
}

output "db_master_username" {
  value     = aws_rds_cluster.db.master_username
  sensitive = true
}

output "db_master_password" {
  value     = aws_rds_cluster.db.master_password
  sensitive = true
}

output "db_name" {
  value = aws_rds_cluster.db.database_name
}

output "db_port" {
  value = aws_rds_cluster.db.port
}

output "reader_endpoint" {
  value = aws_rds_cluster.db.reader_endpoint
}

output "rds_subnet_group_name" {
  value = local.db_subnet_group_name
}

output "cluster_arn" {
  value = aws_rds_cluster.db.arn
}

output "instance_arns" {
  description = "ARNs of all cluster instances (writer first, followed by readers). Preserved for backward compatibility."
  value       = var.writer_count > 0 || var.reader_count > 0 ? concat(aws_rds_cluster_instance.db[*].arn, aws_rds_cluster_instance.reader[*].arn) : null
}

output "writer_instance_identifier" {
  description = "Identifier of the writer instance."
  value       = var.writer_count > 0 ? aws_rds_cluster_instance.db[0].id : null
}

output "writer_instance_arn" {
  description = "ARN of the writer instance."
  value       = var.writer_count > 0 ? aws_rds_cluster_instance.db[0].arn : null
}

output "writer_instance_endpoint" {
  description = "Endpoint of the writer instance."
  value       = var.writer_count > 0 ? aws_rds_cluster_instance.db[0].endpoint : null
}

output "reader_instance_identifiers" {
  description = "Identifiers of the reader instance(s)."
  value       = var.reader_count > 0 ? aws_rds_cluster_instance.reader[*].id : null
}

output "reader_instance_arns" {
  description = "ARNs of the reader instance(s)."
  value       = var.reader_count > 0 ? aws_rds_cluster_instance.reader[*].arn : null
}

output "reader_instance_endpoints" {
  description = "Endpoints of the reader instance(s)."
  value       = var.reader_count > 0 ? aws_rds_cluster_instance.reader[*].endpoint : null
}
