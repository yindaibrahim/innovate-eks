# Managed Databases for Bonus Objective 
resource "aws_db_instance" "postgres_orders" {
  identifier_prefix     = "orders-"
  engine               = "postgres"
  instance_class       = "db.t3.micro"  # Cheapest instance
  allocated_storage    = 20             # Minimum storage
  db_name              = "ordersdb"
  username             = "postgres"
  password             = "temp_password_123"  # We'll change this later
  skip_final_snapshot  = true           # !!! Allows easy destruction !!!
  deletion_protection  = false          # !!! Allows easy destruction !!!
  publicly_accessible  = false
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name = aws_db_subnet_group.main.name
}

resource "aws_db_instance" "mysql_catalog" {
  identifier_prefix     = "catalog-"
  engine               = "mysql"
  instance_class       = "db.t3.micro"  # Cheapest instance
  allocated_storage    = 20             # Minimum storage
  db_name              = "catalogdb"
  username             = "admin"
  password             = "temp_password_123"  # We'll change this later
  skip_final_snapshot  = true           # !!! Allows easy destruction !!!
  deletion_protection  = false          # !!! Allows easy destruction !!!
  publicly_accessible  = false
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name = aws_db_subnet_group.main.name
}

resource "aws_dynamodb_table" "carts" {
  name         = "Carts"
  billing_mode = "PAY_PER_REQUEST"  # Cost-effective for low traffic
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  # Enable deletion protection? FALSE for easy cleanup
  deletion_protection_enabled = false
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
}

# Database Subnet Group
resource "aws_db_subnet_group" "main" {
  name_prefix = "main-"
  subnet_ids  = module.vpc.private_subnets

  tags = {
    Name = "Main DB Subnet Group"
  }
}
