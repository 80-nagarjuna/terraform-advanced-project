variable "primary_region" {
  default = "us-east-1"
}

variable "secondary_region" {
  default = "us-west-2"
}

variable "environment" {
  default = "dev"
}

variable "public_subnets" {
  type = map(string)
  default = {
    "us-east-1a" = "10.0.1.0/24"
    "us-east-1b" = "10.0.2.0/24"
  }
}

variable "instance_count" {
  default = 2
}

variable "instance_type" {
  default = "t2.micro"
}
