field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "progress_target",
  type = "number"
})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "reward_id", type = "number"})
field({name = "reward_tag", type = "string"})
field({
  name = "reward_amount",
  type = "number"
})
field({name = "level_name", type = "string"})
field({
  name = "level",
  type = "generated",
  generated = {
    type = "struct",
    spec = "season_battle_level_variant_def"
  }
})
field({name = "is_big", type = "boolean"})
field({
  name = "can_buy_progress",
  type = "boolean"
})
