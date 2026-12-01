field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "difficulty",
  type = "integer",
  ismultikey = true
})
field({
  name = "opponent_type",
  type = "string"
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
