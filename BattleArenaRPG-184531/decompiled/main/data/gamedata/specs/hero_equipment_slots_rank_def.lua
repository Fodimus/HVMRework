local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = field
L1_1 = {}
L1_1.name = "id"
L1_1.type = "integer"
L1_1.iskey = true
L1_1.validate = "list_index"
L0_1(L1_1)
L0_1 = 1
L1_1 = 6
L2_1 = 1
for L3_1 = L0_1, L1_1, L2_1 do
  L4_1 = field
  L5_1 = {}
  L6_1 = "equip"
  L7_1 = L3_1
  L8_1 = "_id"
  L6_1 = L6_1 .. L7_1 .. L8_1
  L5_1.name = L6_1
  L5_1.type = "key"
  L6_1 = "equip"
  L7_1 = L3_1
  L6_1 = L6_1 .. L7_1
  L5_1.link = L6_1
  L5_1.table = "items"
  L5_1.key = "id"
  L5_1.optional = true
  L4_1(L5_1)
end
L0_1 = field
L1_1 = {}
L1_1.name = "lvl_required"
L1_1.type = "generated"
L2_1 = {}
L2_1.type = "integer"
L1_1.generated = L2_1
L0_1(L1_1)
