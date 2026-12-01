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
field({name = "slots", type = "number"})
field({name = "price_from", type = "number"})
field({name = "price_to", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "reward_list_item_def"
})
