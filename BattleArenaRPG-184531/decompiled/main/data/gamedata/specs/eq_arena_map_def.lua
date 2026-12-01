field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "league",
  type = "integer",
  ismultikey = true
})
field({
  name = "league_rank",
  type = "integer"
})
field({
  name = "type",
  type = "enum",
  enum = "eq_arena_point_type"
})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = nil,
  drop_empty = true
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_amount",
  type = "number"
})
field({
  name = "reward_tag",
  type = "string",
  optional = true
})
field({
  name = "reward_variants",
  type = "number"
})
