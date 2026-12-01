field({
  name = "level",
  type = "integer",
  iskey = true
})
field({name = "progress", type = "number"})
field({name = "anim_state", type = "number"})
field({name = "skip_draw", type = "boolean"})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
