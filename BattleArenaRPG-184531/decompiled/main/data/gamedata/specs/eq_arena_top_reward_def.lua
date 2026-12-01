field({
  name = "place_from",
  type = "integer",
  iskey = true
})
field({name = "place_to", type = "integer"})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
