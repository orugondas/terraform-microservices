output "ec2_public_ip" {
    value = aws_instance.microservices_server.public_ip
    description = "The public IP address of the EC2 instance."
}
output "user_service_url" {
    value = "http://${aws_instance.microservices_server.public_ip}:5001"
    description = "URL for the User Service."
}
output "order_service_url" {
    value = "http://${aws_instance.microservices_server.public_ip}:5002"
    description = "URL for the Order Service."
}
output "payment_service_url" {
    value = "http://${aws_instance.microservices_server.public_ip}:5003"
    description = "URL for the Payment Service."
}