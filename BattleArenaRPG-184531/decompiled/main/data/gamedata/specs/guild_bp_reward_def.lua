field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "enum",
  enum = "guild_bp_reward_type"
})
field({
  name = "personal_progress_target",
  type = "integer"
})
field({
  name = "guild_progress_target",
  type = "integer"
})
field({name = "pass_level", type = "string"})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type"
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_chest",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type",
  optional = true
})
field({
  name = "reward_amount",
  type = "number"
})
field({
  name = "reward_variants",
  type = "number"
})
field({name = "reward_tag", type = "string"})
field({
  name = "is_seasonal",
  type = "boolean"
})
field({
  name = "lock_for_take",
  type = "boolean"
})
field({name = "need_anim", type = "boolean"})
field({
  name = "level",
  type = "generated",
  generated = {
    type = "struct",
    spec = "season_battle_level_variant_def"
  }
})
