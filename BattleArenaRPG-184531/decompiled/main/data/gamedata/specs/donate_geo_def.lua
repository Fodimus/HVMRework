field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "product_id",
  type = "key",
  link = "product",
  table = "donate",
  key = "id",
  ismultikey = true
})
field({
  name = "new_product_id",
  type = "key",
  link = "new_product",
  table = "donate",
  key = "id",
  ismultikey = true
})
field({
  name = "platforms",
  type = "simplelist",
  elementtype = "string",
  optional = true
})
field({
  name = "regions",
  type = "simplelist",
  elementtype = "string",
  optional = true
})
field({
  name = "start_date",
  type = "number",
  meta = "datetime",
  default = 0
})
field({
  name = "end_date",
  type = "number",
  meta = "datetime",
  default = 0
})
