field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "mines_limit",
  type = "number"
})
field({
  name = "gold_mines",
  type = "number",
  default = 0
})
field({
  name = "relic_mines",
  type = "number",
  default = 0
})
field({
  name = "elixir_mines",
  type = "number",
  default = 0
})
field({
  name = "max_attackpoints",
  type = "number",
  default = 10
})
field({
  name = "mine_level",
  type = "number",
  default = 1
})
field({
  name = "cost",
  type = "list",
  spec = "resource_require_def"
})
field({
  name = "select_mine_cost",
  type = "number",
  default = 100000
})
