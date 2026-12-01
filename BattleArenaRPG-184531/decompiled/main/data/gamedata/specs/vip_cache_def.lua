field({
  name = "id",
  type = "key",
  link = "rewards",
  table = "vip_cache_rewards",
  key = "id",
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
