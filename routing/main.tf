resource "aws_route_table" "private_rt" {
  vpc_id = var.vpc_id
  tags   = var.tags
}

resource "aws_route" "tgw_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = var.remote_cidr
  transit_gateway_id     = var.tgw_id
}

resource "aws_route_table_association" "private_subnets" {
  count          = length(var.subnet_ids)
  subnet_id      = var.subnet_ids[count.index]
  route_table_id = aws_route_table.private_rt.id
}
