field({
  name = "product_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
field({
  name = "converter_stones",
  type = "integer"
})
field({name = "free_price", type = "integer"})
field({name = "free_id", type = "integer"})
field({
  name = "purchase_count",
  type = "integer"
})
field({
  name = "silver_tickets",
  type = "integer"
})
field({
  name = "collection",
  type = "string",
  drop_empty = true
})
field({
  name = "generate_type",
  type = "enum",
  enum = "generate_type",
  optional = true
})
field({name = "pack_id", type = "integer"})
field({
  name = "sale_skin",
  type = "string",
  drop_empty = true
})
