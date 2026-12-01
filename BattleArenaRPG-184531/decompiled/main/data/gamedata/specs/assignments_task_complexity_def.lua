field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "time",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "life_time",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "pet_coins_probe",
  type = "number"
})
field({
  name = "reward_variants",
  type = "list",
  spec = "assignments_drop_variant_def"
})
field({
  name = "drop_list",
  type = "generated",
  generated = {
    type = "drop_list",
    fields = {
      {name = "probe", type = "number"},
      {name = "value", type = "boolean"}
    }
  }
})
