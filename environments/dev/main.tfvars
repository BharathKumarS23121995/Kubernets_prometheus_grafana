vpc_cidr           = "10.0.0.0/16"
subnet_cidr        = "10.0.1.0/24"
availability_zone  = "us-east-1a"
instance_type      = "t2.medium"
ami                = "ami-0360c520857e3138f"
key_name           = "vpc-key"
# vpc_id             = "vpc-0abc123def456ghi"
sg_name            = "dev-security-group"
sg_description     = "Security group for dev environment"
vpc_name           = "dev-vpc"
igw_name          = "dev-igw"
subnet_name       = "dev-subnet"
rt_name           = "dev-rt"
cidr_block        = "0.0.0.0/0"
vpc_id           = output from module.vpc.vpc_id
subnet_id        = output from module.vpc.subnet_id   
user_data_script = "scripts/setup.sh"
tags               = { Environment = "dev", Project = "terraform-demo" }
