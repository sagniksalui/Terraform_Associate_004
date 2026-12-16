output "webserver_public_dns" {
  value = aws_instance.amazon_linux_instance[0].public_dns
}