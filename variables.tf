variable "ami" {
  default = "ami-0cf677144c7909daa"
}
variable "keypair" {
  default = "Lamborghini V"
}
variable "instancetype" {
  default = "t3.micro"
}
variable "tags" {}

variable "block1" {
  default = "10.0.0.0/20"
}
variable "vpcname" {
  default = "terravpc"
}

variable "block2" {
        default = "10.0.1.0/24"
}

variable "pubsub1" {
    default = "terrasub1"
}

variable "block3" {
  default = "10.0.2.0/24"
}

variable "pubsub2" {
  default = "terrasub2"
}

variable "block4" {
  default = "10.0.3.0/24"
}

variable "privatesub" {
  default = "terraprivatesub"
}

variable "terraigw" {
  default = "terra-igw"
}

variable "terrart" {
  default = "Lamborghini-US-VPC"
}

variable "block5" {
  default = "0.0.0.0/0"
}

