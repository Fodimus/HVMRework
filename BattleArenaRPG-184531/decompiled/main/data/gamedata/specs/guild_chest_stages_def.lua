field({
  name = "stage",
  type = "integer",
  iskey = true
})
field({name = "souls", type = "number"})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "rewards_mod",
  type = "number"
})
field({name = "coins_mod", type = "number"})
