## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| additional\_private\_routes\_for\_all | Routes added to EVERY private route table (all AZs get the same routes).<br>Use this when you want uniform routing across all AZs.<br><br>Example:<br>  additional\_private\_routes\_for\_all = [<br>    {<br>      destination\_cidr\_block = "10.100.0.0/16"<br>      gateway\_id             = aws\_vpn\_gateway.this.id<br>    }<br>  ] | `list(map(string))` | `[]` | no |
| additional\_private\_routes\_per\_subnet | Routes added to specific AZ private route tables only.<br>Key = AZ name, Value = list of routes for that AZ.<br>AZs not listed here get no additional per-subnet routes.<br><br>Example:<br>  additional\_private\_routes\_per\_subnet = {<br>    "eu-west-1a" = [<br>      {<br>        destination\_cidr\_block = "192.168.1.0/24"<br>        gateway\_id             = aws\_vpn\_gateway.this.id<br>      }<br>    ]<br>  } | `map(list(map(string)))` | `{}` | no |
| additional\_public\_routes\_for\_all | Routes added to EVERY public route table (all AZs get the same routes).<br>Use this when you want uniform routing across all AZs.<br><br>Example:<br>  additional\_public\_routes\_for\_all = [<br>    {<br>      destination\_cidr\_block = "10.100.0.0/16"<br>      gateway\_id             = aws\_vpn\_gateway.this.id<br>    }<br>  ] | `list(map(string))` | `[]` | no |
| additional\_public\_routes\_per\_subnet | Routes added to specific AZ public route tables only.<br>Key = AZ name, Value = list of routes for that AZ.<br>AZs not listed here get no additional per-subnet routes.<br><br>Example:<br>  additional\_public\_routes\_per\_subnet = {<br>    "eu-west-1a" = [<br>      {<br>        destination\_cidr\_block = "192.168.1.0/24"<br>        gateway\_id             = aws\_vpn\_gateway.this.id<br>      }<br>    ]<br>    "eu-west-1b" = [<br>      {<br>        destination\_cidr\_block = "192.168.2.0/24"<br>        transit\_gateway\_id     = aws\_ec2\_transit\_gateway.this.id<br>      }<br>    ]<br>  } | `map(list(map(string)))` | `{}` | no |
| attributes | Additional attributes (e.g. `1`). | `list(string)` | `[]` | no |
| availability\_zones | List of Availability Zones (e.g. `["us-east-1a", "us-east-1b", "us-east-1c"]`). One subnet of each requested kind is created per AZ. | `list(string)` | `[]` | no |
| cidr\_block | Base IPv4 CIDR block which is divided into subnet CIDR blocks (e.g. `10.0.0.0/16`). Not needed when `ipv4_public_cidrs` / `ipv4_private_cidrs` are set. | `string` | `null` | no |
| delimiter | Delimiter to be used between `organization`, `environment`, `name` and `attributes`. | `string` | `"-"` | no |
| enable | Set to false to prevent the module from creating any resources. | `bool` | `true` | no |
| enable\_flow\_log | Create a VPC Flow Log for every subnet created by this module. Requires `flow_log_destination_arn` (and `flow_log_iam_role_arn` for CloudWatch Logs). | `bool` | `false` | no |
| enable\_ipv6 | Enable IPv6 on the subnets. The VPC must already have an IPv6 CIDR block; pass it via `ipv6_cidr_block`. | `bool` | `false` | no |
| enable\_private\_acl | Set to false to skip creating the Network ACL (and its rules) for the private subnets. | `bool` | `true` | no |
| enable\_public\_acl | Set to false to skip creating the Network ACL (and its rules) for the public subnets. | `bool` | `true` | no |
| environment | Environment (e.g. `prod`, `dev`, `staging`). | `string` | `""` | no |
| extra\_private\_tags | Additional tags applied to private subnets only (e.g. `{ "kubernetes.io/role/internal-elb" = "1" }`). | `map(string)` | `{}` | no |
| extra\_public\_tags | Additional tags applied to public subnets only (e.g. `{ "kubernetes.io/role/elb" = "1" }`). | `map(string)` | `{}` | no |
| flow\_log\_destination\_arn | ARN of the CloudWatch Logs log group, S3 bucket or Firehose stream that receives the flow logs. Required when `enable_flow_log = true`. | `string` | `null` | no |
| flow\_log\_destination\_type | Type of flow log destination. Can be `s3`, `cloud-watch-logs` or `kinesis-data-firehose`. | `string` | `"cloud-watch-logs"` | no |
| flow\_log\_file\_format | (Optional) The format for the flow log. Valid values: `plain-text`, `parquet` | `string` | `null` | no |
| flow\_log\_hive\_compatible\_partitions | (Optional) Indicates whether to use Hive-compatible prefixes for flow logs stored in Amazon S3 | `bool` | `false` | no |
| flow\_log\_iam\_role\_arn | The ARN for the IAM role that's used to post flow logs to a CloudWatch Logs log group. When flow\_log\_destination\_arn is set to ARN of Cloudwatch Logs, this argument needs to be provided | `string` | `null` | no |
| flow\_log\_log\_format | The fields to include in the flow log record, in the order in which they should appear | `string` | `null` | no |
| flow\_log\_max\_aggregation\_interval | The maximum interval of time during which a flow of packets is captured and aggregated into a flow log record. Valid Values: `60` seconds or `600` seconds | `number` | `600` | no |
| flow\_log\_per\_hour\_partition | (Optional) Indicates whether to partition the flow log per hour. This reduces the cost and response time for queries | `bool` | `false` | no |
| flow\_log\_traffic\_type | Type of traffic to capture. Valid values: ACCEPT,REJECT, ALL. | `string` | `"ALL"` | no |
| igw\_id | Internet Gateway ID used as the default route of the public subnets (e.g. `igw-9c26a123`). Required when `type` is `public` or `public-private`. | `string` | `""` | no |
| ipv4\_private\_cidrs | Explicit IPv4 CIDRs for the private subnets, one per availability zone, in the same order. When empty, CIDRs are derived from `cidr_block`. | `list(string)` | `[]` | no |
| ipv4\_public\_cidrs | Explicit IPv4 CIDRs for the public subnets, one per availability zone, in the same order. When empty, CIDRs are derived from `cidr_block`. | `list(string)` | `[]` | no |
| ipv6\_cidr\_block | IPv6 CIDR block of the VPC, divided into /64 subnet CIDRs when `enable_ipv6 = true` (e.g. `2a05:d018:832:ca00::/56`). | `string` | `null` | no |
| label\_order | Label order, e.g. `name`,`Environment`. | `list(string)` | <pre>[<br>  "name",<br>  "environment"<br>]</pre> | no |
| managedby | ManagedBy, eg 'CloudDrove'. | `string` | `"hello@clouddrove.com"` | no |
| map\_public\_ip\_on\_launch | Specify true to indicate that instances launched into the public subnet should be assigned a public IP address. | `bool` | `false` | no |
| name | Name  (e.g. `prod-subnet` or `subnet`). | `string` | `""` | no |
| nat\_gateway\_connectivity\_type | NAT Gateway connectivity type. public (default) creates a standard NAT with EIP. private creates a private NAT (no EIP, routes between VPCs/on-prem). Valid values: public, private. | `string` | `"public"` | no |
| nat\_gateway\_destination\_cidr\_block | Used to pass a custom destination route for private NAT Gateway. If not specified, the default 0.0.0.0/0 is used as a destination route | `string` | `"0.0.0.0/0"` | no |
| nat\_gateway\_enabled | Flag to enable/disable NAT Gateways creation in public subnets. | `bool` | `false` | no |
| private\_inbound\_acl\_rules | Private subnets inbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "deny",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| private\_ipv6\_cidrs | Private Subnet CIDR blocks (e.g. `2a05:d018:832:ca02::/64`). | `list(string)` | `[]` | no |
| private\_outbound\_acl\_rules | Private subnets outbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "deny",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| private\_subnet\_assign\_ipv6\_address\_on\_creation | Specify true to indicate that network interfaces created in the specified subnet should be assigned an IPv6 address. | `bool` | `false` | no |
| private\_subnet\_enable\_dns64 | Indicates whether DNS queries made to the Amazon-provided DNS Resolver in this subnet should return synthetic IPv6 addresses for IPv4-only destinations. Default: `true` | `bool` | `false` | no |
| private\_subnet\_enable\_resource\_name\_dns\_a\_record\_on\_launch | Indicates whether to respond to DNS queries for instance hostnames with DNS A records. Default: `false` | `bool` | `false` | no |
| private\_subnet\_enable\_resource\_name\_dns\_aaaa\_record\_on\_launch | Indicates whether to respond to DNS queries for instance hostnames with DNS AAAA records. Default: `true` | `bool` | `false` | no |
| private\_subnet\_ipv6\_native | Indicates whether to create an IPv6-only private subnet. Default: `false` | `bool` | `false` | no |
| private\_subnet\_private\_dns\_hostname\_type\_on\_launch | The type of hostnames to assign to instances in the subnet at launch. For IPv6-only subnets, an instance DNS name must be based on the instance ID. For dual-stack and IPv4-only subnets, you can specify whether DNS names use the instance IPv4 address or the instance ID. Valid values: `ip-name`, `resource-name` | `string` | `null` | no |
| public\_inbound\_acl\_rules | Public subnets inbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| public\_ipv6\_cidrs | Public Subnet CIDR blocks (e.g. `2a05:d018:832:ca02::/64`). | `list(string)` | `[]` | no |
| public\_outbound\_acl\_rules | Public subnets outbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| public\_rt\_ipv4\_destination\_cidr | The destination ipv4 CIDR block. | `string` | `"0.0.0.0/0"` | no |
| public\_rt\_ipv6\_destination\_cidr | The destination ipv6 CIDR block. | `string` | `"::/0"` | no |
| public\_subnet\_assign\_ipv6\_address\_on\_creation | Specify true to indicate that network interfaces created in the specified subnet should be assigned an IPv6 address. | `bool` | `false` | no |
| public\_subnet\_enable\_dns64 | Indicates whether DNS queries made to the Amazon-provided DNS Resolver in this subnet should return synthetic IPv6 addresses for IPv4-only destinations. Default: `false` | `bool` | `false` | no |
| public\_subnet\_enable\_resource\_name\_dns\_a\_record\_on\_launch | Indicates whether to respond to DNS queries for instance hostnames with DNS A records. Default: `false` | `bool` | `false` | no |
| public\_subnet\_enable\_resource\_name\_dns\_aaaa\_record\_on\_launch | Indicates whether to respond to DNS queries for instance hostnames with DNS AAAA records. Default: `true` | `bool` | `false` | no |
| public\_subnet\_ids | Existing public subnet IDs used to place NAT gateways when `type = "private"` (ignored when this module creates the public subnets). | `list(string)` | `[]` | no |
| public\_subnet\_ipv6\_native | Indicates whether to create an IPv6-only public subnet. Default: `false` | `bool` | `false` | no |
| public\_subnet\_private\_dns\_hostname\_type\_on\_launch | The type of hostnames to assign to instances in the subnet at launch. For IPv6-only subnets, an instance DNS name must be based on the instance ID. For dual-stack and IPv4-only subnets, you can specify whether DNS names use the instance IPv4 address or the instance ID. Valid values: `ip-name`, `resource-name` | `string` | `null` | no |
| repository | Terraform current module repo | `string` | `"https://github.com/clouddrove/terraform-aws-subnet"` | no |
| single\_nat\_gateway | Enable for only single NAT Gateway in one Availability Zone | `bool` | `false` | no |
| tags | Additional tags applied to every resource created by this module (e.g. `{ Team = "platform" }`). Label tags (Name, Environment, ...) take precedence. | `map(string)` | `{}` | no |
| type | Type of subnets to create (`private`, `public`, or `public-private`). | `string` | `""` | no |
| vpc\_id | ID of the existing VPC in which the subnets are created (e.g. `vpc-0abc1234def567890`). | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| nat\_gateway\_eip\_allocation\_ids | Allocation IDs of the Elastic IPs attached to the NAT Gateways (empty for private NAT gateways). |
| nat\_gateway\_ids | IDs of created NAT Gateways. |
| nat\_gateway\_private\_ip | Private IPv4 address of each NAT Gateway. |
| nat\_gateway\_public\_ip | Public IPv4 address of each NAT Gateway EIP. Whitelist these in external firewalls. |
| private\_acl | ID of the private subnets Network ACL (empty string when not created). |
| private\_flow\_log\_ids | IDs of the flow logs created for the private subnets. |
| private\_route\_tables\_id | IDs of the private route tables (one per AZ, or a single one when `single_nat_gateway = true`). |
| private\_subnet\_arns | ARNs of the created private subnets, in the same order as private\_subnet\_id. |
| private\_subnet\_azs | Availability zones of created private subnets, in the same order as private\_subnet\_id. |
| private\_subnet\_cidrs | CIDR blocks of the created private subnets. |
| private\_subnet\_cidrs\_ipv6 | IPv6 CIDR blocks of the created private subnets. |
| private\_subnet\_id | IDs of the created private subnets. |
| private\_subnet\_ids\_by\_az | Map of availability zone => private subnet ID. |
| private\_tags | A mapping of private tags to assign to the resource. |
| public\_acl | ID of the public subnets Network ACL (empty string when not created). |
| public\_flow\_log\_ids | IDs of the flow logs created for the public subnets. |
| public\_route\_tables\_id | IDs of the public route tables (one per AZ). |
| public\_subnet\_arns | ARNs of the created public subnets, in the same order as public\_subnet\_id. |
| public\_subnet\_azs | Availability zones of created public subnets, in the same order as public\_subnet\_id. |
| public\_subnet\_cidrs | CIDR blocks of the created public subnets. |
| public\_subnet\_cidrs\_ipv6 | IPv6 CIDR blocks of the created public subnets. |
| public\_subnet\_id | IDs of the created public subnets. |
| public\_subnet\_ids\_by\_az | Map of availability zone => public subnet ID. |
| public\_tags | A mapping of public tags to assign to the resource. |

