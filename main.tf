resource "aws_default_subnet" "default_subnets" {
  for_each = var.default_subnets

  availability_zone                              = each.value.availability_zone
  assign_ipv6_address_on_creation                = each.value.assign_ipv6_address_on_creation
  enable_dns64                                   = each.value.enable_dns64
  enable_resource_name_dns_a_record_on_launch    = each.value.enable_resource_name_dns_a_record_on_launch
  enable_resource_name_dns_aaaa_record_on_launch = each.value.enable_resource_name_dns_aaaa_record_on_launch
  force_destroy                                  = each.value.force_destroy
  ipv6_cidr_block                                = each.value.ipv6_cidr_block
  ipv6_native                                    = each.value.ipv6_native
  map_public_ip_on_launch                        = each.value.map_public_ip_on_launch
  private_dns_hostname_type_on_launch            = each.value.private_dns_hostname_type_on_launch
  region                                         = each.value.region
  tags                                           = each.value.tags
  tags_all                                       = each.value.tags_all

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

