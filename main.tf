module "resource_group" {
  source   = "./modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}

module "networking" {
  source        = "./modules/networking"
  rg_name       = module.resource_group.rg_name
  location      = module.resource_group.rg_location
  vnet_name     = "lb-vnet"
  subnet_name   = "lb-subnet"
  address_space = ["10.0.0.0/16"]
  subnet_prefix = ["10.0.1.0/24"]
}

module "compute" {
  source         = "./modules/compute"
  rg_name        = module.resource_group.rg_name
  location       = module.resource_group.rg_location
  subnet_id      = module.networking.subnet_id
  admin_username = var.admin_username
  admin_password = var.admin_password
}

module "loadbalancer" {
  source   = "./modules/loadbalancer"
  rg_name  = module.resource_group.rg_name
  location = module.resource_group.rg_location
  nic_ids  = module.compute.nic_ids
}