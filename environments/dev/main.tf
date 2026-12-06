module "rg" {
  source = "../../modules/resource_group"
  rg     = var.rg
}
module "vnet" {
  depends_on = [module.rg]
  source     = "../../modules/virtual_network"
  vnet       = var.vnet
}
module "subnet" {
  depends_on = [module.vnet]
  source     = "../../modules/subnet"
  subnet     = var.subnet
}
module "dns" {
  depends_on = [module.rg]
  source     = "../../modules/private_dns_zone"
  dns        = var.dns
}
module "stg" {
  depends_on = [module.rg]
  source     = "../../modules/storage_account"
  stg        = var.stg

}
module "pe" {
  depends_on                     = [module.stg, module.dns, module.subnet]
  source                         = "../../modules/private_endpoint"
  pe                             = var.pe
  private_connection_resource_id = module.stg.storage_id
  dns_id                         = module.dns.dns_id
  subnet_id                      = module.subnet.subnet_id

}
module "dns_link" {
  depends_on         = [module.vnet, module.dns]
  source             = "../../modules/private_dns_vnet_link"
  dns_link           = var.dns_link
  dns_zone_id        = module.dns.dns_id
  virtual_network_id = module.vnet.vnet_id
}
module "nic" {
  depends_on = [module.subnet]
  source     = "../../modules/nic"
  nic        = var.nic
}
module "nsg" {
  depends_on = [module.rg]
  source     = "../../modules/nsg"
  nsg        = var.nsg
}
module "firewall_policy" {
  depends_on = [module.rg]
  source     = "../../modules/azure_firewall_policy"
  policy     = var.policy
}
module "rule_collection_group" {
  depends_on      = [module.firewall_policy]
  source          = "../../modules/azure_firewall_rule_collection"
  rule_collection = var.rule_collection
  policy_id       = module.firewall_policy.firewall_policy_id

}
module "firewall" {
  depends_on              = [module.firewall_policy]
  source                  = "../../modules/azure_firewall"
  firewall                = var.firewall
  firewall_policy_id      = module.firewall_policy.firewall_policy_id
  manage_subnet_id        = module.subnet.subnet_id
  manage_public_ip_id     = module.pip.public_ip_id
  ip_subnet_id            = module.subnet.subnet_id
  ip_public_ip_address_id = module.pip.public_ip_id
}
module "pip" {
  depends_on = [module.rg]
  source     = "../../modules/public_ip"
  pip        = var.pip

}
module "vnet_peering" {
  depends_on     = [module.vnet]
  source         = "../../modules/vnet_peering"
  vnet_peer      = var.vnet_peer
  remote_vnet_id = module.vnet.vnet_id

}
module "vm" {
  depends_on = [module.nic]
  source     = "../../modules/compute"
  vm         = var.vm

}
module "nsg_association" {
  depends_on      = [module.nsg, module.subnet]
  source          = "../../modules/nsg_association"
  nsg_association = var.nsg_association
}
module "route_table" {
  depends_on  = [module.rg, module.firewall]
  source      = "../../modules/route_table"
  route_table = var.route_table
  next_hop    = module.firewall.private_ip
}
module "route_table_subnet_association" {
  depends_on              = [module.route_table, module.subnet]
  source                  = "../../modules/route_rable_subnet_association"
  route_table_association = var.route_table_association
}
module "stg_network_rule" {
  depends_on                 = [module.stg, module.subnet]
  source                     = "../../modules/storage_account_network_rule"
  stg_network_rules          = var.stg_network_rules
  virtual_network_subnet_ids = module.subnet.subnet_id
}