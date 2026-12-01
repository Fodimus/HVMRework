field({
  name = "level",
  type = "integer",
  iskey = true
})
field({name = "exp", type = "number"})
field({name = "exp2", type = "number"})
field({name = "exp3", type = "number"})
field({
  name = "max_hero_level",
  type = "number"
})
field({
  name = "max_pet_level",
  type = "number"
})
field({
  name = "max_titan_level",
  type = "number"
})
field({name = "max_energy", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "platform_reward_def"
})
field({
  name = "unlocks",
  type = "simplelist",
  elementtype = "string"
})
field({name = "arena_exp", type = "number"})
field({
  name = "video_energy",
  type = "number"
})
