resource "aws_security_group" "example3" {
  name        = "example-3-sg"
  description = "Individual port with individual CIDR"
  vpc_id      = "vpc-0944798212442a72d"

  ingress = [
    for rule in [
      { port = 22,   cidr = "10.0.1.0/24" },
      { port = 80,   cidr = "10.0.2.0/24" },
      { port = 443,  cidr = "192.168.1.0/24" },
      { port = 3306, cidr = "10.0.3.0/24" },
      { port = 8080, cidr = "192.168.2.0/24" }
    ] : {
      description      = "inbound rules"
      from_port        = rule.port
      to_port          = rule.port
      protocol         = "tcp"
      cidr_blocks      = [rule.cidr]
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      security_groups  = []
      self             = false
    }
  ]

  egress = [
    {
      description      = "outbound rules"
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      security_groups  = []
      self             = false
    }
  ]
}