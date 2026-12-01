field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "donate_activity",
  type = "enum",
  enum = "donate_activity_type"
})
field({
  name = "soul_stones",
  type = "integer"
})
field({
  name = "pet_soul_stones",
  type = "integer"
})
field({
  name = "pet_fragments",
  type = "integer"
})
field({
  name = "variants",
  type = "simplelist",
  elementtype = "number"
})
field({name = "bonus", type = "integer"})
