resource "aws_security_group" "main" {
  name        = "${var.Project}-${var.Environment}-${var.sg_name}"
  description = "Allow TLS inbound traffic for ${var.Project} in ${var.Environment}for component ${var.sg_name}"
  vpc_id      = var.vpc_id
 egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  tags = merge(
    var.sg_tags,
    local.common_tags,
  {
    Name ="${var.Project}-${var.Environment}-${var.sg_name}"
  }
  )
}