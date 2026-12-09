locals {
  name        = "clouddrove"
  environment = "test"
  region      = "us-east-1"
  label_order = ["name", "environment"]
  az_ids      = slice(data.aws_availability_zones.available.zone_ids, 0, 2)
}

provider "aws" {
  region = local.region
}

data "aws_availability_zones" "available" {
  state = "available"
}

##-----------------------------------------------------------------------------
## VPC Module call.
##-----------------------------------------------------------------------------
module "vpc" {
  source  = "clouddrove/vpc/aws"
  version = "2.0.5"

  name        = "${local.name}-vpc"
  environment = local.environment
  label_order = local.label_order

  cidr_block                          = "10.0.0.0/16"
  enable_flow_log                     = true
  create_flow_log_cloudwatch_iam_role = true
  additional_cidr_block               = ["172.3.0.0/16", "172.2.0.0/16"]
  dhcp_options_domain_name            = "service.consul"
  dhcp_options_domain_name_servers    = ["127.0.0.1", "10.10.0.2"]
  assign_generated_ipv6_cidr_block    = true
}

##-----------------------------------------------------------------------------
## EIP & VPN Gateway for complete example.
##-----------------------------------------------------------------------------
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name        = "${local.name}-${local.environment}-nat-eip"
    Environment = local.environment
  }
}

resource "aws_vpn_gateway" "this" {
  vpc_id = module.vpc.vpc_id

  tags = {
    Name        = "${local.name}-${local.environment}-vgw"
    Environment = local.environment
  }
}

##-----------------------------------------------------------------------------
## Subnet Module call.
## Deploys public + private subnets across 2 AZ IDs with:
##   - Dual-stack IPv6 + EIGW + DNS64 + NAT64
##   - External EIP reuse + single NAT Gateway
##   - Network ACL rules & VGW route propagation
##   - Custom route table entries & per-AZ/common tags
##-----------------------------------------------------------------------------
#tfsec:ignore:aws-ec2-no-excessive-port-access
#tfsec:ignore:aws-ec2-no-public-ingress-acl
module "subnets" {
  source = "./../../"

  name        = "${local.name}-subnet"
  environment = local.environment
  region      = local.region
  label_order = local.label_order

  ##---------------------------------------------------------------------------
  ## Subnet configuration.
  ##---------------------------------------------------------------------------
  nat_gateway_enabled                                           = true
  single_nat_gateway                                            = true
  reuse_nat_ips                                                 = true
  external_nat_ip_ids                                           = [aws_eip.nat.id]
  availability_zone_ids                                         = local.az_ids
  vpc_id                                                        = module.vpc.vpc_id
  type                                                          = "public-private"
  igw_id                                                        = module.vpc.igw_id
  enable_eigw                                                   = true
  eigw_id                                                       = module.vpc.ipv6_egress_only_igw_id
  cidr_block                                                    = module.vpc.vpc_cidr_block
  ipv6_cidr_block                                               = module.vpc.ipv6_cidr_block
  enable_ipv6                                                   = true
  public_subnet_assign_ipv6_address_on_creation                 = true
  private_subnet_assign_ipv6_address_on_creation                = true
  public_subnet_enable_dns64                                    = true
  private_subnet_enable_dns64                                   = true
  enable_nat64                                                  = true
  public_subnet_enable_resource_name_dns_aaaa_record_on_launch  = true
  private_subnet_enable_resource_name_dns_aaaa_record_on_launch = true
  public_propagating_vgws                                       = [aws_vpn_gateway.this.id]
  private_propagating_vgws                                      = [aws_vpn_gateway.this.id]

  tags = {
    Example = "complete"
  }

  public_subnet_tags_per_az = {
    (local.az_ids[0]) = {
      Tier = "public-primary"
    }
  }

  private_subnet_tags_per_az = {
    (local.az_ids[0]) = {
      Tier = "private-primary"
    }
  }

  ##---------------------------------------------------------------------------
  ## Network ACL rules.
  ##---------------------------------------------------------------------------
  private_inbound_acl_rules = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = module.vpc.vpc_cidr_block
    },
    {
      rule_number = 110
      rule_action = "allow"
      from_port   = 1024
      to_port     = 65535
      protocol    = "tcp"
      cidr_block  = "0.0.0.0/0"
    },
    {
      rule_number = 120
      rule_action = "allow"
      from_port   = 1024
      to_port     = 65535
      protocol    = "udp"
      cidr_block  = "0.0.0.0/0"
    }
  ]
  private_outbound_acl_rules = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]

  ##---------------------------------------------------------------------------
  ## Custom Route Table entries.
  ##
  ## Two modes — use either or both:
  ##
  ## Mode 1 — for_all:
  ##   Adds the same route to every AZ's route table.
  ##   Use when all subnets need identical routing.
  ##
  ## Mode 2 — per_subnet:
  ##   Adds different routes to specific AZs only.
  ##   Key must match the exact AZ name or AZ ID passed in availability_zones / availability_zone_ids.
  ##   AZs not listed here are untouched.
  ##   Note: additional_private_routes_per_subnet cannot be combined with single_nat_gateway = true
  ##   when nat_gateway_enabled = true because all private subnets share one route table.
  ##
  ## Both modes are optional — omitting either adds no extra routes.
  ## All routes are removed when enable = false.
  ##
  ## Supported destination keys (set one per route entry):
  ##   destination_cidr_block      — IPv4 CIDR block
  ##   destination_ipv6_cidr_block — IPv6 CIDR block
  ##   destination_prefix_list_id  — Managed prefix list ID
  ##
  ## Supported target keys (set only ONE per route entry):
  ##   gateway_id                — Internet Gateway or VPN Gateway
  ##   nat_gateway_id            — NAT Gateway
  ##   transit_gateway_id        — Transit Gateway
  ##   vpc_peering_connection_id — VPC Peering Connection
  ##   vpc_endpoint_id           — Gateway Load Balancer Endpoint (cannot be paired with prefix list)
  ##   network_interface_id      — Elastic Network Interface
  ##   egress_only_gateway_id    — Egress-Only Internet Gateway (IPv6)
  ##   carrier_gateway_id        — Carrier Gateway
  ##   local_gateway_id          — Local Gateway (Outposts)
  ##   core_network_arn          — Cloud WAN Core Network
  ##---------------------------------------------------------------------------
  # Mode 1: Same route added to ALL public route tables.
  additional_public_routes_for_all = [
    {
      destination_cidr_block = "10.100.0.0/16"
      gateway_id             = aws_vpn_gateway.this.id
    }
  ]

  # Mode 2: Different route per specific public subnet.
  # AZ keys must match the availability_zone_ids values above.
  additional_public_routes_per_subnet = {
    (local.az_ids[0]) = [
      {
        destination_cidr_block = "192.168.1.0/24"
        gateway_id             = aws_vpn_gateway.this.id
      }
    ]
    (local.az_ids[1]) = [
      {
        destination_cidr_block = "192.168.2.0/24"
        gateway_id             = aws_vpn_gateway.this.id
      }
    ]
  }

  additional_private_routes_for_all = [
    {
      destination_cidr_block = "10.100.0.0/16"
      gateway_id             = aws_vpn_gateway.this.id
    }
  ]

}
