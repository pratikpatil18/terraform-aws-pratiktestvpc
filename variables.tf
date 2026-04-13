variable "vpc_config" {
    description = "To get the cidr and name of the vpc from user"

    type=object({
      cidr_block = string
      name=string 
    })
    validation {
      condition = can(cidrnetmask(var.vpc_config.cidr_block))
      error_message = "Invalid cidr block ${var.vpc_config.cidr_block}"
    }
}

variable "subnet_config" {
    description = "get the subnet detail from the user"

    type=map(object({
      cidr_block=string
      availability_zone=string
      public=optional(bool, false)
    }))

    validation{
        condition = alltrue([for subnet in values(var.subnet_config) : can(cidrnetmask(subnet.cidr_block))])
        error_message = "Invalid cidr block in subnet configuration"
    }
  
}