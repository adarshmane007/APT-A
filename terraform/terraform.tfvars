region               = "us-east-1"
name_prefix          = "apt-oneclick"
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]

instance_type    = "t3.micro"
desired_capacity = 2
min_size         = 2
max_size         = 4

app_port          = 8080
health_check_path = "/health"

enable_ssm = true
