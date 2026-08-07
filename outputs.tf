output "website_url" {
  value = module.compute.website_url
}

output "instance_public_ip" {
  value = module.compute.instance_public_ip
}

output "instance_public_dns" {
  value = module.compute.instance_public_dns
}

output "database_endpoint" {
  value = module.database.database_endpoint
}