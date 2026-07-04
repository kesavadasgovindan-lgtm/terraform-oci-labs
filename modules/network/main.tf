resource "oci_core_vcn" "lab_vcn" {
  compartment_id = var.compartment_ocid
  cidr_block     = "10.0.0.0/16"
  display_name = "${var.project_name}-vcn"
  dns_label      = "labvcn"
}

resource "oci_core_subnet" "lab_subnet" {

  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.lab_vcn.id
  cidr_block                 = "10.0.1.0/24"
  display_name               = "${var.project_name}-subnet"
  dns_label                  = "subnet1"
  prohibit_public_ip_on_vnic = false
  route_table_id             = oci_core_route_table.lab_rt.id
  security_list_ids = [
    oci_core_security_list.lab_sl.id
  ]
}

resource "oci_core_security_list" "lab_sl" {

  compartment_id = var.compartment_ocid

  vcn_id = oci_core_vcn.lab_vcn.id

  display_name = "${var.project_name}-security-list"

  ingress_security_rules {

    protocol = "6"

    source = "0.0.0.0/0"

    tcp_options {
      min = 22
      max = 22
    }
  }

  egress_security_rules {

    protocol = "all"

    destination = "0.0.0.0/0"
  }
}

resource "oci_core_internet_gateway" "lab_igw" {

  compartment_id = var.compartment_ocid

  vcn_id = oci_core_vcn.lab_vcn.id

  display_name = "${var.project_name}-igw"

  enabled = true
}

resource "oci_core_route_table" "lab_rt" {

  compartment_id = var.compartment_ocid

  vcn_id = oci_core_vcn.lab_vcn.id

  display_name = "${var.project_name}-route-table"

  route_rules {

    destination = "0.0.0.0/0"

    destination_type = "CIDR_BLOCK"

    network_entity_id = oci_core_internet_gateway.lab_igw.id

  }
}
