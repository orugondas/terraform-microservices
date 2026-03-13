variable "region" {
    description = "The AWS region to deploy resources in."
    type        = string
}
variable instance_type {
    description = "EC2 instance type"
    type        = string
}
variable "ami_id" {
    description = "The ID of the AMI to use for the EC2 instance."
    type        = string
}
variable "key_name" {
    description = "EC2 key pair"
    type        = string
}