field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "enum",
  enum = "resonance_effect_type"
})
field({
  name = "second_type",
  type = "enum",
  enum = "resonance_effect_type"
})
field({
  name = "damage_type",
  type = "enum",
  enum = "damage_type"
})
field({
  name = "second_damage_type",
  type = "enum",
  enum = "damage_type"
})
field({
  name = "buff_id",
  type = "key",
  link = "buff",
  table = "buffs",
  key = "id",
  optional = true
})
field({
  name = "second_buff_id",
  type = "key",
  link = "second_buff",
  table = "buffs",
  key = "id",
  optional = true
})
field({
  name = "effect_name",
  type = "key",
  link = "effect",
  table = "effects",
  key = "name",
  optional = true
})
field({
  name = "second_effect_name",
  type = "key",
  link = "second_effect",
  table = "effects",
  key = "name",
  optional = true
})
