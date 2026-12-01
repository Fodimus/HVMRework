field({
  name = "id",
  type = "key",
  iskey = true,
  link = "drop_def",
  table = "dungeon_rewards",
  key = "id"
})
field({
  name = "min_count",
  type = "integer",
  default = 0
})
field({
  name = "max_count",
  type = "integer",
  default = 0
})
