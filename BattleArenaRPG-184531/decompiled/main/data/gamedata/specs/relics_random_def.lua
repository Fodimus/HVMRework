field({
  name = "variant",
  type = "integer",
  iskey = true
})
field({
  name = "id",
  type = "key",
  link = "relic",
  table = "relics",
  key = "id"
})
field({name = "tag", type = "string"})
