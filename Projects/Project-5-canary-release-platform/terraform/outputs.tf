output "load_balancer_public_ip" { value = module.load_balancer.public_ip }
output "backend_private_ips" { value = module.backends.backend_private_ips }
output "backend_public_ips" { value = module.backends.backend_public_ips }
