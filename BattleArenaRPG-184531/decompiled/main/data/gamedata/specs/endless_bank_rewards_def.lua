field({
  name = "action_name",
  type = "string",
  iskey = true
})
field({
  name = "type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "id", type = "number"})
field({name = "tag", type = "string"})
field({name = "amount", type = "number"})
field({name = "variants", type = "number"})
field({
  name = "progress_target",
  type = "simplelist",
  elementtype = "number"
})
