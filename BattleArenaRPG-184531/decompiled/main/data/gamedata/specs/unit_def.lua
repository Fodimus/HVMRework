local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = field
L1_1 = {}
L1_1.name = "id"
L1_1.type = "integer"
L1_1.iskey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "name"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "gender"
L1_1.type = "enum"
L1_1.enum = "gender"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "tags"
L1_1.type = "simplelist"
L1_1.elementtype = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "abilities"
L1_1.type = "simplelist"
L1_1.elementtype = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "position"
L1_1.type = "enum"
L1_1.enum = "unit_position"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "role"
L1_1.type = "enum"
L1_1.enum = "unit_role"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "basic_skill_id"
L1_1.type = "key"
L1_1.link = "basic_skill"
L1_1.table = "skills"
L1_1.key = "id"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "soul_stone_id"
L1_1.type = "key"
L1_1.link = "soul_stone"
L1_1.table = "items"
L1_1.key = "id"
L1_1.optional = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "walk_speed"
L1_1.type = "number"
L1_1.default = 120
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "unit_type"
L1_1.type = "enum"
L1_1.enum = "unit_type"
L1_1.ismultikey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "initial_stars"
L1_1.type = "number"
L1_1.default = 1
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "initial_rank"
L1_1.type = "number"
L1_1.default = 1
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "collide_radius"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "scale2"
L1_1.type = "number"
L1_1.default = 1
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "skelet"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "script"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "main_attrib"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "height"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "MP_gain_rate"
L1_1.type = "number"
L1_1.default = 1000
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "is_patched"
L1_1.type = "boolean"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "dev_status"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "version"
L1_1.type = "number"
L1_1.default = 1
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "init_global_cd"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "anim_speed"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "status"
L1_1.type = "enum"
L1_1.enum = "unit_status"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "sound"
L1_1.type = "boolean"
L1_1.default = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "no_drop"
L1_1.type = "boolean"
L1_1.default = false
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "rune_tree"
L1_1.type = "key"
L1_1.link = "rune_tree_def"
L1_1.table = "unit_runes"
L1_1.key = "name"
L1_1.optional = true
L1_1.drop_empty = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "paragon"
L1_1.type = "key"
L1_1.link = "paragon_def"
L1_1.table = "unit_paragons"
L1_1.key = "name"
L1_1.optional = true
L1_1.drop_empty = true
L0_1(L1_1)
L0_1 = 1
L1_1 = 15
L2_1 = 1
for L3_1 = L0_1, L1_1, L2_1 do
  L4_1 = field
  L5_1 = {}
  L6_1 = "INC_AGILITY"
  L7_1 = L3_1
  L6_1 = L6_1 .. L7_1
  L5_1.name = L6_1
  L5_1.type = "number"
  L5_1.default = 0
  L4_1(L5_1)
  L4_1 = field
  L5_1 = {}
  L6_1 = "INC_INTELLIGENCE"
  L7_1 = L3_1
  L6_1 = L6_1 .. L7_1
  L5_1.name = L6_1
  L5_1.type = "number"
  L5_1.default = 0
  L4_1(L5_1)
  L4_1 = field
  L5_1 = {}
  L6_1 = "INC_STRENGTH"
  L7_1 = L3_1
  L6_1 = L6_1 .. L7_1
  L5_1.name = L6_1
  L5_1.type = "number"
  L5_1.default = 0
  L4_1(L5_1)
end
L0_1 = require
L1_1 = "model.attribs"
L0_1 = L0_1(L1_1)
L1_1 = ipairs
L2_1 = L0_1.attrib_names
L1_1, L2_1, L3_1 = L1_1(L2_1)
for L4_1, L5_1 in L1_1, L2_1, L3_1 do
  L6_1 = field
  L7_1 = {}
  L7_1.name = L5_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
L1_1 = ipairs
L2_1 = L0_1.pet_attrib_names
L1_1, L2_1, L3_1 = L1_1(L2_1)
for L4_1, L5_1 in L1_1, L2_1, L3_1 do
  L6_1 = field
  L7_1 = {}
  L7_1.name = L5_1
  L7_1.type = "number"
  L7_1.default = nil
  L6_1(L7_1)
  L6_1 = 1
  L7_1 = 15
  L8_1 = 1
  for L9_1 = L6_1, L7_1, L8_1 do
    L10_1 = field
    L11_1 = {}
    L12_1 = "INC_"
    L13_1 = L5_1
    L14_1 = L9_1
    L12_1 = L12_1 .. L13_1 .. L14_1
    L11_1.name = L12_1
    L11_1.type = "number"
    L11_1.default = nil
    L10_1(L11_1)
  end
end
L1_1 = field
L2_1 = {}
L2_1.name = "get_level"
L2_1.type = "number"
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "action_scale"
L2_1.type = "number"
L2_1.default = 1
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "unlocked_at"
L2_1.type = "number"
L2_1.meta = "datetime"
L2_1.default = 0
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "lock_drop_to"
L2_1.type = "number"
L2_1.meta = "datetime"
L2_1.default = 0
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "tap_preview_anim"
L2_1.type = "string"
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "class_type"
L2_1.type = "enum"
L2_1.enum = "unit_class_type"
L2_1.default = 1
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "resonance_effect_id"
L2_1.type = "key"
L2_1.link = "resonance_effect"
L2_1.table = "resonance_effects"
L2_1.key = "id"
L2_1.optional = true
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "resonance_atr"
L2_1.type = "simplelist"
L2_1.elementtype = "number"
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "bonus_atk"
L2_1.type = "simplelist"
L2_1.elementtype = "number"
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "element"
L2_1.type = "simplelist"
L2_1.elementtype = "string"
L1_1(L2_1)
L1_1 = field
L2_1 = {}
L2_1.name = "bg_name"
L2_1.type = "string"
L2_1.drop_empty = true
L1_1(L2_1)
