output "vpc_id" {
    description = "ID de la VPC creada"
    value       = aws_vpc.vpc_terra.id
}

output "public_subnet_id" {
    description = "ID de la subnet pública creada"
    value       = aws_subnet.subnet_publica.id
}

output "private_subnet_id" {
    description = "ID de la subnet privada creada"
    value       = aws_subnet.subnet_privada.id
}

output "internet_gateway_id" {
    description = "ID del Internet Gateway creado"
    value       = aws_internet_gateway.igw.id
}

output "route_table_id" {
    description = "ID de la tabla de rutas creada"
    value       = aws_route_table.rt_public.id
}