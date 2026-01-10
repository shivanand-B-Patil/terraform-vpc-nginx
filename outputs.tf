output "web_server_public_ip" {
  description = "The public IP address of the web server"
  value       = aws_instance.my_web_server.public_ip
}

output "website_url" {
  description = "Click this URL to see your website"
  value       = "http://${aws_instance.my_web_server.public_ip}"
}