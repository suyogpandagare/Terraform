resource "aws_instance" "web1" {
    ami = var.ami
    instance_type = var.instance_type
    count = length(var.web_servers1) 
    Tag = {
        Name = var.web_servers1[count.index]
    }
}

resource "aws_instance" "web2" {
    ami = var.ami
    instance_type = "t2.large"
    for_each = var.web_servers2
    Tag = {
        Name = var.web_servers2[each.value]
    }
}