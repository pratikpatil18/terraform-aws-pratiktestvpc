provider "aws" {
    region="eu-north-1"
}

module "vpc"{
    source="./module/vpc"
    vpc_config={
        cidr_block = "10.0.0.0/16"
        name="my-test-vpc"
    }
    subnet_config={
        "public-subnet"={
            cidr_block = "10.0.1.0/24"
            availability_zone = "eu-north-1a"
            public=true
        }
        "private-subnet"={
            cidr_block = "10.0.2.0/24"
            availability_zone = "eu-north-1b"
        }
    }
}


