field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "place_from", type = "integer"})
field({name = "place_to", type = "integer"})
field({
  name = "min_users",
  type = "integer",
  default = 1
})
field({
  name = "max_users",
  type = "integer",
  default = 25
})
