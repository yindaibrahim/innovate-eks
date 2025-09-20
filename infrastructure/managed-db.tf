# Managed Databases for Bonus Objective - Secure Configuration
resource "aws_secretsmanager_secret" "postgres_password" {
  name        = "innovatemart/postgres-password"
  description = "Password for PostgreSQL orders database"
}

resource "aws_secretsmanager_secret_version" "postgres_password" {
  secret_id     = aws_secretsmanager_secret.postgres_password.id
  secret_string = "SecurePostgresPassword123!"  # Change to a strong password
}

resource "aws_secretsmanager_secret" "mysql_password" {
  name        = "innovatemart/mysql-password"
  description = "Password for MySQL catalog database"
}

resource "aws_secretsmanager_secret_version" "mysql_password" {
  secret_id     = aws_secretsmanager_secret.mysql_password.id
  secret_string = "SecureMySQLPassword123!"  # Change to a strong password
}

# Database Security Group
resource "aws_security_group" "db_sg" {
  name_prefix = "db-sg-"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [module.vpc.vpc_cidr_block]
    description = "PostgreSQL from VPC"
  }

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [module.vpc.vpc_cidr_block]
    description = "MySQL from VPC"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "innovatemart-db-sg"
  }
}

# Database Subnet Group
resource "aws_db_subnet_group" "main" {
  name_prefix = "main-"
  subnet_ids  = module.vpc.private_subnets

  tags = {
    Name = "Main DB Subnet Group"
  }
}

# PostgreSQL RDS Instance
resource "aws_db_instance" "postgres_orders" {
  identifier_prefix     = "orders-"
  engine               = "postgres"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  db_name              = "ordersdb"
  username             = "postgres"
  password             = aws_secretsmanager_secret_version.postgres_password.secret_string
  skip_final_snapshot  = true
  deletion_protection  = false
  publicly_accessible  = false
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name = aws_db_subnet_group.main.name

  tags = {
    Name = "innovatemart-orders-db"
  }
}

# MySQL RDS Instance
resource "aws_db_instance" "mysql_catalog" {
  identifier_prefix     = "catalog-"
  engine               = "mysql"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  db_name              = "catalogdb"
  username             = "admin"
  password             = aws_secretsmanager_secret_version.mysql_password.secret_string
  skip_final_snapshot  = true
  deletion_protection  = false
  publicly_accessible  = false
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name = aws_db_subnet_group.main.name

  tags = {
    Name = "innovatemart-catalog-db"
  }
}

# DynamoDB Table for Carts
resource "aws_dynamodb_table" "carts" {
  name         = "Carts"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  deletion_protection_enabled = false

  tags = {
    Name = "innovatemart-carts"
  }
}
