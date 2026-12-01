field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  iskey = true
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({name = "icon", type = "string"})
field({
  name = "rate_div",
  type = "integer",
  default = 1
})
field({
  name = "min_rate",
  type = "integer",
  default = 1
})
field({
  name = "max_rate",
  type = "integer",
  default = 10000000
})
field({
  name = "levels",
  type = "list",
  spec = "islands_mine_level_def"
})
