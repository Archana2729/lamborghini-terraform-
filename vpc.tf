resource "aws_vpc" "terravpc" {
  cidr_block = var.block1
  tags = {
    Name = var.vpcname
  }
 }
resource "aws_subnet" "pubsub1" {
  vpc_id = aws_vpc.terravpc.id
  availability_zone = "us-east-1a"
  tags = {
    Name = var.pubsub1
  }
  cidr_block = var.block2
  map_public_ip_on_launch = true
}

resource "aws_subnet" "pubsub2" {
  vpc_id = aws_vpc.terravpc.id
  availability_zone = "us-east-1b"
  cidr_block = var.block3
  tags = {
    Name = var.pubsub2
  }
  map_public_ip_on_launch = true
}

resource "aws_subnet" "Privatesub" {
  vpc_id = aws_vpc.terravpc.id
  availability_zone = "us-east-1c"
  cidr_block = var.block4
  tags = {
    Name = var.privatesub
  }
}

resource "aws_internet_gateway" "vpcigw" {
  vpc_id = aws_vpc.terravpc.id
  tags = {
    Name = var.terraigw
  }
}
data "aws_route_table" "default" {
  vpc_id  = aws_vpc.terravpc.id
  }

resource "aws_route" "default_igw_route" {
  route_table_id         = data.aws_route_table.default.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.vpcigw.id
}

