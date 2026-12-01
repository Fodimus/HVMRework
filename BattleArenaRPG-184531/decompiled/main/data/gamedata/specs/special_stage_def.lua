field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "exercise_id",
  type = "key",
  link = "exercise",
  table = "exercises",
  key = "id",
  ismultikey = true
})
field({name = "MP_bonus", type = "number"})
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
  name = "required_stars",
  type = "integer"
})
field({
  name = "required_stage",
  type = "integer"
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
  name = "unlock_level",
  type = "number"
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
  name = "stage_level",
  type = "generated",
  generated = {type = "integer"}
})
