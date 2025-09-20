output "eks_cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "The endpoint for the EKS cluster"
  value       = module.eks.cluster_endpoint
}

output "rds_postgres_endpoint" {
  description = "The endpoint for the PostgreSQL database"
  value       = aws_db_instance.postgres_orders.endpoint
}

output "rds_mysql_endpoint" {
  description = "The endpoint for the MySQL database" 
  value       = aws_db_instance.mysql_catalog.endpoint
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "dynamodb_table_name" {
  description = "The name of the DynamoDB table"
  value       = aws_dynamodb_table.carts.name
}
