field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "target_type",
  type = "enum",
  enum = "skill_target_type"
})
field({
  name = "target_optional_type",
  type = "enum",
  enum = "skill_target_type",
  default = 0
})
field({
  name = "target_select_type",
  type = "enum",
  enum = "skill_target_select_type",
  default = 0
})
field({
  name = "target_select_visual",
  type = "enum",
  enum = "skill_target_select_visual",
  default = 0
})
field({
  name = "target_select_radius",
  type = "number"
})
field({
  name = "active_type",
  type = "enum",
  enum = "skill_active_type"
})
field({name = "min_range", type = "number"})
field({name = "max_range", type = "number"})
field({
  name = "actions",
  type = "simplelist",
  elementtype = "string"
})
field({
  name = "track_type",
  type = "enum",
  enum = "skill_track_type"
})
field({name = "cost_mp", type = "number"})
field({name = "gain_mp", type = "number"})
field({
  name = "buff_id",
  type = "key",
  link = "buff",
  table = "buffs",
  key = "id",
  optional = true
})
field({
  name = "affected_camp",
  type = "enum",
  enum = "camp_mod"
})
field({name = "aim_target", type = "boolean"})
field({name = "aoe_origin", type = "string"})
field({name = "aoe_form", type = "string"})
field({name = "aoe_radius", type = "number"})
field({name = "base_value", type = "number"})
field({name = "cd", type = "number"})
field({
  name = "chain_effect",
  type = "string",
  default = ""
})
field({
  name = "chain_gap",
  type = "number",
  default = 0
})
field({
  name = "chain_jumps",
  type = "number",
  default = 0
})
field({name = "crit", type = "number"})
field({
  name = "damage_type",
  type = "enum",
  enum = "damage_type"
})
field({name = "global_cd", type = "number"})
field({
  name = "impact_effect_name",
  type = "key",
  link = "impact_effect",
  table = "effects",
  key = "name",
  optional = true,
  default = ""
})
field({
  name = "init_cd",
  type = "number",
  elementtype = "number"
})
field({
  name = "knock_back",
  type = "number",
  default = 0
})
field({
  name = "knock_up",
  type = "number",
  default = 0
})
field({
  name = "launch_effect_name",
  type = "key",
  link = "launch_effect",
  table = "effects",
  key = "name",
  optional = true,
  default = ""
})
field({
  name = "manual",
  type = "boolean",
  default = false
})
field({
  name = "move_forward",
  type = "number"
})
field({
  name = "passive_attr",
  type = "string"
})
field({
  name = "passive_1",
  type = "string",
  default = nil,
  drop_empty = true
})
field({
  name = "passive_2",
  type = "string",
  default = nil,
  drop_empty = true
})
field({
  name = "passive_1_base",
  type = "number",
  default = 0
})
field({
  name = "passive_2_base",
  type = "number",
  default = 0
})
field({name = "plus_attr", type = "string"})
field({name = "plus_mul", type = "number"})
field({
  name = "point_effect_name",
  type = "key",
  link = "point_effect",
  table = "effects",
  key = "name",
  optional = true,
  default = ""
})
field({
  name = "script_args",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "target_camp",
  type = "enum",
  enum = "camp_mod"
})
field({
  name = "tile_art",
  type = "string",
  default = ""
})
field({
  name = "tile_distance",
  type = "number",
  default = 0
})
field({
  name = "tile_gravity",
  type = "number",
  default = 0
})
field({
  name = "tile_height",
  type = "number",
  default = 0
})
field({
  name = "tile_piercing",
  type = "boolean",
  default = false
})
field({
  name = "tile_speed_xy",
  type = "number",
  default = 0
})
field({
  name = "tile_speed_z",
  type = "number",
  default = 0
})
field({
  name = "tile_min_gap",
  type = "number"
})
field({
  name = "x_shift",
  type = "number",
  default = 0
})
field({
  name = "chain_y_scale",
  type = "number",
  default = 0
})
field({
  name = "chain_length",
  type = "number",
  default = 0
})
field({name = "scale", type = "number"})
field({
  name = "affect_mp",
  type = "boolean",
  default = false
})
field({
  name = "vampirev_p",
  type = "number",
  default = 0
})
field({
  name = "outside_screen",
  type = "boolean",
  default = false
})
field({
  name = "aura_tag",
  type = "string",
  default = ""
})
field({
  name = "aura_coeff",
  type = "number",
  default = 1
})
field({
  name = "cost_mp_select",
  type = "simplelist",
  elementtype = "number"
})
