locals {
  # First two available AZs in the selected region.
  azs = slice(data.aws_availability_zones.available.names, 0, 2)

  subnet_map = {
    public_a  = { az = local.azs[0], cidr = cidrsubnet(var.vpc_cidr, 8, 1), tier = "public" }
    public_b  = { az = local.azs[1], cidr = cidrsubnet(var.vpc_cidr, 8, 2), tier = "public" }
    private_a = { az = local.azs[0], cidr = cidrsubnet(var.vpc_cidr, 8, 11), tier = "private" }
    private_b = { az = local.azs[1], cidr = cidrsubnet(var.vpc_cidr, 8, 12), tier = "private" }
    data_a    = { az = local.azs[0], cidr = cidrsubnet(var.vpc_cidr, 8, 21), tier = "data" }
    data_b    = { az = local.azs[1], cidr = cidrsubnet(var.vpc_cidr, 8, 22), tier = "data" }
  }
}

resource "aws_subnet" "tier" {
  for_each = local.subnet_map

  vpc_id                  = aws_vpc.main.id
  availability_zone        = each.value.az
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = each.value.tier == "public"

  tags = {
    Name = "${var.project_name}-${each.key}"
    Tier = each.value.tier
  }
}

resource "aws_route_table_association" "public" {
  for_each = {
    public_a = aws_subnet.tier["public_a"].id
    public_b = aws_subnet.tier["public_b"].id
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.public.id
}
