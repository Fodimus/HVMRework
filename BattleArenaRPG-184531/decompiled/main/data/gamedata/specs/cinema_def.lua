base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "compensation_coef",
  type = "number"
})
field({
  name = "compensation_type",
  type = "enum",
  enum = "reward_type"
})
field({
  name = "sale_config",
  type = "string"
})
field({
  name = "config",
  type = "list",
  spec = "cinema_item_def"
})
