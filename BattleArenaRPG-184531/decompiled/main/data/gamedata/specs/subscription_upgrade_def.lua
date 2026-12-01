field({
  name = "base_id",
  type = "key",
  iskey = true,
  link = "base",
  table = "donate",
  key = "id"
})
field({
  name = "upgrade_id",
  type = "key",
  iskey = true,
  link = "upgrade",
  table = "donate",
  key = "id"
})
field({
  name = "upgrade_days",
  type = "number",
  default = 1
})
field({
  name = "benefit",
  type = "number",
  default = 200
})
