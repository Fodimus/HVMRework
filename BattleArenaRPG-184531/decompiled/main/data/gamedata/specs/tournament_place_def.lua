field({
  name = "place",
  type = "integer",
  iskey = true
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
field({
  name = "reward_chest_type",
  type = "key",
  link = "chest_reward",
  table = "chest_types",
  key = "type",
  optional = true
})
field({
  name = "reward_chest_amount",
  type = "number"
})
field({
  name = "bonus_chest_probe",
  type = "number",
  default = 0
})
