field({
  name = "type",
  type = "integer",
  iskey = true
})
field({name = "is_donate", type = "boolean"})
field({
  name = "variants",
  type = "list",
  spec = "bastion_shop_variant_def"
})
