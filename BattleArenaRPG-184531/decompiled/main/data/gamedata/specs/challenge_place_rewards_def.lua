field({
  name = "place",
  type = "integer",
  iskey = true
})
field({
  name = "chests_ids",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "chest_id",
  type = "key",
  link = "chest",
  table = "pair_chests",
  key = "id",
  optional = true
})
field({
  name = "relic_quality",
  type = "number"
})
field({
  name = "relic_stars",
  type = "number"
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_def"
})
field({
  name = "frame",
  type = "enum",
  enum = "avatar_frame_type",
  default = nil
})
