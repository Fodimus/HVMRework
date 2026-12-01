local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = field
L1_1 = {}
L1_1.name = "id"
L1_1.type = "integer"
L1_1.iskey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "price"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "gem_price"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "icon"
L1_1.type = "string"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "level"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "quality"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "need_value"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = require
L1_1 = "model.attribs"
L0_1 = L0_1(L1_1)
L1_1 = ipairs
L2_1 = L0_1.pet_attrib_names
L1_1, L2_1, L3_1 = L1_1(L2_1)
for L4_1, L5_1 in L1_1, L2_1, L3_1 do
  L6_1 = field
  L7_1 = {}
  L7_1.name = L5_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
L1_1 = field
L2_1 = {}
L2_1.name = "add_gs"
L2_1.type = "number"
L1_1(L2_1)
