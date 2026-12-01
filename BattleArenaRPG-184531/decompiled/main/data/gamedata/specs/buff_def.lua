local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L1_1.ismultikey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "shield_value"
L1_1.type = "number"
L1_1.default = 0
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "shield_type"
L1_1.type = "enum"
L1_1.enum = "shield_type"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "shield_with_charges"
L1_1.type = "boolean"
L1_1.default = false
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "effect_name"
L1_1.type = "key"
L1_1.link = "effect"
L1_1.table = "effects"
L1_1.key = "name"
L1_1.optional = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "time"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "control_effects"
L1_1.type = "simplelist"
L1_1.elementtype = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "level_check_probe"
L1_1.type = "number"
L1_1.default = 0
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "shader"
L1_1.type = "string"
L1_1.default = ""
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "tenacity"
L1_1.type = "string"
L1_1.default = ""
L0_1(L1_1)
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
  L6_1 = field
  L7_1 = {}
  L8_1 = L5_1
  L9_1 = ".a"
  L8_1 = L8_1 .. L9_1
  L7_1.name = L8_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
