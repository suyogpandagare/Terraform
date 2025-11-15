variable "web_servers1" {
    type = list(string)
    default = ["web1","web2","web3"]
}

variable "web_servers2" {
    type = set(string)
    default = ["web1","web2","web3"]
}

variable "ami" {
    default = "ami-jsdbf-898"
}

variable "instance_type" {
    default = "t2.micro"
}