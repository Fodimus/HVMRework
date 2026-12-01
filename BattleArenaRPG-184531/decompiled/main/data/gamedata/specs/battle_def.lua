field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "waves",
  type = "list",
  spec = "battle_wave_def",
  max_count = 3
})
