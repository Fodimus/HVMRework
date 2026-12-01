base("battle_wave_def")
field({
  name = "exercise_action",
  type = "struct",
  fields = {
    {name = "function", type = "string"},
    {name = "param", type = "string"},
    {
      name = "modify",
      type = "list",
      spec = "key_value_def",
      max_count = 1
    }
  },
  optional = true
})
