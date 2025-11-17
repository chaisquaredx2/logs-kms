provider "aws" {
  region = var.default_region
}

# Additional regional providers used to create replica keys.
# Add more provider blocks that follow this pattern whenever you want to
# manage keys in other regions.
provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}

provider "aws" {
  alias  = "use2"
  region = "us-east-2"
}

provider "aws" {
  alias  = "usw2"
  region = "us-west-2"
}
