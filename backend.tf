terraform {
  backend "oci" {
    bucket    = "terraform-state-bucket"
    namespace = "axlq26godwi7"
    region    = "ap-hyderabad-1"
    key       = "lab02/terraform.tfstate"
  }
}
