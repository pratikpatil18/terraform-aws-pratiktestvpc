# VPC Module  example

This Terraform module creates:

- One AWS VPC
- Multiple AWS subnets from a `map` input
- One internet gateway when at least one subnet is marked as public
- One public route table and associations for all public subnets

## Usage

```hcl
module "vpc" {
  source = "./module/vpc"

  vpc_config = {
    cidr_block = "10.0.0.0/16"
    name       = "my-test-vpc"
  }

  subnet_config = {
    "public-subnet" = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "eu-north-1a"
      public            = true
    }

    "private-subnet" = {
      cidr_block        = "10.0.2.0/24"
      availability_zone = "eu-north-1b"
    }
  }
}
```

## Inputs

### `vpc_config`

Object with:

- `cidr_block` - CIDR block for the VPC
- `name` - Name tag applied to the VPC

### `subnet_config`

Map of subnet definitions. Each subnet object supports:

- `cidr_block` - CIDR block for the subnet
- `availability_zone` - AWS availability zone for the subnet
- `public` - Optional boolean, defaults to `false`

The map key is used as the subnet `Name` tag.

## Outputs

- `vpc_id` - ID of the created VPC
- `public_subnet_ids` - Map of public subnets with subnet ID and availability zone
- `private_subnet_ids` - Map of private subnets with subnet ID and availability zone

## Notes

- Public subnets are the only subnets associated with the route table that points to the internet gateway.
- If no subnet has `public = true`, the module does not create an internet gateway or public route table.
- CIDR blocks are validated for both the VPC and all subnets.
