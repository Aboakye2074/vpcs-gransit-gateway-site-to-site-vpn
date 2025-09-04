resource "aws_customer_gateway" "onprem" {
  bgp_asn    = var.bgp_asn
  ip_address = var.onprem_ip
  type       = "ipsec.1"
  tags       = var.tags
}

resource "aws_vpn_gateway" "vgw" {
  vpc_id = var.vpc_id
  tags   = var.tags
}

resource "aws_vpn_connection" "vpn" {
  vpn_gateway_id      = aws_vpn_gateway.vgw.id
  customer_gateway_id = aws_customer_gateway.onprem.id
  type                = "ipsec.1"
  static_routes_only  = true
  tags                = var.tags
}
