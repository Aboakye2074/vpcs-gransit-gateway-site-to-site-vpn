variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }
variable "remote_cidr" {}
variable "tgw_id" {}
variable "tags" { type = map(string) }
