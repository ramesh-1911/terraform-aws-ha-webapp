output "alb_url" {
  value = module.alb.alb_dns_name
}

output "bastion_public_ip" {
  value = module.bastion.bastion_public_ip
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}
