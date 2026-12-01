field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "length",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "items",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "sales",
  type = "simplelist",
  elementtype = "number"
})
