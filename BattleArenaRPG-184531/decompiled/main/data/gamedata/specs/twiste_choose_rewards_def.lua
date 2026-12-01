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
  key = "id",
  ismultikey = true
})
field({
  name = "available_to_buy",
  type = "number",
  default = 1
})
field({name = "slots", type = "number"})
field({
  name = "rewards_n",
  type = "integer",
  iskey = true
})
field({name = "tickets", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "reward_list_item_def"
})
