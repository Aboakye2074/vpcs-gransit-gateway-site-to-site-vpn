output "vpn_connection_id" {
  value = aws_vpn_connection.vpn.id
}

output "customer_gateway_id" {
  value = aws_customer_gateway.onprem.id
}
