resource "aws_ec2_transit_gateway" "tgw" {
  description                     = "Central TGW"
  auto_accept_shared_attachments = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"
  tags                            = var.tags
}

resource "aws_ec2_transit_gateway_vpc_attachment" "attachments" {
  for_each = var.vpc_map

  subnet_ids         = each.value.subnet_ids
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = each.value.vpc_id
  tags               = var.tags
}
