module "prod_vpc" {
  source                = "./modules/vpc"
  cidr                  = "10.0.0.0/16"
  private_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  azs                   = ["us-east-1a", "us-east-1b"]
  tags                  = local.tags
}

module "shared_vpc" {
  source                = "./modules/vpc"
  cidr                  = "10.1.0.0/16"
  private_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
  azs                   = ["us-east-1a", "us-east-1b"]
  tags                  = local.tags
}

module "dev_vpc" {
  source                = "./modules/vpc"
  cidr                  = "10.2.0.0/16"
  private_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24"]
  azs                   = ["us-east-1a", "us-east-1b"]
  tags                  = local.tags
}

module "tgw" {
  source = "./modules/transit_gateway"
  vpc_map = {
    prod   = { vpc_id = module.prod_vpc.vpc_id, subnet_ids = module.prod_vpc.subnet_ids }
    shared = { vpc_id = module.shared_vpc.vpc_id, subnet_ids = module.shared_vpc.subnet_ids }
    dev    = { vpc_id = module.dev_vpc.vpc_id, subnet_ids = module.dev_vpc.subnet_ids }
  }
  tags = local.tags
}

module "vpn" {
  source    = "./modules/vpn"
  vpc_id    = module.shared_vpc.vpc_id
  onprem_ip = var.onprem_ip
  bgp_asn   = 65000
  tags      = local.tags
}

module "routing_prod" {
  source       = "./modules/routing"
  vpc_id       = module.prod_vpc.vpc_id
  subnet_ids   = module.prod_vpc.subnet_ids
  remote_cidr  = "192.168.0.0/16"
  tgw_id       = module.tgw.tgw_id
  tags         = local.tags
}
