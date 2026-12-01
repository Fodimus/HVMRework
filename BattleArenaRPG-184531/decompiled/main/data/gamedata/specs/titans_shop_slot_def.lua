field({
  name = "type",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "variants",
  type = "list",
  spec = "bastion_shop_variant_def"
})
