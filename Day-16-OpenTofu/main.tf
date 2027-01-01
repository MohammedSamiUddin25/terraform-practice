resource "aws_instance" "name" {
    ami           = "ami-03bb220679d2049ac"
    instance_type = "t2.micro"
    
    tags = {
        Name = "sami1"
    }
  
}

resource "aws_s3_bucket" "name" {
    bucket = "sami1234----7"
}