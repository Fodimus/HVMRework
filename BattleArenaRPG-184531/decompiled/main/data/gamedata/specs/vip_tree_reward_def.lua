base("extra_reward_def")
field({
  name = "num",
  type = "integer",
  iskey = true
})
field({
  name = "prev_rewards",
  type = "simplelist",
  elementtype = "number"
})
field({name = "level", type = "number"})
field({name = "points", type = "number"})
field({name = "is_big", type = "boolean"})
field({name = "linked", type = "number"})
field({
  name = "choose",
  type = "boolean",
  optional = true
})
field({
  name = "pass_lock",
  type = "boolean",
  optional = true
})
