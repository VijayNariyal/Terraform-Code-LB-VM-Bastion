variable "var_association" {
  description = "Map of associations between NICs and LB backend pools"
  type = map(any)
}