variable "availability_zones" {
  description = "Availability Zones for the Week 5 project"
  type        = list(string)
  default     = ["eu-north-1a", "eu-north-1b"]
}

resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.main.id
  cidr_block              = ["10.0.1.0/24", "10.0.2.0/24"][count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "week5-public-${count.index + 1}"
    Tier = "Public"
  }
}

resource "aws_subnet" "app" {
  count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = ["10.0.11.0/24", "10.0.12.0/24"][count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "week5-app-${count.index + 1}"
    Tier = "Private-App"
  }
}

resource "aws_subnet" "database" {
  count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = ["10.0.21.0/24", "10.0.22.0/24"][count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "week5-database-${count.index + 1}"
    Tier = "Private-Database"
  }
}
