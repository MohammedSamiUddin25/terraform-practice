variable "name" {
    type = list(string)
    default = ["dev", "test", "prod"]
  
}



resource "aws_instance" "name" {
    ami           = "ami-00be561c77abfcb70"
    instance_type = "t2.micro"
    #count = 2
    count = length(var.name)

    tags = {
        #Name = "dev"
        #Name = "dev-${count.index}"
        Name = var.name[count.index]
    }
  
}