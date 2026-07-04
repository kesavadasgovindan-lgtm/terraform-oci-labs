output "vcn_id" {
  description = "VCNOCID"
  value       = oci_core_vcn.lab_vcn.id
}
output "subnet_id" {
  description = "Subnet OCID"

  value = oci_core_subnet.lab_subnet.id
}

output "internet_gateway_id" {
  description = "Internet Gateway OCID"

  value = oci_core_internet_gateway.lab_igw.id
}

output "route_table_id" {
  description = "Route Table OCID"

  value = oci_core_route_table.lab_rt.id
}

output "security_list_id" {
  description = "Security List OCID"

  value = oci_core_security_list.lab_sl.id
}

