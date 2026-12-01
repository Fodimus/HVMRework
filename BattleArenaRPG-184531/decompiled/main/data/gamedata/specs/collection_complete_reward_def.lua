field({
  name = "id",
  iskey = true,
  type = "key",
  link = "collection",
  table = "collections",
  key = "id"
})
field({
  name = "drop_type",
  type = "enum",
  enum = "drop_type",
  default = 1
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_amount",
  type = "number"
})
field({
  name = "reward_variants",
  type = "number"
})
field({name = "reward_tag", type = "string"})
