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
  key = "id"
})
field({
  name = "donate_activity",
  type = "enum",
  enum = "donate_activity_type"
})
field({name = "gems", type = "integer"})
field({
  name = "skillpoints",
  type = "integer"
})
field({
  name = "soul_stones",
  type = "integer"
})
field({name = "stars", type = "integer"})
field({
  name = "spaceport_attempts",
  type = "integer"
})
field({name = "bonus", type = "integer"})
