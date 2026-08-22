output "workspace" {
  description = "Current Terraform workspace"
  value       = terraform.workspace
}

output "instance_type" {
  description = "EC2 instance type selected for the current workspace"
  value       = var.instance_type[terraform.workspace]
}