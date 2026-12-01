field({
  name = "type",
  type = "string",
  iskey = true
})
field({name = "price", type = "number"})
field({
  name = "chest_type",
  type = "key",
  link = "chest_def",
  table = "chest_types",
  key = "type"
})
field({name = "need_arena", type = "number"})
field({name = "pet_arena", type = "number"})
