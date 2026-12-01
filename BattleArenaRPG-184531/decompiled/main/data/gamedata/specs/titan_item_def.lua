local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = base
L1_1 = "items_def"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "titan_item_type"
L1_1.type = "enum"
L1_1.enum = "titan_item_type"
L1_1.ismultikey = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "group_id"
L1_1.type = "number"
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "fragment_id"
L1_1.type = "key"
L1_1.link = "fragment_def"
L1_1.table = "titans_items"
L1_1.key = "id"
L1_1.optional = true
L0_1(L1_1)
L0_1 = field
L1_1 = {}
L1_1.name = "min_star"
L1_1.type = "number"
L1_1.default = 0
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
  L8_1 = L5_1
  L9_1 = "_S"
  L8_1 = L8_1 .. L9_1
  L7_1.name = L8_1
  L7_1.type = "number"
  L7_1.default = 0
  L6_1(L7_1)
end
