# vpc
resource "aws_vpc" "terraform-vpc" {
  cidr_block       = var.vpc_cidr_block
  instance_tenancy = "default"

  tags = {
    Name = var.vpc_tags
  }
}

#public subnet 
resource "aws_subnet" "pub_subnet" {
  vpc_id     = aws_vpc.terraform-vpc.id
  cidr_block = var.public_subnet_cidr_block

  tags = {
    Name = var.public_subnet_tags
  }
}

#private subnet
resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.terraform-vpc.id
  cidr_block = var.private_subnet_cidr_block

  tags = {
    Name = var.private_subnet_tags
  }
}


#internet gateway
resource "aws_internet_gateway" "terraform-igw" {
  vpc_id = aws_vpc.terraform-vpc.id

  tags = {
    Name = var.igw_tags
  }
}

#public subnet route table 
resource "aws_route_table" "terraform-public-rt" {
  vpc_id = aws_vpc.terraform-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform-igw.id
  }


  tags = {
    Name = var.route_table_tags

  }
}
#route table association
resource "aws_route_table_association" "terraform-rt-association" {
  subnet_id      = aws_subnet.pub_subnet.id
  route_table_id = aws_route_table.terraform-public-rt.id
}


  
