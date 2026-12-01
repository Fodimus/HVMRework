field({
  name = "vip_level",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({name = "gems", type = "integer"})
field({name = "bonus", type = "integer"})
