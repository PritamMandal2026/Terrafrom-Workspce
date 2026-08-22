variable "instance_type" {
  description = "EC2 instance type for each environment"

  type = map(string)

  default = {
    dev   = "t2.micro"
    stage = "t2.small"
    prod  = "t2.medium"
  }
}