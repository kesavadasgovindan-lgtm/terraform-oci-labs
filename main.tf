module "network" {

  source = "./modules/network"

  compartment_ocid = var.compartment_ocid

  project_name = local.project_name

}
module "compute" {

  source = "./modules/compute"

  compartment_ocid = var.compartment_ocid

  project_name = local.project_name

  subnet_id = module.network.subnet_id
}
