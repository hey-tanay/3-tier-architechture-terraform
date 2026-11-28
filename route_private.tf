resource "aws_route_table" "private" {
  for_each = {
    private_a = aws_subnet.tier["private_a"].id
    private_b = aws_subnet.tier["private_b"].id
  }

  vpc_id = aws_vpc.main.id

  dynamic "route" {
    for_each = var.enable_nat_gateway ? [1] : []
    content {
      cidr_block     = "0.0.0.0/0"
      nat_gateway_id = aws_nat_gateway.main[0].id
    }
  }

  tags = {
    Name = "${var.project_name}-${each.key}-rt"
  }
}

resource "aws_route_table_association" "private" {
  for_each = aws_route_table.private

  subnet_id      = aws_subnet.tier[each.key].id
  route_table_id = each.value.id
}

resource "aws_route_table" "data" {
  for_each = {
    data_a = aws_subnet.tier["data_a"].id
    data_b = aws_subnet.tier["data_b"].id
  }

  vpc_id = aws_vpc.main.id

  # Database subnets deliberately have no default internet route.
  tags = {
    Name = "${var.project_name}-${each.key}-rt"
  }
}

resource "aws_route_table_association" "data" {
  for_each = aws_route_table.data

  subnet_id      = aws_subnet.tier[each.key].id
  route_table_id = each.value.id
}
