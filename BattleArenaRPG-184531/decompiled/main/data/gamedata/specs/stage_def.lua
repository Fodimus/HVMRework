field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "level", type = "number"})
field({
  name = "required_stage",
  type = "number"
})
field({
  name = "MP_bonus",
  type = "number",
  default = 1
})
field({
  name = "mp_recovery_pcnt",
  type = "number"
})
field({name = "exp_reward", type = "number"})
field({
  name = "fail_exp_reward",
  type = "number"
})
field({
  name = "hero_exp_reward",
  type = "number"
})
field({
  name = "max_day_starts",
  type = "number"
})
field({
  name = "energy_cost",
  type = "number"
})
field({
  name = "energy_return",
  type = "number"
})
field({
  name = "chapter_id",
  type = "key",
  link = "chapter",
  table = "chapters",
  key = "id",
  ismultikey = true
})
field({
  name = "stage_group",
  type = "integer",
  ismultikey = true
})
field({
  name = "merchant_1",
  type = "enum",
  enum = "special_shops"
})
field({
  name = "merchant_2",
  type = "enum",
  enum = "special_shops"
})
field({
  name = "timeout",
  type = "number",
  default = 180
})
field({
  name = "stage_num",
  type = "generated",
  generated = {type = "integer"}
})
