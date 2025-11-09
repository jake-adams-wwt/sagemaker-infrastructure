locals {
  product_name           = var.product_name
  formatted_product_name = lower(replace(var.product_name, " ", "-"))
  region                 = var.region
  standard_tags          = var.standard_tags
}