field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "from",
  type = "number",
  meta = "datetime"
})
field({
  name = "to",
  type = "number",
  meta = "datetime"
})
field({name = "normal", type = "boolean"})
field({name = "legend", type = "boolean"})
field({name = "unic", type = "boolean"})
field({
  name = "excluded_heroes",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "purchase_limit",
  type = "integer",
  default = 10
})
field({
  name = "rewards_config",
  type = "key",
  link = "rewards",
  table = "soulstone_sale_rewards",
  key = "name"
})
field({
  name = "reskin",
  type = "string",
  default = "common"
})
field({
  name = "bg_art",
  type = "string",
  default = "collection/trophy_bg_common_4"
})
