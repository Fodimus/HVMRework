field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "item_id", type = "number"})
field({name = "count_mult", type = "number"})
field({
  name = "bulks",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "variants",
  type = "list",
  spec = "sale_variant_def"
})
