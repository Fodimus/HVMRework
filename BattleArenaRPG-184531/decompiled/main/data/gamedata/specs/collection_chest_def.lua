field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "drop_type",
  type = "enum",
  enum = "drop_type"
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_amount",
  type = "number"
})
field({name = "reward_tag", type = "string"})
field({name = "is_unique", type = "boolean"})
field({
  name = "min_attempts",
  type = "number",
  default = nil,
  drop_empty = true
})
field({
  name = "max_attempts",
  type = "number",
  default = nil,
  drop_empty = true
})
field({name = "is_donate", type = "boolean"})
