field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "rank",
  type = "key",
  link = "rank_def",
  table = "ranks",
  key = "id"
})
